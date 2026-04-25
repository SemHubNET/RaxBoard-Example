<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_user_ip_title'); $adminPage = 'users'; </rax:php>

<div class="flex items-center justify-between mb-6">
    <div>
        <h2 class="text-lg font-bold"><i class="fas fa-network-wired mr-2"></i>
            <?= $p('admin_user_ip_title') ?>
        </h2>
        <p class="text-dim text-xs mt-1">
            <?= $e($user->username) ?> ·
            <?= $p('admin_user_ip_total') ?>:
            <?= $total ?>
        </p>
    </div>
    <a href="/admin/users/<?= $user->id ?>/edit" class="btn btn-outline btn-sm"><i class="fas fa-arrow-left mr-1"></i>
        <?= $p('admin_back') ?>
    </a>
</div>

<?php if (count($ips) > 0): ?>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full">
                <thead>
                    <tr class="border-b border-[var(--color-border-dark)]">
                        <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_user_ip_address') ?>
                        </th>
                        <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_user_ip_type') ?>
                        </th>
                        <th class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_user_ip_content_id') ?>
                        </th>
                        <th class="text-right px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_user_ip_date') ?>
                        </th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-[var(--color-border-dark)]">
                    <?php foreach ($ips as $ip): ?>
                        <tr class="hover:bg-[rgba(99,102,241,0.04)] transition-colors">
                            <td class="px-4 py-2.5">
                                <code
                                    class="text-sm text-indigo-300 bg-indigo-500/10 px-2 py-0.5 rounded"><?= $e($ip->getFormattedIp()) ?></code>
                            </td>
                            <td class="px-4 py-2.5 text-sm text-dim">
                                <?= $e($ip->contentType) ?>
                            </td>
                            <td class="px-4 py-2.5 text-center text-sm text-dim">
                                <?= $ip->contentId ?>
                            </td>
                            <td class="px-4 py-2.5 text-right text-xs text-dim">
                                <?= date('d.m.Y H:i', $ip->logDate) ?>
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
        <i class="fas fa-network-wired text-3xl text-dim mb-3"></i>
        <p class="text-dim">
            <?= $p('admin_user_no_ips') ?>
        </p>
    </div>
<?php endif; ?>