<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_notice_title'); $adminPage = 'notices'; </rax:php>

<!-- Stats Cards -->
<?php
$totalNotices = count($notices ?? []);
$activeCount = 0;
$inactiveCount = 0;
$timedCount = 0;
foreach ($notices ?? [] as $_n) {
    if ($_n['active'])
        $activeCount++;
    else
        $inactiveCount++;
    if (!empty($_n['start_date']) || !empty($_n['end_date']))
        $timedCount++;
}
?>
<div class="grid grid-cols-2 sm:grid-cols-4 gap-3 mb-5">
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-indigo-500/15 flex items-center justify-center">
                <i class="fas fa-bullhorn text-indigo-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $totalNotices ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_notice_stat_total') ?></div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-green-500/15 flex items-center justify-center">
                <i class="fas fa-circle-check text-green-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $activeCount ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_notice_stat_active') ?></div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-red-500/15 flex items-center justify-center">
                <i class="fas fa-circle-xmark text-red-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $inactiveCount ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_notice_stat_inactive') ?>
                </div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-amber-500/15 flex items-center justify-center">
                <i class="fas fa-clock text-amber-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $timedCount ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_notice_stat_timed') ?></div>
            </div>
        </div>
    </div>
</div>

<!-- Header -->
<div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 mb-4">
    <p class="text-xs text-dim"><?= $p('admin_notice_subtitle') ?></p>
    <a href="/admin/notices/create" class="btn btn-sm btn-primary">
        <i class="fas fa-plus mr-1"></i> <?= $p('admin_notice_add') ?>
    </a>
</div>

<!-- Notices Table -->
<div class="card overflow-hidden">
    <?php if (empty($notices)): ?>
        <div class="py-8 text-center text-dim">
            <i class="fas fa-bullhorn text-2xl mb-2 block"></i>
            <p class="text-sm"><?= $p('admin_notice_no_notices') ?></p>
        </div>
    <?php else: ?>
        <div class="overflow-x-auto">
            <table class="w-full text-sm">
                <thead>
                    <tr class="border-b border-[var(--color-border-dark)] bg-[rgba(99,102,241,0.04)]">
                        <th class="px-4 py-3 text-left text-xs font-semibold text-dim w-8">#</th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-dim"><?= $p('admin_notice_field_title') ?>
                        </th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim">
                            <?= $p('admin_notice_field_type') ?>
                        </th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim hidden md:table-cell">
                            <?= $p('admin_notice_field_order') ?>
                        </th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim hidden sm:table-cell">
                            <?= $p('admin_notice_field_dismissible') ?>
                        </th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim">
                            <?= $p('admin_notice_field_schedule') ?>
                        </th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim">
                            <?= $p('admin_notice_field_active') ?>
                        </th>
                        <th class="px-4 py-3 text-right text-xs font-semibold text-dim">
                            <?= $p('admin_bbcode_col_actions') ?>
                        </th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-[var(--color-border-dark)]">
                    <?php foreach ($notices as $notice): ?>
                        <tr class="hover:bg-[rgba(99,102,241,0.04)] transition-colors">
                            <td class="px-4 py-3 text-dim text-xs"><?= (int) $notice['id'] ?></td>
                            <td class="px-4 py-3">
                                <a href="/admin/notices/<?= (int) $notice['id'] ?>/edit"
                                    class="font-medium text-[var(--color-primary-400)] hover:underline text-sm">
                                    <?= htmlspecialchars($notice['title']) ?>
                                </a>
                                <?php if (!empty($notice['message'])): ?>
                                    <div class="text-[0.65rem] text-dim mt-0.5 truncate max-w-xs">
                                        <?= htmlspecialchars(strip_tags(mb_strimwidth($notice['message'], 0, 80, '…'))) ?>
                                    </div>
                                <?php endif; ?>
                            </td>
                            <td class="px-4 py-3 text-center">
                                <?php
                                $typeIcons = ['block' => 'fa-square', 'scrolling' => 'fa-bars-staggered', 'floating' => 'fa-window-restore', 'fixed' => 'fa-thumbtack'];
                                $typeColors = ['block' => 'indigo', 'scrolling' => 'cyan', 'floating' => 'amber', 'fixed' => 'slate'];
                                $nt = $notice['notice_type'] ?? 'block';
                                $ic = $typeIcons[$nt] ?? 'fa-square';
                                $cl = $typeColors[$nt] ?? 'indigo';
                                ?>
                                <span
                                    class="inline-flex items-center gap-1 px-2 py-0.5 rounded-full text-[0.6rem] font-medium bg-<?= $cl ?>-500/15 text-<?= $cl ?>-400">
                                    <i class="fas <?= $ic ?>"></i> <?= $p("admin_notice_type_{$nt}") ?>
                                </span>
                            </td>
                            <td class="px-4 py-3 text-center text-dim text-xs hidden md:table-cell">
                                <?= (int) $notice['display_order'] ?>
                            </td>
                            <td class="px-4 py-3 text-center hidden sm:table-cell">
                                <?php if ($notice['dismissible']): ?>
                                    <i class="fas fa-check text-green-400 text-xs"></i>
                                <?php else: ?>
                                    <i class="fas fa-times text-dim text-xs"></i>
                                <?php endif; ?>
                            </td>
                            <td class="px-4 py-3 text-center text-[0.6rem]">
                                <?php if (!empty($notice['start_date']) || !empty($notice['end_date'])): ?>
                                    <div class="text-dim">
                                        <?php if ($notice['start_date']): ?><span
                                                class="text-green-400"><?= date('d.m.y', (int) $notice['start_date']) ?></span><?php endif; ?>
                                        <?php if ($notice['start_date'] && $notice['end_date']): ?> → <?php endif; ?>
                                        <?php if ($notice['end_date']): ?><span
                                                class="text-red-400"><?= date('d.m.y', (int) $notice['end_date']) ?></span><?php endif; ?>
                                    </div>
                                <?php else: ?>
                                    <span class="text-dim">—</span>
                                <?php endif; ?>
                            </td>
                            <td class="px-4 py-3 text-center">
                                <form method="POST" action="/admin/notices/<?= (int) $notice['id'] ?>/toggle" class="inline">
                                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                    <button type="submit" class="transition-colors"
                                        onclick="this.disabled=true;this.form.submit();">
                                        <?php if ($notice['active']): ?>
                                            <i class="fas fa-toggle-on text-green-400 text-lg"></i>
                                        <?php else: ?>
                                            <i class="fas fa-toggle-off text-dim text-lg"></i>
                                        <?php endif; ?>
                                    </button>
                                </form>
                            </td>
                            <td class="px-4 py-3">
                                <div class="flex items-center gap-1 justify-end">
                                    <a href="/admin/notices/<?= (int) $notice['id'] ?>/edit"
                                        class="btn btn-icon btn-ghost btn-sm" title="<?= $p('admin_notice_edit') ?>">
                                        <i class="fas fa-pen text-xs"></i>
                                    </a>
                                    <form method="POST" action="/admin/notices/<?= (int) $notice['id'] ?>/delete" class="inline"
                                        onsubmit="event.preventDefault();raxConfirm('<?= $p('admin_notice_delete_confirm') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                                        <input type="hidden" name="_csrf_token"
                                            value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                        <button type="submit" class="btn btn-icon btn-ghost btn-sm text-[var(--color-danger)]"
                                            title="<?= $p('admin_notice_delete') ?>">
                                            <i class="fas fa-trash text-xs"></i>
                                        </button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    <?php endif; ?>
</div>