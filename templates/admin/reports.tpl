<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin.reports_title'); $adminPage = 'reports'; </rax:php>

<div class="flex flex-col gap-6">
    <div class="flex items-center justify-between">
        <div>
            <h2 class="text-lg font-bold"><?= $p('admin.reports_title') ?></h2>
            <p class="text-xs text-dim mt-0.5"><?= $p('admin.reports_subtitle') ?></p>
        </div>
        <div class="flex items-center gap-2">
            <span class="badge badge-primary"><?= count($reports ?? []) ?></span>
        </div>
    </div>

    <div class="flex gap-1">
        <a href="/admin/reports"
            class="btn btn-sm <?= ($filter ?? 'all') === 'all' ? 'btn-primary' : 'btn-ghost' ?>"><?= $p('admin.reports_filter_all') ?></a>
        <a href="/admin/reports?filter=open"
            class="btn btn-sm <?= ($filter ?? '') === 'open' ? 'btn-primary' : 'btn-ghost' ?>"><?= $p('admin.reports_filter_open') ?></a>
        <a href="/admin/reports?filter=assigned"
            class="btn btn-sm <?= ($filter ?? '') === 'assigned' ? 'btn-primary' : 'btn-ghost' ?>"><?= $p('admin.reports_filter_assigned') ?></a>
        <a href="/admin/reports?filter=resolved"
            class="btn btn-sm <?= ($filter ?? '') === 'resolved' ? 'btn-primary' : 'btn-ghost' ?>"><?= $p('admin.reports_filter_resolved') ?></a>
        <a href="/admin/reports?filter=rejected"
            class="btn btn-sm <?= ($filter ?? '') === 'rejected' ? 'btn-primary' : 'btn-ghost' ?>"><?= $p('admin.reports_filter_rejected') ?></a>
    </div>

    <div class="card">
        <div class="overflow-x-auto">
            <table class="w-full text-sm">
                <thead>
                    <tr class="border-b border-[var(--color-border-dark)]">
                        <th class="px-4 py-3 text-left text-xs font-semibold text-dim">#</th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-dim">
                            <?= $p('admin.reports_col_content') ?>
                        </th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-dim">
                            <?= $p('admin.reports_col_reporter') ?>
                        </th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-dim">
                            <?= $p('admin.reports_col_message') ?>
                        </th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim">
                            <?= $p('admin.reports_col_count') ?>
                        </th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim">
                            <?= $p('admin.reports_col_status') ?>
                        </th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim">
                            <?= $p('admin.reports_col_date') ?>
                        </th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim w-32">
                            <?= $p('admin.reports_col_action') ?>
                        </th>
                    </tr>
                </thead>
                <tbody>
                    <rax:if is="isset($reports) && count($reports) > 0">
                        <rax:foreach loop="$reports as $report">
                            <tr class="border-b border-[var(--color-border-dark)] hover:bg-white/5 transition-colors">
                                <td class="px-4 py-3 text-dim"><?= $e($report['id'] ?? '') ?></td>
                                <td class="px-4 py-3">
                                    <span
                                        class="badge badge-info text-[0.65rem]"><?= $e($report['content_type'] ?? '') ?></span>
                                    <span class="text-xs text-dim ml-1">#<?= $e($report['content_id'] ?? '') ?></span>
                                </td>
                                <td class="px-4 py-3">
                                    <span
                                        class="font-medium"><?= $e($report['reporter_username'] ?? ('user#' . ($report['reporter_user_id'] ?? '?'))) ?></span>
                                </td>
                                <td class="px-4 py-3 text-dim text-xs max-w-xs truncate">
                                    <?= $e(mb_strimwidth($report['message'] ?? '', 0, 80, '...')) ?>
                                </td>
                                <td class="px-4 py-3 text-center">
                                    <span
                                        class="badge badge-ghost text-xs"><?= $e($report['report_count'] ?? 1) ?></span>
                                </td>
                                <td class="px-4 py-3 text-center">
                                    <rax:if is="($report['report_state'] ?? '') === 'open'">
                                        <span class="badge badge-warning"><?= $p('admin.reports_status_open') ?></span>
                                        <rax:elseif is="($report['report_state'] ?? '') === 'assigned'" />
                                        <span class="badge badge-info"><?= $p('admin.reports_status_assigned') ?></span>
                                        <rax:elseif is="($report['report_state'] ?? '') === 'resolved'" />
                                        <span
                                            class="badge badge-success"><?= $p('admin.reports_status_resolved') ?></span>
                                        <rax:elseif is="($report['report_state'] ?? '') === 'rejected'" />
                                        <span
                                            class="badge badge-error"><?= $p('admin.reports_status_rejected') ?></span>
                                        <rax:else />
                                        <span class="badge"><?= $e($report['report_state'] ?? '?') ?></span>
                                    </rax:if>
                                </td>
                                <td class="px-4 py-3 text-center text-xs text-dim">
                                    <?php
                                    $date = $report['first_report_date'] ?? $report['created_at'] ?? '';
                                    echo $e(is_numeric($date) ? date('Y-m-d H:i', (int) $date) : $date);
                                    ?>
                                </td>
                                <td class="px-4 py-3 text-center">
                                    <rax:if is="in_array($report['report_state'] ?? '', ['open', 'assigned'])">
                                        <div class="flex items-center justify-center gap-1">
                                            <form method="POST" action="/admin/reports/resolve" class="inline">
                                                <input type="hidden" name="_csrf_token"
                                                    value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                                <input type="hidden" name="report_id"
                                                    value="<?= $e($report['id'] ?? '') ?>">
                                                <button type="submit" class="btn btn-sm btn-ghost text-green-400"
                                                    title="<?= $p('admin.reports_resolve') ?>"
                                                    onclick="this.disabled=true;this.form.submit();">
                                                    <i class="fas fa-check text-xs"></i>
                                                </button>
                                            </form>
                                            <form method="POST" action="/admin/reports/reject" class="inline">
                                                <input type="hidden" name="_csrf_token"
                                                    value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                                <input type="hidden" name="report_id"
                                                    value="<?= $e($report['id'] ?? '') ?>">
                                                <button type="submit" class="btn btn-sm btn-ghost text-red-400"
                                                    title="<?= $p('admin.reports_reject') ?>"
                                                    onclick="this.disabled=true;this.form.submit();">
                                                    <i class="fas fa-times text-xs"></i>
                                                </button>
                                            </form>
                                            <rax:if is="($report['report_state'] ?? '') === 'open'">
                                                <form method="POST" action="/admin/reports/assign" class="inline">
                                                    <input type="hidden" name="_csrf_token"
                                                        value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                                    <input type="hidden" name="report_id"
                                                        value="<?= $e($report['id'] ?? '') ?>">
                                                    <button type="submit" class="btn btn-sm btn-ghost text-blue-400"
                                                        title="<?= $p('admin.reports_assign') ?>"
                                                        onclick="this.disabled=true;this.form.submit();">
                                                        <i class="fas fa-user-tag text-xs"></i>
                                                    </button>
                                                </form>
                                            </rax:if>
                                        </div>
                                        <rax:else />
                                        <span class="text-xs text-dim">—</span>
                                    </rax:if>
                                </td>
                            </tr>
                        </rax:foreach>
                        <rax:else />
                        <tr>
                            <td colspan="8" class="px-4 py-8 text-center text-dim">
                                <i class="fas fa-shield-check text-2xl mb-2"></i>
                                <p class="text-sm"><?= $p('admin.reports_none') ?></p>
                            </td>
                        </tr>
                    </rax:if>
                </tbody>
            </table>
        </div>
    </div>
</div>