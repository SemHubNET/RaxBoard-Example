<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_usergroup.list_title'); $adminPage = 'user-groups'; </rax:php>

<!-- Stats Cards -->
<div class="grid grid-cols-2 md:grid-cols-4 gap-3 mb-5">
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-indigo-500/15 flex items-center justify-center">
                <i class="fas fa-layer-group text-indigo-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= count($groups ?? []) ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_usergroup.total_groups') ?>
                </div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-green-500/15 flex items-center justify-center">
                <i class="fas fa-users text-green-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= array_sum($groupStats ?? []) ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_usergroup.total_members') ?>
                </div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-purple-500/15 flex items-center justify-center">
                <i class="fas fa-id-badge text-purple-400 text-sm"></i>
            </div>
            <div>
                <?php $bannerCount = 0;
                foreach ($groups ?? [] as $g) {
                    if ($g->bannerText)
                        $bannerCount++;
                } ?>
                <div class="text-xl font-bold text-white"><?= $bannerCount ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_usergroup.with_banners') ?>
                </div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-amber-500/15 flex items-center justify-center">
                <i class="fas fa-palette text-amber-400 text-sm"></i>
            </div>
            <div>
                <?php $styledCount = 0;
                foreach ($groups ?? [] as $g) {
                    if ($g->usernameCss)
                        $styledCount++;
                } ?>
                <div class="text-xl font-bold text-white"><?= $styledCount ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_usergroup.styled') ?></div>
            </div>
        </div>
    </div>
</div>

<!-- Header -->
<div class="flex items-center justify-between mb-4">
    <h2 class="text-lg font-bold text-white"><?= $p('admin_usergroup.list_title') ?></h2>
    <a href="/admin/user-groups/create" class="btn btn-primary btn-sm">
        <i class="fas fa-plus mr-1"></i> <?= $p('admin_usergroup.add') ?>
    </a>
</div>

<?php if (!empty($_GET['error'])): ?>
    <div class="bg-red-500/10 border border-red-500/30 rounded-lg px-4 py-3 mb-4 text-red-300 text-sm">
        <i class="fas fa-exclamation-circle mr-1"></i> <?= $e($_GET['error']) ?>
    </div>
<?php endif; ?>

<!-- Groups Table -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <div class="overflow-x-auto">
        <table class="w-full">
            <thead>
                <tr class="border-b border-[var(--color-border-dark)]">
                    <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                        <?= $p('admin_usergroup.col_title') ?>
                    </th>
                    <th
                        class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden md:table-cell">
                        <?= $p('admin_usergroup.col_members') ?>
                    </th>
                    <th
                        class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden md:table-cell">
                        <?= $p('admin_usergroup.col_priority') ?>
                    </th>
                    <th
                        class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden sm:table-cell">
                        <?= $p('admin_usergroup.col_user_title') ?>
                    </th>
                    <th
                        class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden lg:table-cell">
                        <?= $p('admin_usergroup.col_banner') ?>
                    </th>
                    <th class="text-right px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                        <?= $p('admin_usergroup.col_actions') ?>
                    </th>
                </tr>
            </thead>
            <tbody class="divide-y divide-[var(--color-border-dark)]">
                <rax:if is="isset($groups) && count($groups) > 0">
                    <rax:foreach loop="$groups as $group">
                        <tr class="hover:bg-[rgba(99,102,241,0.04)] transition-colors group"
                            id="group-<?= $group->id ?>">
                            <td class="px-4 py-2.5">
                                <div class="flex items-center gap-2">
                                    <span class="text-sm text-white font-medium not-italic" <?php if ($group->usernameCss): ?>
                                            style="<?= $e($group->usernameCss) ?>; font-style: normal;" <?php endif; ?>>
                                        <?= $e($group->title) ?>
                                    </span>
                                </div>
                            </td>
                            <td class="text-center px-4 py-2.5 hidden md:table-cell">
                                <a href="/admin/user-groups/<?= $group->id ?>/members"
                                    class="text-sm text-indigo-400 hover:text-indigo-300 transition-colors">
                                    <?= $groupStats[$group->id] ?? 0 ?>
                                </a>
                            </td>
                            <td class="text-center px-4 py-2.5 text-sm text-dim hidden md:table-cell">
                                <?= $group->displayStylePriority ?>
                            </td>
                            <td class="text-center px-4 py-2.5 text-sm text-dim hidden sm:table-cell">
                                <?= $group->userTitle ? $e($group->userTitle) : '<span class="text-dim/50">—</span>' ?>
                            </td>
                            <td class="text-center px-4 py-2.5 hidden lg:table-cell">
                                <?php if ($group->bannerText): ?>
                                    <?php
                                    $inlineStyle = '';
                                    if (!empty($group->bannerBg))
                                        $inlineStyle .= '--banner-bg:' . $e($group->bannerBg) . ';';
                                    if (!empty($group->bannerFg))
                                        $inlineStyle .= '--banner-fg:' . $e($group->bannerFg) . ';color:' . $e($group->bannerFg) . ';';
                                    ?>
                                    <span class="userBanner <?= $e($group->bannerCssClass) ?>" <?= $inlineStyle ? ' style="' . $inlineStyle . '"' : '' ?>>
                                        <?php if (!empty($group->bannerIcon)): ?><i
                                                class="<?= $e($group->bannerIcon) ?>"></i><?php endif; ?>
                                        <?= $e($group->bannerText) ?>
                                    </span>
                                <?php else: ?>
                                    <span class="text-dim/50 text-sm">—</span>
                                <?php endif; ?>
                            </td>
                            <td class="text-right px-4 py-2.5">
                                <div class="flex items-center justify-end gap-0.5">
                                    <a href="/admin/user-groups/<?= $group->id ?>/edit"
                                        class="p-1.5 rounded hover:bg-white/5 text-dim hover:text-white transition-colors"
                                        title="<?= $p('admin_usergroup.edit_title') ?>">
                                        <i class="fas fa-pen-to-square text-xs"></i>
                                    </a>
                                    <a href="/admin/user-groups/<?= $group->id ?>/permissions"
                                        class="p-1.5 rounded hover:bg-indigo-500/10 text-dim hover:text-indigo-400 transition-colors"
                                        title="<?= $p('admin_usergroup.permissions') ?>">
                                        <i class="fas fa-shield-halved text-xs"></i>
                                    </a>
                                    <a href="/admin/user-groups/<?= $group->id ?>/members"
                                        class="p-1.5 rounded hover:bg-green-500/10 text-dim hover:text-green-400 transition-colors"
                                        title="<?= $p('admin_usergroup.members') ?>">
                                        <i class="fas fa-users text-xs"></i>
                                    </a>
                                    <?php if (!$group->isDefaultGroup()): ?>
                                        <a href="/admin/user-groups/<?= $group->id ?>/delete"
                                            class="p-1.5 rounded hover:bg-red-500/10 text-dim hover:text-red-400 transition-colors"
                                            title="<?= $p('admin_usergroup.remove_confirm') ?>">
                                            <i class="fas fa-trash text-xs"></i>
                                        </a>
                                    <?php endif; ?>
                                </div>
                            </td>
                        </tr>
                    </rax:foreach>
                    <rax:else />
                    <tr>
                        <td colspan="6" class="text-center py-8 text-dim text-sm">
                            <?= $p('admin_usergroup.no_groups') ?>
                        </td>
                    </tr>
                </rax:if>
            </tbody>
        </table>
    </div>
</div>