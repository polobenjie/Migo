<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\WeatherAdvisory;
use App\Services\Weather\MigoWeatherAlertService;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;
use Inertia\Inertia;
use Inertia\Response;

/**
 * MigoWeather Alert for staff (route middleware "admin.area:weather": Administrator and Operations Admin).
 * Staff post advisories copied from an OFFICIAL source (this is what makes them "verified"). Every action is written
 * to the audit log.
 */
class WeatherAlertController extends Controller
{
    public function index(MigoWeatherAlertService $migoWeather): Response
    {
        return Inertia::render('admin/weather-alerts', [
            'advisories' => WeatherAdvisory::query()->inForce()->orderByDesc('starts_at')->get()->map(fn ($a) => $migoWeather->presentAdvisory($a))->values(),
            'sources' => WeatherAdvisory::SOURCES,
            'levels' => WeatherAdvisory::LEVELS,
        ]);
    }

    public function storeAdvisory(Request $request): RedirectResponse
    {
        $d = $request->validate([
            'source' => ['required', Rule::in(WeatherAdvisory::SOURCES)],
            'level' => ['required', Rule::in(WeatherAdvisory::LEVELS)],
            'title' => ['required', 'string', 'max:120'],
            'message' => ['required', 'string', 'max:1000'],
            'area_name' => ['nullable', 'string', 'max:120'],
            'latitude' => ['nullable', 'numeric', 'between:-90,90', 'required_with:radius_km'],
            'longitude' => ['nullable', 'numeric', 'between:-180,180', 'required_with:radius_km'],
            'radius_km' => ['nullable', 'numeric', 'min:0.5', 'max:200'],
            'source_url' => ['nullable', 'url', 'max:255'],
            'hours' => ['required', 'integer', 'min:1', 'max:72'],
        ]);

        $a = WeatherAdvisory::create([
            'admin_id' => $request->user()->adminProfile?->id,
            'source' => $d['source'], 'level' => $d['level'], 'title' => $d['title'], 'message' => $d['message'],
            'area_name' => $d['area_name'] ?? null, 'latitude' => $d['latitude'] ?? null, 'longitude' => $d['longitude'] ?? null,
            'radius_km' => $d['radius_km'] ?? null, 'source_url' => $d['source_url'] ?? null,
            'starts_at' => now(), 'expires_at' => now()->addHours((int) $d['hours']),
        ]);
        $this->audit($request, 'weather.advisory_posted', $a->source.' '.$a->level.': '.$a->title, 'weather_advisory', null);

        return back()->with('status', 'Advisory posted.');
    }

    public function cancelAdvisory(Request $request, int $advisory): RedirectResponse
    {
        $a = WeatherAdvisory::findOrFail($advisory);
        $a->update(['cancelled_at' => now()]);
        $this->audit($request, 'weather.advisory_cancelled', $a->title, 'weather_advisory', null);

        return back()->with('status', 'Advisory cancelled.');
    }

    private function audit(Request $request, string $action, string $description, string $type, ?string $subjectId): void
    {
        DB::table('audit_logs')->insert([
            'id' => (string) Str::uuid(), 'admin_id' => $request->user()->adminProfile?->id, 'action' => $action,
            'description' => Str::limit($description, 250, ''), 'subject_type' => $type, 'subject_id' => $subjectId, 'created_at' => now(),
        ]);
    }
}