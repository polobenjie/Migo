<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\AdminProfile;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;
use Inertia\Inertia;
use Inertia\Response;
use Throwable;

/**
 * Admin > Activity Logs (the "logs" area: Administrator only). A read-only view of the existing `audit_logs` table,
 * which every admin action already writes to. Nothing here can create, edit or delete a log row, so the trail stays
 * trustworthy. Filters: search, staff member, record type and date range.
 */
class AuditLogController extends Controller
{
    private const PER_PAGE = 20;

    /** Record types that have a detail page an admin can open from the log. */
    private const LINKS = [
        'rider' => '/admin/riders/',
        'passenger' => '/admin/passengers/',
        'complaint' => '/admin/complaints/',
    ];

    public function index(Request $request): Response
    {
        $search = trim((string) $request->query('search', ''));
        $adminId = (string) $request->query('admin', '');
        $subject = (string) $request->query('subject', '');
        $from = $this->date($request->query('from'));
        $to = $this->date($request->query('to'));

        $logs = DB::table('audit_logs as a')
            ->leftJoin('admin_profiles as p', 'p.id', '=', 'a.admin_id')
            ->when($search !== '', function ($q) use ($search) {
                // "!" is the LIKE escape character, so %, _ typed by the admin match literally.
                $like = '%'.str_replace(['!', '%', '_'], ['!!', '!%', '!_'], mb_substr($search, 0, 100)).'%';
                $q->where(fn ($w) => $w
                    ->whereRaw("a.action like ? escape '!'", [$like])
                    ->orWhereRaw("a.description like ? escape '!'", [$like])
                    ->orWhereRaw("p.full_name like ? escape '!'", [$like]));
            })
            ->when($adminId !== '', fn ($q) => $q->where('a.admin_id', $adminId))
            ->when($subject !== '', fn ($q) => $q->where('a.subject_type', $subject))
            // Dates are picked in Philippine time but stored in UTC.
            ->when($from, fn ($q, $d) => $q->where('a.created_at', '>=', Carbon::parse($d, 'Asia/Manila')->startOfDay()->utc()->toDateTimeString()))
            ->when($to, fn ($q, $d) => $q->where('a.created_at', '<=', Carbon::parse($d, 'Asia/Manila')->endOfDay()->utc()->toDateTimeString()))
            ->orderByDesc('a.created_at')
            ->orderByDesc('a.id')
            ->select('a.id', 'a.action', 'a.description', 'a.subject_type', 'a.subject_id', 'a.created_at', 'p.full_name as admin_name', 'p.role as admin_role')
            ->paginate(self::PER_PAGE)
            ->withQueryString()
            ->through(fn ($r) => [
                'id' => $r->id,
                'action' => $r->action,
                'description' => $r->description,
                'subject_type' => $r->subject_type,
                'subject_id' => $r->subject_id,
                'link' => $r->subject_id && isset(self::LINKS[$r->subject_type]) ? self::LINKS[$r->subject_type].$r->subject_id : null,
                'created_at' => $r->created_at,
                'admin_name' => $r->admin_name,
                'admin_role' => $r->admin_role ? (new AdminProfile(['role' => $r->admin_role]))->roleLabel() : null,
            ]);

        return Inertia::render('admin/audit-logs', [
            'logs' => $logs,
            'filters' => [
                'search' => $search,
                'admin' => $adminId,
                'subject' => $subject,
                'from' => $from ?? '',
                'to' => $to ?? '',
            ],
            'admins' => AdminProfile::query()->orderBy('full_name')->get(['id', 'full_name'])
                ->map(fn ($a) => ['id' => $a->id, 'name' => $a->full_name])->values(),
            'subjects' => DB::table('audit_logs')->whereNotNull('subject_type')->distinct()->orderBy('subject_type')->pluck('subject_type'),
        ]);
    }

    /** Accepts only a real YYYY-MM-DD date from the query string. */
    private function date(mixed $value): ?string
    {
        if (! is_string($value) || ! preg_match('/^\d{4}-\d{2}-\d{2}$/', $value)) {
            return null;
        }

        try {
            return Carbon::createFromFormat('Y-m-d', $value)->format('Y-m-d') === $value ? $value : null;
        } catch (Throwable) {
            return null;
        }
    }
}
