<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_promotion.title'); $adminPage = 'user-group-promotions'; </rax:php>

<?php
$groupTitles = $groupTitles ?? [];
$activeCount = 0;
$totalCriteria = 0;
foreach ($promotions ?? [] as $_pr) {
    if ($_pr->active)
        $activeCount++;
    $totalCriteria += count(array_filter($_pr->userCriteria, fn($v) => !empty($v)));
}
?>

<!-- Stats Cards -->
<div class="grid grid-cols-2 md:grid-cols-4 gap-3 mb-5">
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-indigo-500/15 flex items-center justify-center">
                <i class="fas fa-arrow-up-right-dots text-indigo-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= count($promotions ?? []) ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider">
                    <?= $p('admin_promotion.total_promotions') ?></div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-green-500/15 flex items-center justify-center">
                <i class="fas fa-bolt text-green-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $activeCount ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider">
                    <?= $p('admin_promotion.active_promotions') ?></div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-purple-500/15 flex items-center justify-center">
                <i class="fas fa-layer-group text-purple-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= count($groupTitles) ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_promotion.col_target') ?>
                </div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-amber-500/15 flex items-center justify-center">
                <i class="fas fa-filter text-amber-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $totalCriteria ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_promotion.criteria_count') ?>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Header -->
<div class="flex items-center justify-between mb-4">
    <div class="flex items-center gap-3">
        <h2 class="text-lg font-bold text-white"><?= $p('admin_promotion.title') ?></h2>
        <a href="/admin/user-group-promotions/history"
            class="text-xs text-indigo-400 hover:text-indigo-300 transition-colors">
            <i class="fas fa-clock-rotate-left mr-1"></i> <?= $p('admin_promotion.history') ?>
        </a>
    </div>
    <a href="/admin/user-group-promotions/create" class="btn btn-primary btn-sm">
        <i class="fas fa-plus mr-1"></i> <?= $p('admin_promotion.add') ?>
    </a>
</div>

<?php if (!empty($_GET['error'])): ?>
    <div class="bg-red-500/10 border border-red-500/30 rounded-lg px-4 py-3 mb-4 text-red-300 text-sm">
        <i class="fas fa-exclamation-circle mr-1"></i>
        <?= $e($_GET['error']) ?>
    </div>
<?php endif; ?>

<!-- Promotions Table -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <div class="overflow-x-auto">
        <table class="w-full">
            <thead>
                <tr class="border-b border-[var(--color-border-dark)]">
                    <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                        <?= $p('admin_promotion.col_title') ?></th>
                    <th
                        class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden md:table-cell">
                        <?= $p('admin_promotion.col_target') ?></th>
                    <th
                        class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden lg:table-cell">
                        <?= $p('admin_promotion.col_criteria') ?></th>
                    <th class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                        <?= $p('admin_promotion.col_active') ?></th>
                    <th class="text-right px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                        <?= $p('admin_promotion.col_actions') ?></th>
                </tr>
            </thead>
            <tbody class="divide-y divide-[var(--color-border-dark)]">
                <rax:if is="isset($promotions) && count($promotions) > 0">
                <rax:foreach loop="$promotions as $promo">
                <tr class="hover:bg-[rgba(99,102,241,0.04)] transition-colors">
                    <td class="px-4 py-2.5">
                        <div>
                            <span class="text-sm text-white font-medium"><?= $e($promo->title) ?></span>
                            <div class="text-[0.6rem] text-dim mt-0.5">
                                <?= $e($promo->createdAt ? date('d M Y', strtotime($promo->createdAt)) : '') ?>
                            </div>
                        </div>
                    </td>
                    <td class="text-center px-4 py-2.5 hidden md:table-cell">
                        <?php if (!empty($promo->extraUserGroupIds)): ?>
                            <div class="flex flex-wrap justify-center gap-1">
                                <?php foreach ($promo->extraUserGroupIds as $gid): ?>
                                    <span
                                        class="px-1.5 py-0.5 bg-indigo-500/10 text-indigo-300 text-[0.6rem] rounded font-medium">
                                        <?= $e($groupTitles[$gid] ?? '#' . $gid) ?>
                                    </span>
                                <?php endforeach; ?>
                            </div>
                        <?php else: ?>
                            <span class="text-dim/50">—</span>
                        <?php endif; ?>
                    </td>
                    <td class="text-center px-4 py-2.5 hidden lg:table-cell">
                        <?php
                        $critLabels = [];
                        $critKeys = [
                            'message_count' => ['fa-comment', $p('admin_promotion.crit_messages')],
                            'days_registered' => ['fa-calendar', $p('admin_promotion.crit_days')],
                            'reaction_score' => ['fa-heart', $p('admin_promotion.crit_reactions')],
                            'trophy_points' => ['fa-trophy', $p('admin_promotion.crit_trophies')],
                        ];
                        foreach ($critKeys as $ck => $meta) {
                            $cv = $promo->userCriteria[$ck] ?? null;
                            if ($cv !== null && $cv !== '' && $cv !== []) {
                                $val = is_array($cv) ? ($cv[1] ?? $cv[0] ?? '') : $cv;
                                if ((int) $val > 0) {
                                    $critLabels[] = '<i class="fas ' . $meta[0] . ' text-[0.5rem]"></i> ≥' . $val;
                                }
                            }
                        }
                        ?>
                        <?php if (!empty($critLabels)): ?>
                            <div class="flex flex-wrap justify-center gap-1.5">
                                <?php foreach ($critLabels as $cl): ?>
                                    <span
                                        class="px-1.5 py-0.5 bg-amber-500/10 text-amber-300 text-[0.55rem] rounded"><?= $cl ?></span>
                                <?php endforeach; ?>
                            </div>
                        <?php else: ?>
                            <span class="text-dim/50 text-xs">—</span>
                        <?php endif; ?>
                    </td>
                    <td class="text-center px-4 py-2.5">
                        <form action="/admin/user-group-promotions/toggle" method="POST" class="inline">
                            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                            <input type="hidden" name="id" value="<?= $promo->id ?>">
                            <button type="submit"
                                class="p-1 rounded transition-colors <?= $promo->active ? 'text-green-400 hover:text-green-300' : 'text-dim hover:text-white' ?>">
                                <i
                                    class="fas fa-<?= $promo->active ? 'toggle-on text-lg' : 'toggle-off text-lg' ?>"></i>
                            </button>
                        </form>
                    </td>
                    <td class="text-right px-4 py-2.5">
                        <div class="flex items-center justify-end gap-1">
                            <a href="/admin/user-group-promotions/<?= $promo->id ?>/edit"
                                class="p-1.5 rounded hover:bg-white/5 text-dim hover:text-white transition-colors"
                                title="<?= $p('admin_promotion.edit_title') ?>">
                                <i class="fas fa-pen-to-square text-xs"></i>
                            </a>
                            <form action="/admin/user-group-promotions/<?= $promo->id ?>/delete" method="POST"
                                class="inline"  onsubmit="event.preventDefault();raxConfirm('<?= $p('admin_promotion.delete_confirm') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                                <input type="hidden" name="_csrf_token"
                                    value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                <button type="submit"
                                    class="p-1.5 rounded hover:bg-red-500/10 text-dim hover:text-red-400 transition-colors"
                                    title="<?= $p('admin_promotion.delete_confirm') ?>">
                                    <i class="fas fa-trash text-xs"></i>
                                </button>
                            </form>
                        </div>
                    </td>
                </tr>
                </rax:foreach>
                <rax:else />
                <tr>
                    <td colspan="5" class="text-center py-8 text-dim text-sm">
                        <?= $p('admin_promotion.no_promotions') ?>
                    </td>
                </tr>
                </rax:if>
            </tbody>
        </table>
    </div>
</div>