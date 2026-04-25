<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin_prefix_title') ?? 'Thread Prefixes';
    $adminPage = 'thread-prefixes';
</rax:php>

<!-- Action Bar -->
<div class="flex items-center justify-between mb-4">
    <div class="flex items-center gap-2">
        <a href="/admin/thread-prefixes/create" class="btn btn-primary btn-sm">
            <i class="fas fa-plus mr-1"></i>
            <?= $p('admin_prefix_add') ?>
        </a>
        <a href="/admin/thread-prefix-groups" class="btn btn-ghost btn-sm">
            <i class="fas fa-layer-group mr-1"></i>
            <?= $p('admin_prefix_group_title') ?>
        </a>
    </div>
    <span class="text-xs text-dim">
        <?= count($prefixes ?? []) ?>
        <?= $p('admin_prefix_title') ?>
    </span>
</div>

<!-- Prefix List -->
<div class="card">
    <div class="px-5 py-3 border-b border-[var(--color-border-dark)] flex items-center justify-between">
        <h3 class="text-sm font-semibold">
            <i class="fas fa-tags mr-1 text-[var(--color-primary-400)]"></i>
            <?= $p('admin_prefix_title') ?>
        </h3>
    </div>

    <?php if (empty($prefixes)): ?>
        <div class="p-8 text-center text-sm text-dim">
            <i class="fas fa-tags text-2xl mb-2 block"></i>
            <?= $p('admin_prefix_no_prefixes') ?>
        </div>
    <?php else: ?>
        <div class="divide-y divide-[var(--color-border-dark)]">
            <?php
            // Group by prefix_group_id
            $groupMap = [];
            foreach ($groups ?? [] as $g) {
                $groupMap[$g->prefixGroupId] = $g->title;
            }

            $currentGroupId = -999;
            foreach ($prefixes as $prefix):
                // Group header
                if ($prefix->prefixGroupId !== $currentGroupId):
                    $currentGroupId = $prefix->prefixGroupId;
                    $groupTitle = $currentGroupId === 0
                        ? ($p('admin_prefix_no_group') ?? '(No Group)')
                        : ($groupMap[$currentGroupId] ?? 'Unknown Group');
                    ?>
                    <div
                        class="px-5 py-2 bg-[rgba(99,102,241,0.05)] text-xs font-semibold text-[var(--color-primary-400)] uppercase tracking-wider">
                        <i class="fas fa-layer-group mr-1"></i>
                        <?= htmlspecialchars($groupTitle) ?>
                    </div>
                <?php endif; ?>

                <div class="flex items-center gap-3 px-5 py-3 hover:bg-[rgba(99,102,241,0.03)] transition-colors">
                    <!-- Prefix Badge Preview -->
                    <?= $__callMacro('partials/thread_prefix_badge::prefix_badge', [
                        'prefix' => $prefix->title,
                        'bgColor' => $prefix->bgColor,
                        'textColor' => $prefix->textColor,
                        'designStyle' => $prefix->designStyle ?? 'flat',
                        'iconClass' => $prefix->iconClass ?? '',
                        'fontSize' => $prefix->fontSize ?? '0.75rem',
                        'padding' => $prefix->padding ?? '3px 10px',
                        'borderRadius' => $prefix->borderRadius ?? '4px',
                        'fontWeight' => $prefix->fontWeight ?? '700',
                        'letterSpacing' => $prefix->letterSpacing ?? '0.02em',
                    ], '') ?>

                    <!-- Info -->
                    <div class="flex-1 min-w-0">
                        <span class="text-xs text-dim">
                            <?= $p('admin_prefix_display_order') ?>:
                            <?= $prefix->displayOrder ?>
                        </span>
                        <?php if ($prefix->description): ?>
                            <span class="text-xs text-dim ml-2" title="<?= htmlspecialchars($prefix->description) ?>">
                                <i class="fas fa-info-circle"></i>
                            </span>
                        <?php endif; ?>
                    </div>

                    <!-- Usage Count -->
                    <span class="text-xs text-dim">
                        <i class="fas fa-comments mr-0.5"></i>
                        <?= ($usageCounts[$prefix->prefixId] ?? 0) ?>         <?= $p('admin_prefix_threads') ?>
                    </span>

                    <!-- User Group Restriction -->
                    <span class="text-xs <?= $prefix->allowedUserGroupIds === '-1' ? 'text-emerald-400' : 'text-amber-400' ?>"
                        title="<?= $prefix->allowedUserGroupIds === '-1' ? $p('admin_prefix_all_groups') : $p('admin_prefix_restricted') . ': ' . $prefix->allowedUserGroupIds ?>">
                        <i class="fas <?= $prefix->allowedUserGroupIds === '-1' ? 'fa-globe' : 'fa-lock' ?>"></i>
                    </span>

                    <!-- Actions -->
                    <div class="flex items-center gap-1">
                        <a href="/admin/thread-prefixes/<?= $prefix->prefixId ?>/edit" class="btn btn-ghost btn-xs"
                            title="<?= $p('admin_edit') ?>">
                            <i class="fas fa-pen text-[0.6rem]"></i>
                        </a>
                        <form method="POST" action="/admin/thread-prefixes/<?= $prefix->prefixId ?>/delete" class="inline"
                            onsubmit="event.preventDefault();raxConfirm('<?= $p('admin_prefix_confirm_delete') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                            <button type="submit" class="btn btn-ghost btn-xs text-red-400" title="<?= $p('admin_delete') ?>">
                                <i class="fas fa-trash text-[0.6rem]"></i>
                            </button>
                        </form>
                    </div>
                </div>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
</div>