import { Link, router } from '@inertiajs/react';
import { ChevronLeft, ChevronRight, ScrollText, Search, X } from 'lucide-react';
import { useEffect, useRef, useState } from 'react';
import AdminLayout, { formatDate } from '@/layouts/admin-layout';

type Row = {
    id: string;
    action: string;
    description: string | null;
    subject_type: string | null;
    subject_id: string | null;
    link: string | null;
    created_at: string;
    admin_name: string | null;
    admin_role: string | null;
};
type Filters = {
    search: string;
    admin: string;
    subject: string;
    from: string;
    to: string;
};
type Props = {
    logs: {
        data: Row[];
        current_page: number;
        last_page: number;
        from: number | null;
        to: number | null;
        total: number;
    };
    filters: Filters;
    admins: { id: string; name: string }[];
    subjects: string[];
};

const titleCase = (s: string) =>
    s
        .replace(/[._]/g, ' ')
        .replace(/\s+/g, ' ')
        .trim()
        .replace(/\b\w/g, (c) => c.toUpperCase());

/** "rider.suspended" -> "Rider · Suspended" */
const actionLabel = (a: string) => {
    const [group, ...rest] = a.split('.');
    return rest.length
        ? `${titleCase(group)} · ${titleCase(rest.join(' '))}`
        : titleCase(a);
};

const actionStyle = (a: string) => {
    if (/(reject|revoke|suspend|cancel|deactivat|penalt)/.test(a))
        return 'bg-red-100 text-red-800';
    if (/(approv|grant|reactivat|resolv|creat|confirm|verif)/.test(a))
        return 'bg-emerald-100 text-emerald-800';
    return 'bg-amber-100 text-amber-800';
};

export default function AuditLogs({ logs, filters, admins, subjects }: Props) {
    const [search, setSearch] = useState(filters.search);
    const first = useRef(true);

    const go = (patch: Partial<Filters> & { page?: number }) => {
        const next = { ...filters, ...patch };
        router.get(
            '/admin/logs',
            {
                search: next.search || undefined,
                admin: next.admin || undefined,
                subject: next.subject || undefined,
                from: next.from || undefined,
                to: next.to || undefined,
                page: patch.page && patch.page > 1 ? patch.page : undefined,
            },
            { preserveState: true, preserveScroll: true, replace: true },
        );
    };

    // Search as you type (waits a moment so it doesn't reload on every key).
    useEffect(() => {
        if (first.current) {
            first.current = false;
            return;
        }
        const t = setTimeout(() => go({ search }), 350);
        return () => clearTimeout(t);
        // eslint-disable-next-line react-hooks/exhaustive-deps
    }, [search]);

    const { data, current_page, last_page, from, to, total } = logs;
    const hasFilters = Object.values(filters).some((v) => v !== '');
    const field =
        'rounded-md border border-m-line bg-transparent px-2 py-1.5 text-sm';

    return (
        <AdminLayout title="Activity Logs">
            <div className="space-y-4">
                <div className="flex flex-wrap items-center gap-3 rounded-lg border border-m-line bg-m-card p-3 shadow-sm">
                    <select
                        value={filters.admin}
                        onChange={(e) => go({ admin: e.target.value, page: 1 })}
                        className={field}
                        aria-label="Staff member"
                    >
                        <option value="">All staff</option>
                        {admins.map((a) => (
                            <option key={a.id} value={a.id}>
                                {a.name}
                            </option>
                        ))}
                    </select>
                    <select
                        value={filters.subject}
                        onChange={(e) =>
                            go({ subject: e.target.value, page: 1 })
                        }
                        className={field}
                        aria-label="Record type"
                    >
                        <option value="">All record types</option>
                        {subjects.map((s) => (
                            <option key={s} value={s}>
                                {titleCase(s)}
                            </option>
                        ))}
                    </select>
                    <label className="flex items-center gap-1.5 text-sm text-m-muted">
                        From
                        <input
                            type="date"
                            value={filters.from}
                            max={filters.to || undefined}
                            onChange={(e) =>
                                go({ from: e.target.value, page: 1 })
                            }
                            className={field}
                        />
                    </label>
                    <label className="flex items-center gap-1.5 text-sm text-m-muted">
                        To
                        <input
                            type="date"
                            value={filters.to}
                            min={filters.from || undefined}
                            onChange={(e) => go({ to: e.target.value, page: 1 })}
                            className={field}
                        />
                    </label>
                    {hasFilters && (
                        <button
                            onClick={() => {
                                setSearch('');
                                router.get(
                                    '/admin/logs',
                                    {},
                                    { preserveState: false, replace: true },
                                );
                            }}
                            className="inline-flex items-center gap-1 rounded-md border border-m-line px-3 py-1.5 text-sm font-medium hover:bg-m-line/50"
                        >
                            <X className="size-4" /> Clear
                        </button>
                    )}
                    <div className="relative ml-auto">
                        <Search className="pointer-events-none absolute top-2 left-2 size-4 text-m-muted" />
                        <input
                            value={search}
                            onChange={(e) => setSearch(e.target.value)}
                            placeholder="Search action, details or staff"
                            className="w-64 rounded-md border border-m-line bg-transparent py-1.5 pr-2 pl-8 text-sm"
                        />
                    </div>
                </div>

                <div className="overflow-x-auto rounded-lg border border-m-line bg-m-card shadow-sm">
                    {data.length === 0 ? (
                        <div className="flex flex-col items-center gap-2 p-10 text-center text-sm text-m-muted">
                            <ScrollText className="size-8" />
                            {hasFilters
                                ? 'No activity matches these filters.'
                                : 'No activity has been logged yet.'}
                        </div>
                    ) : (
                        <table className="w-full min-w-[720px] text-left text-sm">
                            <thead className="border-b border-m-line text-xs text-m-muted uppercase">
                                <tr>
                                    <th className="px-4 py-2.5 font-medium">
                                        When
                                    </th>
                                    <th className="px-4 py-2.5 font-medium">
                                        Staff
                                    </th>
                                    <th className="px-4 py-2.5 font-medium">
                                        Action
                                    </th>
                                    <th className="px-4 py-2.5 font-medium">
                                        Details
                                    </th>
                                    <th className="px-4 py-2.5 font-medium">
                                        Record
                                    </th>
                                </tr>
                            </thead>
                            <tbody className="divide-y divide-m-line">
                                {data.map((r) => (
                                    <tr key={r.id} className="align-top">
                                        <td className="px-4 py-3 whitespace-nowrap text-m-muted">
                                            {formatDate(r.created_at, true)}
                                        </td>
                                        <td className="px-4 py-3">
                                            <p className="font-medium text-m-ink">
                                                {r.admin_name ?? 'System'}
                                            </p>
                                            {r.admin_role && (
                                                <p className="text-xs text-m-muted">
                                                    {r.admin_role}
                                                </p>
                                            )}
                                        </td>
                                        <td className="px-4 py-3">
                                            <span
                                                className={`inline-block rounded-full px-2 py-0.5 text-[11px] font-medium whitespace-nowrap ${actionStyle(r.action)}`}
                                            >
                                                {actionLabel(r.action)}
                                            </span>
                                        </td>
                                        <td className="max-w-xs px-4 py-3 break-words text-m-ink">
                                            {r.description ?? '—'}
                                        </td>
                                        <td className="px-4 py-3 whitespace-nowrap">
                                            {r.subject_type ? (
                                                r.link ? (
                                                    <Link
                                                        href={r.link}
                                                        className="text-m-forest underline-offset-2 hover:underline"
                                                    >
                                                        {titleCase(
                                                            r.subject_type,
                                                        )}
                                                    </Link>
                                                ) : (
                                                    <span className="text-m-muted">
                                                        {titleCase(
                                                            r.subject_type,
                                                        )}
                                                    </span>
                                                )
                                            ) : (
                                                '—'
                                            )}
                                        </td>
                                    </tr>
                                ))}
                            </tbody>
                        </table>
                    )}
                </div>

                {total > 0 && (
                    <div className="flex items-center justify-between text-sm text-m-muted">
                        <span>
                            {from}–{to} of {total}
                        </span>
                        <div className="flex gap-1">
                            <button
                                disabled={current_page <= 1}
                                onClick={() => go({ page: current_page - 1 })}
                                className="rounded-md border border-m-line p-1.5 disabled:opacity-40"
                                aria-label="Previous page"
                            >
                                <ChevronLeft className="size-4" />
                            </button>
                            <button
                                disabled={current_page >= last_page}
                                onClick={() => go({ page: current_page + 1 })}
                                className="rounded-md border border-m-line p-1.5 disabled:opacity-40"
                                aria-label="Next page"
                            >
                                <ChevronRight className="size-4" />
                            </button>
                        </div>
                    </div>
                )}
            </div>
        </AdminLayout>
    );
}
