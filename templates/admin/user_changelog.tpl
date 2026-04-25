<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_user_changelog_title'); $adminPage = 'users'; </rax:php>

<div class="flex items-center justify-between mb-6">
    <div>
        <h2 class="text-lg font-bold"><i class="fas fa-history mr-2"></i>
            <?= $p('admin_user_changelog_title') ?>
        </h2>
        <p class="text-dim text-xs mt-1">
            <?= $e($user->username) ?> ·
            <?= $p('admin_user_changelog_total') ?>:
            <?= $total ?>
        </p>
    </div>
    <a href="/admin/users/<?= $user->id ?>/edit" class="btn btn-outline btn-sm"><i class="fas fa-arrow-left mr-1"></i>
        <?= $p('admin_back') ?>
    </a>
</div>

<?php if (count($logs) > 0): ?>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full">
                <thead>
                    <tr class="border-b border-[var(--color-border-dark)]">
                        <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_user_cl_field') ?>
                        </th>
                        <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_user_cl_old') ?>
                        </th>
                        <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_user_cl_new') ?>
                        </th>
                        <th class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_user_cl_editor') ?>
                        </th>
                        <th class="text-right px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_user_cl_date') ?>
                        </th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-[var(--color-border-dark)]">
                    <?php foreach ($logs as $log): ?>
                        <tr class="hover:bg-[rgba(99,102,241,0.04)] transition-colors">
                            <td class="px-4 py-2.5">
                                <span class="text-sm font-medium text-indigo-300">
                                    <?= $e($log->field) ?>
                                </span>
                            </td>
                            <td class="px-4 py-2.5">
                                <?php if ($log->field === 'password'): ?>
                                    <span class="text-xs text-dim italic">***</span>
                                <?php else: ?>
                                    <code
                                        class="text-xs text-red-300 bg-red-500/10 px-1.5 py-0.5 rounded"><?= $e($log->oldValue ?? '—') ?></code>
                                <?php endif; ?>
                            </td>
                            <td class="px-4 py-2.5">
                                <?php if ($log->field === 'password'): ?>
                                    <span class="text-xs text-dim italic">***</span>
                                <?php else: ?>
                                    <code
                                        class="text-xs text-green-300 bg-green-500/10 px-1.5 py-0.5 rounded"><?= $e($log->newValue ?? '—') ?></code>
                                <?php endif; ?>
                            </td>
                            <td class="px-4 py-2.5 text-center text-xs text-dim">
                                <?= $e($log->editorUsername ?? ('#' . $log->editUserId)) ?>
                            </td>
                            <td class="px-4 py-2.5 text-right text-xs text-dim">
                                <?= date('d.m.Y H:i', $log->editDate) ?>
                            </td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>

        <!-- Pagination -->
        <?php if ($totalPages > 1): ?>
            <div class="px-4 py-3 border-t border-[var(--color-border-dark)] flex justify-center gap-1">
                <?php for ($pg = 1; $pg <= $totalPages; $pg++): ?>
                    <a href="?page=<?= $pg ?>"
                        class="w-8 h-8 flex items-center justify-center rounded text-xs <?= $pg === $page ? 'bg-indigo-600 text-white' : 'text-dim hover:bg-[var(--color-surface)]' ?>">
                        <?= $pg ?>
                    </a>
                <?php endfor; ?>
            </div>
        <?php endif; ?>
    </div>
<?php else: ?>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-8 text-center">
        <i class="fas fa-history text-3xl text-dim mb-3"></i>
        <p class="text-dim">
            <?= $p('admin_user_no_changes') ?>
        </p>
    </div>
<?php endif; ?>