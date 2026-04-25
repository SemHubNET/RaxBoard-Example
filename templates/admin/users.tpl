<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin.users_title'); $adminPage = 'users'; </rax:php>

<rax:php>
    $sortBy = $sortBy ?? 'id';
    $sortDir = $sortDir ?? 'DESC';
    $nextDir = $sortDir === 'ASC' ? 'DESC' : 'ASC';
    $qStr = isset($query) && $query !== '' ? '&q=' . urlencode($query) : '';
    $sortIcon = $sortDir === 'ASC' ? 'fa-sort-up' : 'fa-sort-down';
</rax:php>

<!-- Search + Actions -->
<div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 mb-4">
    <form action="/admin/users" method="GET" class="flex gap-2 w-full sm:w-auto">
        <div class="relative flex-1 sm:w-64">
            <i class="fas fa-magnifying-glass absolute left-3 top-1/2 -translate-y-1/2 text-dim text-xs"></i>
            <input type="text" name="q" class="form-control pl-8 text-sm"
                placeholder="<?= $p('admin.users_search_ph') ?>" value="<?= $e($query ?? '') ?>">
        </div>
        <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-search"></i></button>
    </form>
    <div class="flex gap-2">
        <a href="/admin/users/create" class="btn btn-primary btn-sm">
            <i class="fas fa-plus text-xs mr-1"></i> <?= $p('admin_user_create') ?>
        </a>
        <a href="/admin/users/export<?= $qStr ? '?' . ltrim($qStr, '&') : '' ?>"
           class="btn btn-ghost btn-sm" title="<?= $p('admin_user_export_csv') ?>">
            <i class="fas fa-file-csv text-xs"></i> <?= $p('admin_user_export_csv') ?>
        </a>
    </div>
</div>

<!-- Bulk Actions -->
<form id="bulkForm" method="POST" action="/admin/users/bulk">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

    <div id="bulkBar"
        class="hidden mb-3 p-2.5 bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl flex items-center gap-3">
        <span class="text-xs text-dim"><span id="selectedCount">0</span> <?= $p('admin_user_selected') ?></span>
        <select name="bulk_action" class="form-control form-control-sm w-auto text-xs">
            <option value=""><?= $p('admin_user_bulk_choose') ?></option>
            <option value="ban"><?= $p('admin_user_ban_btn') ?></option>
            <option value="delete"><?= $p('admin_user_bulk_delete') ?></option>
        </select>
        <button type="submit" class="btn btn-danger btn-sm text-xs"><?= $p('admin_user_bulk_apply') ?></button>
    </div>

    <!-- Users Table -->
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full">
                <thead>
                    <tr class="border-b border-[var(--color-border-dark)]">
                        <th class="text-center px-2 py-2.5 w-8">
                            <input type="checkbox" id="selectAll" class="form-checkbox">
                        </th>
                        <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <a href="?sort=username&dir=<?= $sortBy === 'username' ? $nextDir : 'ASC' ?><?= $qStr ?>"
                                class="hover:text-[var(--color-primary-400)]">
                                <?= $p('admin.users_col_username') ?>
                                <rax:if is="$sortBy === 'username'"><i class="fas <?= $sortIcon ?> text-[0.5rem] ml-0.5"></i></rax:if>
                            </a>
                        </th>
                        <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden md:table-cell">
                            <a href="?sort=email&dir=<?= $sortBy === 'email' ? $nextDir : 'ASC' ?><?= $qStr ?>"
                                class="hover:text-[var(--color-primary-400)]">
                                <?= $p('admin.users_col_email') ?>
                                <rax:if is="$sortBy === 'email'"><i class="fas <?= $sortIcon ?> text-[0.5rem] ml-0.5"></i></rax:if>
                            </a>
                        </th>
                        <th class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <a href="?sort=message_count&dir=<?= $sortBy === 'message_count' ? $nextDir : 'DESC' ?><?= $qStr ?>"
                                class="hover:text-[var(--color-primary-400)]">
                                <?= $p('admin.dash_total_posts') ?>
                                <rax:if is="$sortBy === 'message_count'"><i class="fas <?= $sortIcon ?> text-[0.5rem] ml-0.5"></i></rax:if>
                            </a>
                        </th>
                        <th class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden sm:table-cell">
                            <a href="?sort=register_date&dir=<?= $sortBy === 'register_date' ? $nextDir : 'DESC' ?><?= $qStr ?>"
                                class="hover:text-[var(--color-primary-400)]">
                                <?= $p('admin.users_col_date') ?>
                                <rax:if is="$sortBy === 'register_date'"><i class="fas <?= $sortIcon ?> text-[0.5rem] ml-0.5"></i></rax:if>
                            </a>
                        </th>
                        <th class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin.reports_col_status') ?>
                        </th>
                        <th class="text-right px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin.users_col_action') ?>
                        </th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-[var(--color-border-dark)]">
                    <rax:if is="isset($users) && count($users) > 0">
                        <rax:foreach loop="$users as $u">
                            <tr class="hover:bg-[rgba(99,102,241,0.04)] transition-colors">
                                <td class="px-2 py-2.5 text-center">
                                    <input type="checkbox" name="user_ids[]" value="<?= $e($u['id'] ?? '') ?>" class="form-checkbox user-checkbox">
                                </td>
                                <td class="px-4 py-2.5">
                                    <div class="flex items-center gap-2">
                                        <?= $__callMacro('partials/user_identity::user_avatar', [
                                        'username'  => $u['username'] ?? '?',
                                        'userId'    => (string)($u['id'] ?? 0),
                                        'avatarUrl' => $u['avatar_url'] ?? '',
                                        'size'      => 'sm',
                                    ], '') ?>
                                        <div>
                                            <p class="text-sm font-semibold"><?= $e($u['username'] ?? '') ?></p>
                                            <rax:if is="isset($u['is_admin']) && $u['is_admin']">
                                                <span class="badge badge-primary text-[0.5rem]"><?= $p('admin.users_role_admin') ?></span>
                                            </rax:if>
                                        </div>
                                    </div>
                                </td>
                                <td class="px-4 py-2.5 text-xs text-dim hidden md:table-cell"><?= $e($u['email'] ?? '') ?></td>
                                <td class="px-4 py-2.5 text-sm text-center font-medium"><?= number_format($u['message_count'] ?? 0) ?></td>
                                <td class="px-4 py-2.5 text-xs text-dim text-center hidden sm:table-cell">
                                    <?= isset($u['register_date']) ? date('d.m.Y', strtotime($u['register_date'])) : '' ?>
                                </td>
                                <td class="px-4 py-2.5 text-center">
                                    <rax:if is="isset($u['is_banned']) && $u['is_banned']">
                                        <span class="badge badge-danger"><?= $p('admin.users_status_banned') ?></span>
                                        <rax:else />
                                        <span class="badge badge-success"><?= $p('admin.users_status_active') ?></span>
                                    </rax:if>
                                </td>
                                <td class="px-4 py-2.5 text-right">
                                    <div class="flex items-center justify-end gap-1">
                                        <a href="/admin/users/<?= $e($u['id'] ?? '') ?>/edit"
                                            class="btn btn-icon btn-ghost btn-sm text-[var(--color-primary-400)]"
                                            title="<?= $p('admin_user_edit') ?>"><i class="fas fa-pen-to-square text-xs"></i></a>
                                        <rax:if is="isset($u['is_banned']) && $u['is_banned']">
                                            <form method="POST" action="/admin/users/toggle-ban" class="inline-block">
                                                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                                <input type="hidden" name="user_id" value="<?= $e($u['id'] ?? '') ?>">
                                                <button type="submit"
                                                    class="btn btn-icon btn-ghost btn-sm text-[var(--color-success)]"
                                                    title="<?= $p('admin_user_unban_btn') ?>"><i class="fas fa-unlock text-xs"></i></button>
                                            </form>
                                            <rax:else />
                                            <form method="POST" action="/admin/users/toggle-ban" class="inline-block">
                                                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                                <input type="hidden" name="user_id" value="<?= $e($u['id'] ?? '') ?>">
                                                <input type="hidden" name="reason" value="<?= $p('admin_user_ban_default_reason') ?>">
                                                <button type="submit"
                                                    class="btn btn-icon btn-ghost btn-sm text-[var(--color-danger)]"
                                                    title="<?= $p('admin_user_ban_btn') ?>"><i class="fas fa-ban text-xs"></i></button>
                                            </form>
                                        </rax:if>
                                    </div>
                                </td>
                            </tr>
                        </rax:foreach>
                        <rax:else />
                        <tr>
                            <td colspan="7" class="py-6 text-center text-sm text-dim"><?= $p('admin.users_none') ?></td>
                        </tr>
                    </rax:if>
                </tbody>
            </table>
        </div>
    </div>
</form>

<rax:if is="isset($totalPages) && $totalPages > 1">
    <div class="pagination mt-4">
        <rax:if is="$page > 1">
            <a href="?page=<?= $page - 1 ?>&sort=<?= $sortBy ?>&dir=<?= $sortDir ?><?= $qStr ?>">&laquo;</a>
        </rax:if>
        <rax:foreach loop="range(max(1, $page - 2), min($totalPages, $page + 2)) as $pg">
            <a href="?page=<?= $pg ?>&sort=<?= $sortBy ?>&dir=<?= $sortDir ?><?= $qStr ?>"
                class="<?= $pg === $page ? 'active' : '' ?>"><?= $pg ?></a>
        </rax:foreach>
        <rax:if is="$page < $totalPages">
            <a href="?page=<?= $page + 1 ?>&sort=<?= $sortBy ?>&dir=<?= $sortDir ?><?= $qStr ?>">&raquo;</a>
        </rax:if>
    </div>
</rax:if>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        const selectAll = document.getElementById('selectAll');
        const bulkBar = document.getElementById('bulkBar');
        const selectedCount = document.getElementById('selectedCount');
        const checkboxes = document.querySelectorAll('.user-checkbox');

        function updateBulkBar() {
            const checked = document.querySelectorAll('.user-checkbox:checked').length;
            selectedCount.textContent = checked;
            bulkBar.classList.toggle('hidden', checked === 0);
        }

        if (selectAll) {
            selectAll.addEventListener('change', function () {
                checkboxes.forEach(cb => cb.checked = this.checked);
                updateBulkBar();
            });
        }

        checkboxes.forEach(cb => cb.addEventListener('change', updateBulkBar));
    });
</script>