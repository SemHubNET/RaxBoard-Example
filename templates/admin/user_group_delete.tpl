<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_usergroup_delete_title'); $adminPage = 'user-groups'; </rax:php>

<div class="max-w-lg mx-auto">
    <div class="bg-[var(--color-dark-surface)] border border-red-500/20 rounded-xl p-6">
        <div class="flex items-center gap-3 mb-4">
            <div class="w-10 h-10 rounded-full bg-red-500/10 flex items-center justify-center">
                <i class="fas fa-trash text-red-400"></i>
            </div>
            <div>
                <h2 class="text-lg font-bold text-white"><?= $p('admin_usergroup_delete_title') ?></h2>
                <p class="text-sm text-dim"><?= $p('admin_usergroup_delete_warning') ?></p>
            </div>
        </div>

        <div class="bg-red-500/5 border border-red-500/20 rounded-lg p-4 mb-5">
            <p class="text-sm text-red-300">
                <?= $p('admin_usergroup_delete_confirm') ?>
                <strong class="text-white">"
                    <?= $e($group->title) ?>"
                </strong>?
            </p>
            <p class="text-xs text-dim mt-2">
                <?= $p('admin_usergroup_delete_consequences') ?>
            </p>
        </div>

        <div class="flex items-center justify-end gap-3">
            <a href="/admin/user-groups" class="btn btn-sm text-dim hover:text-white"><?= $p('system_cancel') ?></a>
            <form action="/admin/user-groups/<?= $group->id ?>/delete" method="POST">
                <button type="submit" class="btn btn-sm bg-red-600 hover:bg-red-500 text-white">
                    <i class="fas fa-trash mr-1"></i> <?= $p('admin_usergroup_delete_button') ?>
                </button>
            </form>
        </div>
    </div>
</div>