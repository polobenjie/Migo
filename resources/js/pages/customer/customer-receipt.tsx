import { Head, Link } from '@inertiajs/react';
import { ArrowLeft, Download } from 'lucide-react';
import type { ReactNode } from 'react';
import { peso } from '@/lib/booking-status';

type Receipt = {
    id: string;
    reference: string;
    service: string;
    is_delivery: boolean;
    passenger_name: string | null;
    passenger_count: number | null;
    recipient_name: string | null;
    item_description: string | null;
    rider_name: string | null;
    plate: string | null;
    pickup: string;
    destination: string;
    requested_at: string | null;
    completed_at: string | null;
    distance_km: number | null;
    minutes: number | null;
    total: number | null;
    printed_at: string | null;
};

/** Torn-paper edge: transparent half-circles cut along the top and bottom (same look as the fare receipt on the booking page). */
const EDGE = [
    'radial-gradient(circle 7px at 9px 0, #0000 98%, #000) top / 18px 51% repeat-x',
    'radial-gradient(circle 7px at 9px 100%, #0000 98%, #000) bottom / 18px 51% repeat-x',
].join(', ');

/**
 * The receipt is paper: it keeps fixed colours (dark ink on white) in light and dark mode, so it reads and prints the same.
 * "Save as PDF" uses the browser's print dialog, so nothing has to be installed on the server.
 */
const INK = '#1A2B24';
const MUTED = '#5F675D';
const LINE = '#C9C1A9';

function Line({ label, value }: { label: string; value: ReactNode }) {
    return (
        <div className="flex items-start justify-between gap-4 text-[13px]">
            <span style={{ color: MUTED }}>{label}</span>
            <span className="text-right font-semibold" style={{ color: INK }}>
                {value}
            </span>
        </div>
    );
}

/** Decorative bars drawn from the reference text, so every receipt has its own pattern. */
function Bars({ text }: { text: string }) {
    let x = 0;
    const bars: ReactNode[] = [];

    [...text].forEach((ch, i) => {
        const c = ch.charCodeAt(0);
        const w = 1 + (c % 3);
        bars.push(
            <rect key={`b${i}`} x={x} y={0} width={w} height={40} fill={INK} />,
        );
        x += w + 1 + ((c >> 2) % 2);
    });

    return (
        <svg
            viewBox={`0 0 ${x} 40`}
            preserveAspectRatio="none"
            className="h-10 w-full"
            aria-hidden
        >
            {bars}
        </svg>
    );
}

export default function CustomerReceipt({ receipt: r }: { receipt: Receipt }) {
    const save = () => {
        // Browsers name the saved PDF after the page title.
        const previous = document.title;
        const restore = () => {
            document.title = previous;
            window.removeEventListener('afterprint', restore);
        };

        document.title = `Migo-Receipt-${r.reference}`;
        window.addEventListener('afterprint', restore);
        window.print();
    };

    return (
        <div className="min-h-screen bg-m-page px-4 py-6 print:bg-white print:p-0">
            <Head title={`Receipt ${r.reference}`} />
            <style>{`
                @page { margin: 10mm; }
                @media print {
                    html, body { background: #fff !important; }
                    .receipt-paper { -webkit-mask: none !important; mask: none !important; filter: none !important; }
                    .receipt-sheet { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
                }
            `}</style>

            <div className="mx-auto mb-4 flex w-full max-w-sm items-center justify-between gap-3 print:hidden">
                <Link
                    href="/customer/bookings"
                    className="inline-flex items-center gap-1.5 rounded-md border border-m-line bg-m-card px-3 py-2 text-sm font-medium text-m-body transition hover:bg-m-page focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-m-accent"
                >
                    <ArrowLeft className="size-4" aria-hidden />
                    My Bookings
                </Link>
                <button
                    type="button"
                    onClick={save}
                    className="inline-flex items-center gap-1.5 rounded-md bg-m-forest px-4 py-2 text-sm font-semibold text-white transition hover:bg-m-forest-hover focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-m-accent"
                >
                    <Download className="size-4" aria-hidden />
                    Download receipt
                </button>
            </div>

            <div
                className="receipt-sheet mx-auto w-full max-w-sm drop-shadow-md print:drop-shadow-none"
                role="document"
                aria-label={`Trip receipt ${r.reference}`}
            >
                <div
                    className="receipt-paper overflow-hidden bg-white"
                    style={{ WebkitMask: EDGE, mask: EDGE, color: INK }}
                >
                    <div className="flex items-center gap-3 bg-m-forest px-5 pt-7 pb-5 text-white">
                        <img
                            src="/favi.png"
                            alt=""
                            className="size-11 rounded-lg bg-white/10 object-contain p-0.5"
                        />
                        <div className="leading-tight">
                            <p className="text-xl font-bold tracking-wide">
                                MIGO
                            </p>
                            <p className="mt-0.5 text-xs text-white/80">
                                Ride Smarter. Go Further.
                            </p>
                        </div>
                    </div>

                    <div className="space-y-4 px-5 pt-5 pb-8">
                        <div className="text-center">
                            <h1 className="text-base font-bold tracking-[0.2em] uppercase">
                                Trip Receipt
                            </h1>
                            <p
                                className="mt-1 font-mono text-sm font-semibold"
                                style={{ color: INK }}
                            >
                                {r.reference}
                            </p>
                            <p className="text-xs" style={{ color: MUTED }}>
                                {r.completed_at}
                            </p>
                        </div>

                        <div
                            className="space-y-2 border-t border-dashed pt-4"
                            style={{ borderColor: LINE }}
                        >
                            <Line label="Service" value={r.service} />
                            {r.passenger_name && (
                                <Line
                                    label={
                                        r.is_delivery ? 'Sender' : 'Passenger'
                                    }
                                    value={r.passenger_name}
                                />
                            )}
                            {r.passenger_count != null && (
                                <Line
                                    label="Passengers"
                                    value={r.passenger_count}
                                />
                            )}
                            {r.recipient_name && (
                                <Line
                                    label="Recipient"
                                    value={r.recipient_name}
                                />
                            )}
                            {r.item_description && (
                                <Line label="Item" value={r.item_description} />
                            )}
                            {r.rider_name && (
                                <Line label="Rider" value={r.rider_name} />
                            )}
                            {r.plate && (
                                <Line
                                    label="Plate no."
                                    value={
                                        <span className="font-mono">
                                            {r.plate}
                                        </span>
                                    }
                                />
                            )}
                        </div>

                        <div
                            className="space-y-3 border-t border-dashed pt-4"
                            style={{ borderColor: LINE }}
                        >
                            <div className="flex gap-3">
                                <span
                                    className="mt-1 size-2.5 shrink-0 rounded-full border-2"
                                    style={{ borderColor: '#0F7A55' }}
                                    aria-hidden
                                />
                                <div className="text-[13px] leading-snug">
                                    <p
                                        className="text-[11px] tracking-wide uppercase"
                                        style={{ color: MUTED }}
                                    >
                                        Pickup
                                    </p>
                                    <p className="font-semibold">{r.pickup}</p>
                                </div>
                            </div>
                            <div className="flex gap-3">
                                <span
                                    className="mt-1 size-2.5 shrink-0 rounded-full"
                                    style={{ background: '#DC2626' }}
                                    aria-hidden
                                />
                                <div className="text-[13px] leading-snug">
                                    <p
                                        className="text-[11px] tracking-wide uppercase"
                                        style={{ color: MUTED }}
                                    >
                                        {r.is_delivery
                                            ? 'Delivered to'
                                            : 'Drop-off'}
                                    </p>
                                    <p className="font-semibold">
                                        {r.destination}
                                    </p>
                                </div>
                            </div>
                        </div>

                        <div
                            className="space-y-2 border-t border-dashed pt-4"
                            style={{ borderColor: LINE }}
                        >
                            {r.requested_at && (
                                <Line label="Requested" value={r.requested_at} />
                            )}
                            {r.completed_at && (
                                <Line label="Completed" value={r.completed_at} />
                            )}
                            {r.distance_km != null && (
                                <Line
                                    label="Distance (estimated)"
                                    value={`≈ ${Number(r.distance_km).toFixed(1)} km`}
                                />
                            )}
                            {r.minutes != null && (
                                <Line
                                    label="Trip time"
                                    value={`${r.minutes} min`}
                                />
                            )}
                            <Line label="Payment" value="Cash to rider" />
                        </div>

                        <div
                            className="flex items-end justify-between border-t-2 border-dashed pt-4"
                            style={{ borderColor: INK }}
                        >
                            <span className="text-sm font-bold tracking-wide uppercase">
                                Total fare
                            </span>
                            <span className="text-3xl font-extrabold">
                                {peso(r.total)}
                            </span>
                        </div>

                        <div className="pt-2">
                            <Bars text={r.reference} />
                            <p
                                className="mt-1 text-center font-mono text-[11px] tracking-widest"
                                style={{ color: MUTED }}
                            >
                                {r.reference}
                            </p>
                        </div>

                        <div className="space-y-0.5 text-center">
                            <p className="text-sm font-semibold">
                                Salamat sa pagsakay! Thank you for riding with
                                Migo.
                            </p>
                            {r.printed_at && (
                                <p
                                    className="text-[11px]"
                                    style={{ color: MUTED }}
                                >
                                    Receipt generated {r.printed_at}
                                </p>
                            )}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    );
}