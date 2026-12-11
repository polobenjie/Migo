import { router, useForm } from '@inertiajs/react';
import { CheckCircle2, CloudRain } from 'lucide-react';
import { useState } from 'react';
import type { FormEvent, ReactNode } from 'react';
import AdminLayout, { formatDate } from '@/layouts/admin-layout';

type Advisory = {
    id: number;
    source: string;
    level: string;
    title: string;
    message: string;
    area_name: string | null;
    source_url: string | null;
    label: string;
    starts_at: string;
    expires_at: string;
};
type Props = {
    advisories: Advisory[];
    sources: string[];
    levels: string[];
};

const control =
    'w-full rounded-md border border-m-line bg-m-card px-3 py-2 text-sm outline-none focus:border-m-accent focus:ring-2 focus:ring-m-accent/20 disabled:opacity-60';
const ring =
    'focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-m-accent';
const primary = `rounded-md bg-m-forest px-4 py-2 text-sm font-medium text-white hover:bg-m-forest-hover disabled:cursor-not-allowed disabled:opacity-60 ${ring}`;
const small = `rounded-md border border-m-line bg-m-card px-3 py-1.5 text-xs font-medium hover:bg-m-page disabled:opacity-60 ${ring}`;
const card = 'mb-6 rounded-lg border border-m-line bg-m-card shadow-sm';

const levelStyle: Record<string, string> = {
    info: 'bg-m-muted/10 text-m-muted',
    yellow: 'bg-m-amber/10 text-m-amber',
    orange: 'bg-m-amber/20 text-m-amber',
    red: 'bg-m-red/10 text-m-red',
};

function Field({
    id,
    label,
    error,
    hint,
    children,
}: {
    id: string;
    label: string;
    error?: string;
    hint?: string;
    children: ReactNode;
}) {
    return (
        <div>
            <label htmlFor={id} className="mb-1 block text-sm font-medium">
                {label}
            </label>
            {children}
            {hint && !error && (
                <p className="mt-1 text-xs text-m-muted">{hint}</p>
            )}
            {error && (
                <p role="alert" className="mt-1 text-xs text-m-red">
                    {error}
                </p>
            )}
        </div>
    );
}

export default function WeatherAlerts({
    advisories,
    sources,
    levels,
}: Props) {
    const [notice, setNotice] = useState<string | null>(null);
    const done = (message: string) => ({
        preserveScroll: true,
        onSuccess: () => setNotice(message),
    });

    const advisory = useForm({
        source: sources[0] ?? 'PAGASA',
        level: levels[0] ?? 'info',
        title: '',
        message: '',
        area_name: '',
        latitude: '',
        longitude: '',
        radius_km: '',
        source_url: '',
        hours: '6',
    });
    const postAdvisory = (e: FormEvent) => {
        e.preventDefault();
        advisory.post('/admin/weather/advisories', {
            ...done('Advisory posted.'),
            onSuccess: () => {
                setNotice('Advisory posted.');
                advisory.reset('title', 'message', 'area_name', 'source_url');
            },
        });
    };

    const cancelAdvisory = (a: Advisory) => {
        if (
            !window.confirm(
                `Cancel the advisory "${a.title}"? Passengers and riders will stop seeing it.`,
            )
        )
            return;
        router.post(
            `/admin/weather/advisories/${a.id}/cancel`,
            {},
            done('Advisory cancelled.'),
        );
    };

    return (
        <AdminLayout title="MigoWeather Alert">
            <div className="mb-4">
                <h2 className="text-2xl font-bold">MigoWeather Alert</h2>
                <p className="text-sm text-m-muted">
                    Post official weather advisories for passengers and riders.
                </p>
            </div>

            {notice && (
                <p
                    role="status"
                    className="mb-4 flex items-center gap-2 rounded-md border border-m-green/30 bg-m-green/5 px-4 py-2 text-sm text-m-green"
                >
                    <CheckCircle2 className="size-4 shrink-0" aria-hidden />
                    <span className="[overflow-wrap:anywhere]">{notice}</span>
                </p>
            )}

            {/* Advisories */}
            <section className={card}>
                <div className="border-b border-m-line px-5 py-3">
                    <h3 className="flex items-center gap-2 text-base font-semibold">
                        <CloudRain className="size-4" aria-hidden /> Verified
                        advisories in force
                    </h3>
                </div>
                {advisories.length === 0 ? (
                    <p className="px-5 py-6 text-sm text-m-muted">
                        No advisory is in force right now.
                    </p>
                ) : (
                    <ul className="divide-y divide-m-line">
                        {advisories.map((a) => (
                            <li
                                key={a.id}
                                className="flex flex-col gap-3 px-5 py-4 sm:flex-row sm:items-start sm:justify-between"
                            >
                                <div className="min-w-0">
                                    <div className="flex flex-wrap items-center gap-2">
                                        <span
                                            className={`rounded-full px-2.5 py-0.5 text-xs font-semibold uppercase ${levelStyle[a.level] ?? levelStyle.info}`}
                                        >
                                            {a.level}
                                        </span>
                                        <span className="text-xs font-semibold text-m-muted">
                                            {a.source}
                                        </span>
                                        <h4 className="text-sm font-semibold [overflow-wrap:anywhere]">
                                            {a.title}
                                        </h4>
                                    </div>
                                    <p className="mt-1 text-sm [overflow-wrap:anywhere]">
                                        {a.message}
                                    </p>
                                    <p className="mt-1 text-xs text-m-muted">
                                        {a.area_name
                                            ? `${a.area_name} · `
                                            : ''}
                                        Until {formatDate(a.expires_at, true)}
                                        {a.source_url && (
                                            <>
                                                {' · '}
                                                <a
                                                    href={a.source_url}
                                                    target="_blank"
                                                    rel="noopener noreferrer"
                                                    className="underline"
                                                >
                                                    Source
                                                </a>
                                            </>
                                        )}
                                    </p>
                                </div>
                                <button
                                    type="button"
                                    onClick={() => cancelAdvisory(a)}
                                    className={small}
                                >
                                    Cancel
                                </button>
                            </li>
                        ))}
                    </ul>
                )}

                <form
                    onSubmit={postAdvisory}
                    className="space-y-4 border-t border-m-line px-5 py-5"
                    noValidate
                >
                    <h4 className="text-sm font-semibold">
                        Post an advisory
                    </h4>
                    <p className="text-xs text-m-muted">
                        Copy it from an official source (PAGASA, LGU or NDRRMC).
                        Posting it marks it as verified for passengers and
                        riders.
                    </p>
                    <div className="grid grid-cols-1 gap-4 sm:grid-cols-3">
                        <Field
                            id="adv_source"
                            label="Source"
                            error={advisory.errors.source}
                        >
                            <select
                                id="adv_source"
                                value={advisory.data.source}
                                onChange={(e) =>
                                    advisory.setData('source', e.target.value)
                                }
                                className={control}
                            >
                                {sources.map((s) => (
                                    <option key={s} value={s}>
                                        {s}
                                    </option>
                                ))}
                            </select>
                        </Field>
                        <Field
                            id="adv_level"
                            label="Level"
                            error={advisory.errors.level}
                        >
                            <select
                                id="adv_level"
                                value={advisory.data.level}
                                onChange={(e) =>
                                    advisory.setData('level', e.target.value)
                                }
                                className={control}
                            >
                                {levels.map((l) => (
                                    <option key={l} value={l}>
                                        {l}
                                    </option>
                                ))}
                            </select>
                        </Field>
                        <Field
                            id="adv_hours"
                            label="Stays active (hours)"
                            error={advisory.errors.hours}
                            hint="1 to 72 hours"
                        >
                            <input
                                id="adv_hours"
                                type="number"
                                min={1}
                                max={72}
                                value={advisory.data.hours}
                                onChange={(e) =>
                                    advisory.setData('hours', e.target.value)
                                }
                                className={control}
                            />
                        </Field>
                    </div>
                    <Field
                        id="adv_title"
                        label="Title"
                        error={advisory.errors.title}
                    >
                        <input
                            id="adv_title"
                            placeholder="e.g. HEAVY RAIN WARNING"
                            value={advisory.data.title}
                            maxLength={120}
                            onChange={(e) =>
                                advisory.setData('title', e.target.value)
                            }
                            className={control}
                        />
                    </Field>
                    <Field
                        id="adv_message"
                        label="Message"
                        error={advisory.errors.message}
                    >
                        <textarea
                            id="adv_message"
                            placeholder="e.g. Heavy rain is expected in Cebu City in the next 3 hours. Avoid flooded roads and ride carefully."
                            rows={3}
                            maxLength={1000}
                            value={advisory.data.message}
                            onChange={(e) =>
                                advisory.setData('message', e.target.value)
                            }
                            className={control}
                        />
                    </Field>
                    <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
                        <Field
                            id="adv_area"
                            label="Area name (optional)"
                            error={advisory.errors.area_name}
                        >
                            <input
                                id="adv_area"
                                placeholder="e.g. Cebu City"
                                value={advisory.data.area_name}
                                onChange={(e) =>
                                    advisory.setData(
                                        'area_name',
                                        e.target.value,
                                    )
                                }
                                className={control}
                            />
                        </Field>
                        <Field
                            id="adv_url"
                            label="Source link (recommended)"
                            error={advisory.errors.source_url}
                        >
                            <input
                                id="adv_url"
                                placeholder="e.g. https://www.pagasa.dost.gov.ph/"
                                type="url"
                                value={advisory.data.source_url}
                                onChange={(e) =>
                                    advisory.setData(
                                        'source_url',
                                        e.target.value,
                                    )
                                }
                                className={control}
                            />
                        </Field>
                    </div>
                    <div className="grid grid-cols-1 gap-4 sm:grid-cols-3">
                        <Field
                            id="adv_lat"
                            label="Latitude (optional)"
                            error={advisory.errors.latitude}
                        >
                            <input
                                id="adv_lat"
                                placeholder="e.g. 10.3157"
                                inputMode="decimal"
                                value={advisory.data.latitude}
                                onChange={(e) =>
                                    advisory.setData('latitude', e.target.value)
                                }
                                className={control}
                            />
                        </Field>
                        <Field
                            id="adv_lng"
                            label="Longitude (optional)"
                            error={advisory.errors.longitude}
                        >
                            <input
                                id="adv_lng"
                                placeholder="e.g. 123.8854"
                                inputMode="decimal"
                                value={advisory.data.longitude}
                                onChange={(e) =>
                                    advisory.setData(
                                        'longitude',
                                        e.target.value,
                                    )
                                }
                                className={control}
                            />
                        </Field>
                        <Field
                            id="adv_radius"
                            label="Radius km (optional)"
                            error={advisory.errors.radius_km}
                            hint="Leave empty to apply to the whole service area"
                        >
                            <input
                                id="adv_radius"
                                placeholder="e.g. 10"
                                inputMode="decimal"
                                value={advisory.data.radius_km}
                                onChange={(e) =>
                                    advisory.setData(
                                        'radius_km',
                                        e.target.value,
                                    )
                                }
                                className={control}
                            />
                        </Field>
                    </div>
                    <button
                        type="submit"
                        disabled={advisory.processing}
                        className={primary}
                    >
                        Post advisory
                    </button>
                </form>
            </section>
        </AdminLayout>
    );
}