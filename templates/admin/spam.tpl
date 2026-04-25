<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_spam_title'); $adminPage = 'spam'; </rax:php>

<div class="flex items-center justify-between mb-6">
    <h1 class="text-xl font-bold">
        <?= $p('admin_spam_title') ?>
    </h1>
</div>

<!-- Quick Clean -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4 mb-6">
    <h3 class="text-sm font-semibold mb-2">
        <?= $p('admin_spam_clean_user') ?>
    </h3>
    <form method="post" action="/admin/spam/clean" class="flex gap-2 items-end">
        <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>" />
        <div class="flex-1">
            <label class="text-xs text-dim">
                <?= $p('admin_spam_user_id') ?>
            </label>
            <input type="number" name="user_id"
                class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm"
                required placeholder="<?= $p('admin_user_id') ?>" />
        </div>
        <button type="submit" class="btn btn-danger text-sm px-4 py-2 rounded-lg"
            onclick="event.preventDefault();raxConfirm('<?= $p('admin_spam_confirm_clean') ?>').then(function(ok){if(ok)this.closest('form').submit()}.bind(this))">
            <i class="fas fa-broom mr-1"></i>
            <?= $p('admin_spam_clean_btn') ?>
        </button>
    </form>
</div>

<!-- Recent Logs -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <div class="px-4 py-3 border-b border-[var(--color-border-dark)]">
        <h3 class="text-sm font-semibold">
            <?= $p('admin_spam_recent_logs') ?>
        </h3>
    </div>

    <rax:if is="empty($logs)">
        <div class="p-8 text-center">
            <i class="fas fa-check-circle text-3xl text-green-500 mb-3"></i>
            <p class="text-dim text-sm">
                <?= $p('admin_spam_no_logs') ?>
            </p>
        </div>
        <rax:else />
        <table class="w-full text-sm">
            <thead>
                <tr class="border-b border-[var(--color-border-dark)] text-left text-dim text-xs uppercase">
                    <th class="px-4 py-3">ID</th>
                    <th class="px-4 py-3">
                        <?= $p('admin_spam_cleaned_user') ?>
                    </th>
                    <th class="px-4 py-3">
                        <?= $p('admin_spam_date') ?>
                    </th>
                    <th class="px-4 py-3 text-right">
                        <?= $p('admin_actions') ?>
                    </th>
                </tr>
            </thead>
            <tbody>
                <rax:foreach loop="$logs as $log">
                    <tr class="border-b border-[var(--color-border-dark)] hover:bg-[var(--color-dark-hover)]">
                        <td class="px-4 py-3 text-dim">
                            <?= (int) $log['id'] ?>
                        </td>
                        <td class="px-4 py-3">
                            <?= $e($log['username'] ?? 'User #' . $log['cleaned_user_id']) ?>
                        </td>
                        <td class="px-4 py-3 text-dim">
                            <?= date('Y-m-d H:i', (int) $log['clean_date']) ?>
                        </td>
                        <td class="px-4 py-3 text-right">
                            <form method="post" action="/admin/spam/<?= (int) $log['id'] ?>/delete-log" class="inline">
                                <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>" />
                                <button type="submit" class="text-red-400 hover:text-red-300 text-xs"><i
                                        class="fas fa-trash"></i></button>
                            </form>
                        </td>
                    </tr>
                </rax:foreach>
            </tbody>
        </table>
    </rax:if>
</div>