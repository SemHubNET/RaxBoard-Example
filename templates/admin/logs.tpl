<rax:extends template="admin/layout" />

<rax:section name="content">
<?php
$pageTitle = $p('admin.logs_title');
$adminPage = 'logs';

// Action badge colors
$actionColors = [
    'admin_login' => 'text-blue-400 bg-blue-500/10',
    'user_ban' => 'text-red-400 bg-red-500/10',
    'user_unban' => 'text-green-400 bg-green-500/10',
    'options_save' => 'text-yellow-400 bg-yellow-500/10',
    'forum_rebuild' => 'text-purple-400 bg-purple-500/10',
    'user_edit' => 'text-orange-400 bg-orange-500/10',
    'user_delete' => 'text-red-400 bg-red-500/10',
    'style_save' => 'text-pink-400 bg-pink-500/10',
    'navigation_save' => 'text-cyan-400 bg-cyan-500/10',
];
$actionIcons = [
    'admin_login' => 'fa-right-to-bracket',
    'user_ban' => 'fa-ban',
    'user_unban' => 'fa-user-check',
    'options_save' => 'fa-gear',
    'forum_rebuild' => 'fa-rotate',
    'user_edit' => 'fa-user-pen',
    'user_delete' => 'fa-user-xmark',
    'style_save' => 'fa-palette',
    'navigation_save' => 'fa-bars',
];
$defaultColor = 'text-gray-400 bg-gray-500/10';
$defaultIcon = 'fa-clipboard-list';
?>

<!-- Header -->
<div class="flex items-center justify-between mb-6">
    <div>
        <h2 class="text-lg font-bold"><?= $p('admin.logs_title') ?></h2>
        <p class="text-sm text-dim"><?= $p('admin.logs_subtitle') ?> — <?= number_format($totalCount) ?>
            <?= $p('admin.logs_total_records') ?>
        </p>
    </div>
</div>

<!-- Filter Bar -->
<div class="card p-4 mb-4">
    <form method="get" action="/admin/logs" class="flex flex-wrap items-end gap-3">
        <!-- Action filter -->
        <div class="flex-1 min-w-[140px]">
            <label class="block text-xs font-medium text-dim mb-1"><?= $p('admin.logs_col_action') ?></label>
            <select name="action" class="form-control w-full text-sm">
                <option value=""><?= $p('admin.logs_filter_all') ?></option>
                <?php foreach ($actions as $act): ?>
                    <option value="<?= $e($act) ?>" <?= ($filters['action'] ?? '') === $act ? 'selected' : '' ?>>
                        <?= $e($act) ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </div>

        <!-- Username filter -->
        <div class="flex-1 min-w-[140px]">
            <label class="block text-xs font-medium text-dim mb-1"><?= $p('admin.logs_col_user') ?></label>
            <input type="text" name="username" value="<?= $e($filters['username'] ?? '') ?>"
                class="form-control w-full text-sm" placeholder="<?= $p('admin.logs_filter_user_placeholder') ?>">
        </div>

        <!-- IP filter -->
        <div class="flex-1 min-w-[140px]">
            <label class="block text-xs font-medium text-dim mb-1">IP</label>
            <input type="text" name="ip" value="<?= $e($filters['ip'] ?? '') ?>" class="form-control w-full text-sm"
                placeholder="192.168...">
        </div>

        <!-- Date range -->
        <div class="flex-1 min-w-[140px]">
            <label class="block text-xs font-medium text-dim mb-1"><?= $p('admin.logs_filter_from') ?></label>
            <input type="date" name="from" value="<?= $e($filters['from'] ?? '') ?>"
                class="form-control w-full text-sm">
        </div>
        <div class="flex-1 min-w-[140px]">
            <label class="block text-xs font-medium text-dim mb-1"><?= $p('admin.logs_filter_to') ?></label>
            <input type="date" name="to" value="<?= $e($filters['to'] ?? '') ?>" class="form-control w-full text-sm">
        </div>

        <!-- Buttons -->
        <div class="flex gap-2">
            <button type="submit" class="btn btn-primary btn-sm">
                <i class="fas fa-filter mr-1"></i> <?= $p('admin.logs_filter_apply') ?>
            </button>
            <a href="/admin/logs" class="btn btn-ghost btn-sm">
                <i class="fas fa-times mr-1"></i> <?= $p('admin.logs_filter_clear') ?>
            </a>
        </div>
    </form>
</div>

<!-- Logs Table -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <div class="overflow-x-auto">
        <table class="w-full">
            <thead>
                <tr class="border-b border-[var(--color-border-dark)]">
                    <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                        <?= $p('admin.logs_col_user') ?>
                    </th>
                    <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                        <?= $p('admin.logs_col_action') ?>
                    </th>
                    <th
                        class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden lg:table-cell">
                        <?= $p('admin.logs_col_target') ?>
                    </th>
                    <th
                        class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden md:table-cell">
                        IP</th>
                    <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                        <?= $p('admin.logs_col_date') ?>
                    </th>
                    <th class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim w-10">
                    </th>
                </tr>
            </thead>
            <tbody class="divide-y divide-[var(--color-border-dark)]">
                <?php if (isset($logs) && count($logs) > 0): ?>
                    <?php foreach ($logs as $log): ?>
                        <?php
                        $act = $log['action'] ?? '';
                        $badgeColor = $actionColors[$act] ?? $defaultColor;
                        $badgeIcon = $actionIcons[$act] ?? $defaultIcon;
                        $cType = $log['content_type'] ?? '';
                        $cId = (int) ($log['content_id'] ?? 0);
                        $hasData = !empty($log['data']) && $log['data'] !== 'null';
                        $logId = $log['id'] ?? 0;
                        ?>
                        <tr class="hover:bg-[rgba(99,102,241,0.04)] transition-colors group">
                            <td class="px-4 py-2.5">
                                <div class="flex items-center gap-2">
                                    <?= $__callMacro('partials/user_identity::user_avatar', [
                                    'username'  => $log['username'] ?? '?',
                                    'userId'    => (string)($log['user_id'] ?? 0),
                                    'avatarUrl' => $log['avatar_url'] ?? '',
                                    'size'      => 'sm',
                                ], '') ?>
                                    <span class="text-sm font-semibold"><?= $e($log['username'] ?? '?') ?></span>
                                </div>
                            </td>
                            <td class="px-4 py-2.5">
                                <span
                                    class="inline-flex items-center gap-1.5 px-2 py-0.5 rounded-full text-xs font-medium <?= $badgeColor ?>">
                                    <i class="fas <?= $badgeIcon ?> text-[0.55rem]"></i>
                                    <?= $e($act) ?>
                                </span>
                            </td>
                            <td class="px-4 py-2.5 text-xs text-dim hidden lg:table-cell">
                                <?php if ($cType !== '' && $cId > 0): ?>
                                    <span
                                        class="inline-flex items-center gap-1 px-1.5 py-0.5 rounded bg-[var(--color-dark-elevated)] text-[0.65rem] font-mono">
                                        <?= $e($cType) ?> #<?= $cId ?>
                                    </span>
                                <?php else: ?>
                                    <span class="opacity-30">—</span>
                                <?php endif; ?>
                            </td>
                            <td class="px-4 py-2.5 text-xs text-dim hidden md:table-cell font-mono">
                                <?= $e($log['ip_address'] ?? '') ?>
                            </td>
                            <td class="px-4 py-2.5 text-xs text-dim">
                                <?php
                                $dt = $log['created_at'] ?? '';
                                if (is_numeric($dt) && (int) $dt > 86400) {
                                    echo date('M j, Y H:i', (int) $dt);
                                } elseif (is_string($dt) && $dt !== '' && strtotime($dt) !== false) {
                                    echo date('M j, Y H:i', strtotime($dt));
                                } else {
                                    echo $e((string) $dt);
                                }
                                ?>
                            </td>
                            <td class="px-4 py-2.5 text-center">
                                <?php if ($hasData): ?>
                                    <button type="button" class="text-dim hover:text-[var(--color-primary-400)] transition-colors"
                                        onclick="document.getElementById('data-<?= $logId ?>').classList.toggle('hidden')"
                                        title="<?= $p('admin.logs_show_data') ?>">
                                        <i class="fas fa-chevron-down text-[0.6rem]"></i>
                                    </button>
                                <?php endif; ?>
                            </td>
                        </tr>
                        <?php if ($hasData): ?>
                            <tr id="data-<?= $logId ?>" class="hidden">
                                <td colspan="6" class="px-4 py-3 bg-[rgba(99,102,241,0.03)]">
                                    <pre
                                        class="text-[0.7rem] font-mono text-dim whitespace-pre-wrap break-all max-h-48 overflow-auto"><?php
                                        $decoded = json_decode($log['data'], true);
                                        echo $e($decoded !== null ? json_encode($decoded, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE) : ($log['data'] ?? ''));
                                        ?></pre>
                                </td>
                            </tr>
                        <?php endif; ?>
                    <?php endforeach; ?>
                <?php else: ?>
                    <tr>
                        <td colspan="6" class="py-8 text-center text-sm text-dim">
                            <i class="fas fa-clipboard-list text-2xl mb-2 opacity-30"></i>
                            <p><?= $p('admin.logs_none') ?></p>
                        </td>
                    </tr>
                <?php endif; ?>
            </tbody>
        </table>
    </div>
</div>

<!-- Pagination -->
<?php if ($totalPages > 1): ?>
    <div class="flex items-center justify-between mt-4">
        <p class="text-xs text-dim">
            <?= $p('admin.logs_showing') ?>     <?= (($page - 1) * $perPage) + 1 ?>–<?= min($page * $perPage, $totalCount) ?>
            / <?= number_format($totalCount) ?>
        </p>
        <div class="flex items-center gap-1">
            <?php
            // Build base URL with current filters
            $baseParams = array_filter($filters, fn($v) => $v !== '');
            function logsPaginationUrl(array $baseParams, int $pg): string
            {
                $baseParams['page'] = $pg;
                return '/admin/logs?' . http_build_query($baseParams);
            }
            ?>
            <?php if ($page > 1): ?>
                <a href="<?= logsPaginationUrl($baseParams, $page - 1) ?>" class="btn btn-ghost btn-sm">
                    <i class="fas fa-chevron-left text-[0.6rem]"></i>
                </a>
            <?php endif; ?>

            <?php
            $start = max(1, $page - 2);
            $end = min($totalPages, $page + 2);
            for ($pg = $start; $pg <= $end; $pg++):
                ?>
                <a href="<?= logsPaginationUrl($baseParams, $pg) ?>"
                    class="btn btn-sm <?= $pg === $page ? 'btn-primary' : 'btn-ghost' ?>">
                    <?= $pg ?>
                </a>
            <?php endfor; ?>

            <?php if ($page < $totalPages): ?>
                <a href="<?= logsPaginationUrl($baseParams, $page + 1) ?>" class="btn btn-ghost btn-sm">
                    <i class="fas fa-chevron-right text-[0.6rem]"></i>
                </a>
            <?php endif; ?>
        </div>
    </div>
<?php endif; ?>

<!-- Purge Section -->
<div class="mt-6 card p-4">
    <div class="flex items-center justify-between">
        <div>
            <h4 class="text-sm font-semibold"><?= $p('admin.logs_purge_title') ?></h4>
            <p class="text-xs text-dim"><?= $p('admin.logs_purge_desc') ?></p>
        </div>
        <form method="post" action="/admin/logs/purge" class="flex items-center gap-2"
             onsubmit="event.preventDefault();raxConfirm('<?= $p('admin.logs_purge_confirm') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
            <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>">
            <select name="days" class="form-control text-sm">
                <option value="30">30 <?= $p('admin.logs_days') ?></option>
                <option value="60">60 <?= $p('admin.logs_days') ?></option>
                <option value="90" selected>90 <?= $p('admin.logs_days') ?></option>
                <option value="180">180 <?= $p('admin.logs_days') ?></option>
                <option value="365">365 <?= $p('admin.logs_days') ?></option>
            </select>
            <button type="submit"
                class="btn btn-sm text-red-400 hover:text-red-300 border border-red-500/20 hover:border-red-500/40 transition-colors">
                <i class="fas fa-trash mr-1"></i> <?= $p('admin.logs_purge_btn') ?>
            </button>
        </form>
    </div>
</div>
</rax:section>