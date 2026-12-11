<?php

namespace App\Services\Dispatch;

use App\Models\Booking;
use App\Models\RiderLocation;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use Throwable;

/**
 * Road route between two points from OpenRouteService (OpenStreetMap data), drawn on the rider's live map.
 * The API key stays on the server. Results are cached so reloading the page or a polling tick never spends quota.
 *
 * ORS free plan: ~2,000 directions/day, 40/minute. Over the daily limit it answers 403, over the minute limit 429.
 * On any failure this returns null and the map simply shows no route line: it never breaks the booking page.
 */
class RouteService
{
    /** Why the last route() call returned null: no_key, no_route (no road connects the points), http_<status>, bad_response, exception. */
    public ?string $error = null;

    /**
     * The route for one leg of a booking, in the shape both the rider and the passenger pages use.
     * leg "pickup": assigned rider -> pickup (needs a fresh rider position, same 2-minute rule as the passenger's live view).
     * leg "trip": pickup -> destination.
     * Uses the same cache keys as the rider's own route calls, so the passenger watching the same trip costs almost no extra quota.
     *
     * @return array{route: array<string, mixed>|null, leg: string, error: string|null}
     */
    public function forBooking(Booking $b, string $leg): array
    {
        $leg = $leg === 'trip' ? 'trip' : 'pickup';

        if ($leg === 'trip') {
            if ($b->pickup_lat === null || $b->destination_lat === null) {
                return ['route' => null, 'leg' => $leg, 'error' => 'no_coords'];
            }
            $from = ['lat' => (float) $b->pickup_lat, 'lng' => (float) $b->pickup_lng];
            $to = ['lat' => (float) $b->destination_lat, 'lng' => (float) $b->destination_lng];
            $ttl = 3600;
        } else {
            $loc = $b->rider_id ? RiderLocation::where('rider_id', $b->rider_id)->first() : null;
            if (! $loc || $loc->last_location_update->timestamp < now()->timestamp - 120) {
                return ['route' => null, 'leg' => $leg, 'error' => 'no_gps'];
            }
            if ($b->pickup_lat === null) {
                return ['route' => null, 'leg' => $leg, 'error' => 'no_coords'];
            }
            $from = ['lat' => (float) $loc->latitude, 'lng' => (float) $loc->longitude];
            $to = ['lat' => (float) $b->pickup_lat, 'lng' => (float) $b->pickup_lng];
            $ttl = 60;
        }

        $route = $this->route($from, $to, $ttl);

        return ['route' => $route, 'leg' => $leg, 'error' => $route ? null : ($this->error ?? 'unavailable')];
    }

    /**
     * Can a vehicle drive from one point to the other? Used before a fare is quoted or a booking is saved, so a trip
     * across the sea (another island) or to a point with no road is refused.
     * The route is cached under the same key as the rider's trip route, so checking costs no extra quota later.
     *
     * @param  array{lat: float, lng: float}  $from
     * @param  array{lat: float, lng: float}  $to
     * @return bool|null true = a road route exists, false = there is no road connection, null = could not be checked (no key, quota, network)
     */
    public function reachable(array $from, array $to): ?bool
    {
        if (Cache::has($this->noRouteKey($from, $to))) {
            return false;
        }

        if ($this->route($from, $to, 3600) !== null) {
            return true;
        }

        return $this->error === 'no_route' ? false : null;
    }

    private function noRouteKey(array $from, array $to): string
    {
        return sprintf('route:none:%.3f,%.3f:%.3f,%.3f', $from['lat'], $from['lng'], $to['lat'], $to['lng']);
    }

    /**
     * @param  array{lat: float, lng: float}  $from
     * @param  array{lat: float, lng: float}  $to
     * @param  int  $ttlSeconds  How long the same from/to pair is reused (about 110 m of rider movement counts as the same pair).
     * @return array{coords: array<int, array{0: float, 1: float}>, distance: int, duration: int, steps: array<int, array<string, mixed>>}|null coords are [lat, lng]; distance in metres; duration in seconds; steps are the turn-by-turn instructions.
     */
    public function route(array $from, array $to, int $ttlSeconds = 300): ?array
    {
        $this->error = null;
        $key = config('services.ors.key');
        if (! $key) {
            $this->error = 'no_key';

            return null;
        }

        $cacheKey = sprintf('route:v3:%.3f,%.3f:%.3f,%.3f', $from['lat'], $from['lng'], $to['lat'], $to['lng']);

        // Cache::remember does not store null, so a failed call is retried on the next request.
        return Cache::remember($cacheKey, $ttlSeconds, function () use ($from, $to, $key) {
            try {
                $base = rtrim((string) config('services.ors.base_url'), '/');
                // The /geojson endpoint answers 406 to "Accept: application/json", so ask for geo+json explicitly.
                $res = Http::timeout(8)
                    ->withHeaders(['Authorization' => $key, 'Accept' => 'application/geo+json, application/json'])
                    ->post($base.'/v2/directions/'.config('services.ors.profile', 'driving-car').'/geojson', [
                        // ORS wants [longitude, latitude].
                        'coordinates' => [[$from['lng'], $from['lat']], [$to['lng'], $to['lat']]],
                        // Turn-by-turn text for the in-app navigation banner.
                        'instructions' => true,
                        'instructions_format' => 'text',
                        'language' => 'en',
                        'units' => 'm',
                        // ORS treats ferries as roads by default, which made Cebu -> Bohol look "drivable". Migo trips must be on land.
                        'options' => ['avoid_features' => ['ferries']],
                    ]);

                if (! $res->ok()) {
                    // ORS error 2009 = no route between the points (e.g. different islands), 2010 = a point is not near any road (e.g. in the sea).
                    if (in_array((int) $res->json('error.code'), [2009, 2010], true)) {
                        $this->error = 'no_route';
                        Cache::put($this->noRouteKey($from, $to), true, 3600);

                        return null;
                    }

                    // Visible in storage/logs/laravel.log: 401/403 = bad key or daily quota, 404 = wrong ORS_BASE_URL, 429 = too many per minute.
                    $this->error = 'http_'.$res->status();
                    Log::warning('ORS directions failed', ['status' => $res->status(), 'body' => mb_substr($res->body(), 0, 300)]);

                    return null;
                }

                $feature = $res->json('features.0');
                $line = $feature['geometry']['coordinates'] ?? null;
                $sum = $feature['properties']['summary'] ?? null;
                if (! $line || ! $sum) {
                    $this->error = 'bad_response';

                    return null;
                }

                $steps = array_map(fn ($st) => [
                    'instruction' => (string) ($st['instruction'] ?? ''),
                    'name' => ($st['name'] ?? '') === '-' ? '' : (string) ($st['name'] ?? ''),
                    'type' => (int) ($st['type'] ?? 6),
                    'distance' => (int) round($st['distance'] ?? 0),
                    'duration' => (int) round($st['duration'] ?? 0),
                    // Index range of this step inside the coords list.
                    'from' => (int) ($st['way_points'][0] ?? 0),
                    'to' => (int) ($st['way_points'][1] ?? 0),
                ], $feature['properties']['segments'][0]['steps'] ?? []);

                return [
                    'coords' => array_map(fn ($c) => [(float) $c[1], (float) $c[0]], $line),
                    'distance' => (int) round($sum['distance']),
                    'duration' => (int) round($sum['duration']),
                    'steps' => $steps,
                ];
            } catch (Throwable $e) {
                $this->error = 'exception';
                Log::warning('ORS directions error', ['message' => $e->getMessage()]);

                return null;
            }
        });
    }
}