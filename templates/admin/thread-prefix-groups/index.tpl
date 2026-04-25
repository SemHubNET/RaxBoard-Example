<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin_prefix_group_title') ?? 'Prefix Groups';
    $adminPage = 'thread-prefix-groups';
</rax:php>

<!-- Action Bar -->
<div class="flex items-center justify-between mb-4">
    <a href="/admin/thread-prefixes" class="btn btn-ghost btn-sm">
        <i class="fas fa-arrow-left mr-1"></i>
        <?= $p('admin_prefix_title') ?>
    </a>
</div>

<!-- Add Group Form -->
<div class="card mb-6">
    <div class="px-5 py-3 border-b border-[var(--color-border-dark)]">
        <h3 class="text-sm font-semibold">
            <i class="fas fa-plus mr-1 text-[var(--color-primary-400)]"></i>
            <?= $p('admin_prefix_group_add') ?>
        </h3>
    </div>
    <form method="POST" action="/admin/thread-prefix-groups/store" class="p-5 flex items-end gap-3">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <div class="flex-1">
            <label class="block text-xs font-medium mb-1">
                <?= $p('admin_prefix_group_name') ?>
            </label>
            <input type="text" name="title" required maxlength="100" class="form-control w-full"
                placeholder="e.g. Status, Category, Type">
        </div>
        <div>
            <label class="block text-xs font-medium mb-1">
                <?= $p('admin_prefix_display_order') ?>
            </label>
            <input type="number" name="display_order" min="0" value="0" class="form-control w-24">
        </div>
        <button type="submit" class="btn btn-primary btn-sm">
            <i class="fas fa-plus mr-1"></i>
            <?= $p('admin_save') ?? 'Save' ?>
        </button>
    </form>
</div>

<!-- Existing Groups -->
<div class="card">
    <div class="px-5 py-3 border-b border-[var(--color-border-dark)]">
        <h3 class="text-sm font-semibold">
            <i class="fas fa-layer-group mr-1 text-[var(--color-primary-400)]"></i>
            <?= $p('admin_prefix_group_title') ?>
        </h3>
    </div>

    <?php if (empty($groups)): ?>
        <div class="p-8 text-center text-sm text-dim">
            <i class="fas fa-layer-group text-2xl mb-2 block"></i>
            <?= $p('admin_prefix_group_no_groups') ?>
        </div>
    <?php else: ?>
        <div class="divide-y divide-[var(--color-border-dark)]">
            <?php foreach ($groups as $group): ?>
                <form method="POST" action="/admin/thread-prefix-groups/<?= $group->prefixGroupId ?>/update"
                    class="flex items-center gap-3 px-5 py-3 hover:bg-[rgba(99,102,241,0.03)] transition-colors">
                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

                    <input type="text" name="title" required maxlength="100" class="form-control flex-1 text-sm"
                        value="<?= htmlspecialchars($group->title) ?>">

                    <input type="number" name="display_order" min="0" class="form-control w-20 text-xs"
                        value="<?= $group->displayOrder ?>">

                    <button type="submit" class="btn btn-ghost btn-xs" title="<?= $p('admin_save') ?>">
                        <i class="fas fa-save text-[0.6rem]"></i>
                    </button>
                </form>

                <div class="flex justify-end px-5 py-1">
                    <form method="POST" action="/admin/thread-prefix-groups/<?= $group->prefixGroupId ?>/delete" class="inline"
                        onsubmit="event.preventDefault();raxConfirm('<?= $p('admin_prefix_group_confirm_delete') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                        <button type="submit" class="btn btn-ghost btn-xs text-red-400" title="<?= $p('admin_delete') ?>">
                            <i class="fas fa-trash text-[0.6rem] mr-1"></i> <?= $p('admin_delete') ?>
                        </button>
                    </form>
                </div>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
</div>