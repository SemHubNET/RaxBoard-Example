<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_user_delete_title'); $adminPage = 'users'; </rax:php>

<div class="max-w-2xl mx-auto">
    <div class="flex items-center justify-between mb-6">
        <h2 class="text-lg font-bold text-red-400"><i class="fas fa-trash mr-2"></i>
            <?= $p('admin_user_delete_title') ?>
        </h2>
        <a href="/admin/users/<?= $user->id ?>/edit" class="btn btn-outline btn-sm"><i
                class="fas fa-arrow-left mr-1"></i>
            <?= $p('admin_back') ?>
        </a>
    </div>

    <div class="bg-[var(--color-dark-surface)] border border-red-500/20 rounded-xl p-6">
        <!-- User Info -->
        <div class="flex items-center gap-4 mb-6 pb-4 border-b border-[var(--color-border-dark)]">
            <div
                class="w-12 h-12 rounded-full bg-red-500/10 flex items-center justify-center text-xl font-bold text-red-400">
                <?= strtoupper(substr($user->username, 0, 1)) ?>
            </div>
            <div>
                <p class="font-bold">
                    <?= $e($user->username) ?>
                </p>
                <p class="text-sm text-dim">
                    <?= $e($user->email) ?> · ID:
                    <?= $user->id ?>
                </p>
            </div>
        </div>

        <div class="bg-red-500/5 border border-red-500/20 rounded-lg p-4 mb-6">
            <p class="text-sm text-red-300"><i class="fas fa-exclamation-triangle mr-2"></i>
                <?= $p('admin_user_delete_warning') ?>
            </p>
        </div>

        <form action="/admin/users/<?= $user->id ?>/delete" method="POST" class="space-y-4">
            <input type="hidden" name="_csrf_token" value="<?= $csrf_token ?? '' ?>">

            <div>
                <label class="form-label">
                    <?= $p('admin_user_content_action') ?>
                </label>
                <div class="space-y-2">
                    <label
                        class="flex items-center gap-2 text-sm p-3 bg-[var(--color-surface)] rounded-lg cursor-pointer hover:bg-[rgba(99,102,241,0.05)]">
                        <input type="radio" name="content_action" value="delete" checked class="form-radio">
                        <div>
                            <span class="font-medium">
                                <?= $p('admin_user_delete_content') ?>
                            </span>
                            <p class="text-xs text-dim mt-0.5">
                                <?= $p('admin_user_delete_content_desc') ?>
                            </p>
                        </div>
                    </label>
                    <label
                        class="flex items-center gap-2 text-sm p-3 bg-[var(--color-surface)] rounded-lg cursor-pointer hover:bg-[rgba(99,102,241,0.05)]">
                        <input type="radio" name="content_action" value="reassign" class="form-radio">
                        <div>
                            <span class="font-medium">
                                <?= $p('admin_user_reassign_content') ?>
                            </span>
                            <p class="text-xs text-dim mt-0.5">
                                <?= $p('admin_user_reassign_content_desc') ?>
                            </p>
                        </div>
                    </label>
                </div>
            </div>

            <div id="reassign_target" class="hidden">
                <label class="form-label">
                    <?= $p('admin_user_reassign_to') ?>
                </label>
                <input type="number" name="reassign_user_id" class="form-control"
                    placeholder="<?= $p('admin_user_delete_reassign_ph') ?>" min="1">
            </div>

            <div class="flex justify-end gap-3 pt-4 border-t border-[var(--color-border-dark)]">
                <a href="/admin/users/<?= $user->id ?>/edit" class="btn btn-outline">
                    <?= $p('admin_cancel') ?>
                </a>
                <button type="submit" class="btn bg-red-600 hover:bg-red-700 text-white"
                    onclick="event.preventDefault();raxConfirm('<?= $p('admin_user_delete_confirm') ?>').then(function(ok){if(ok)this.closest('form').submit()}.bind(this))">
                    <i class="fas fa-trash mr-1"></i>
                    <?= $p('admin_user_delete_btn') ?>
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    document.querySelectorAll('input[name="content_action"]').forEach(r => {
        r.addEventListener('change', () => {
            document.getElementById('reassign_target').classList.toggle('hidden', r.value !== 'reassign');
        });
    });
</script>