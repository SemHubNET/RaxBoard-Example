<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_user_search_title'); $adminPage = 'users'; </rax:php>

<div class="flex items-center justify-between mb-6">
    <h2 class="text-lg font-bold"><i class="fas fa-search mr-2"></i>
        <?= $p('admin_user_search_title') ?>
    </h2>
    <a href="/admin/users" class="btn btn-outline btn-sm"><i class="fas fa-arrow-left mr-1"></i>
        <?= $p('admin_back') ?>
    </a>
</div>

<!-- Search Form -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-6 mb-6">
    <form action="/admin/users/search" method="GET" class="space-y-4">
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <div>
                <label class="form-label">
                    <?= $p('admin_user_username') ?>
                </label>
                <input type="text" name="username" class="form-control" value="<?= $e($criteria->username ?? '') ?>">
            </div>
            <div>
                <label class="form-label">
                    <?= $p('admin_user_email') ?>
                </label>
                <input type="text" name="email" class="form-control" value="<?= $e($criteria->email ?? '') ?>">
            </div>
            <div>
                <label class="form-label">
                    <?= $p('admin_user_group') ?>
                </label>
                <select name="group_id" class="form-control">
                    <option value="">—
                        <?= $p('admin_user_any') ?> —
                    </option>
                    <?php foreach ($groups as $g): ?>
                        <option value="<?= $g->id ?>" <?= ($criteria->groupId ?? 0) === $g->id ? 'selected' : '' ?>>
                            <?= $e($g->title) ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <div>
                <label class="form-label">
                    <?= $p('admin_user_state') ?>
                </label>
                <select name="user_state" class="form-control">
                    <option value="">—
                        <?= $p('admin_user_any') ?> —
                    </option>
                    <?php foreach (['valid', 'email_confirm', 'moderated', 'rejected', 'disabled'] as $s): ?>
                        <option value="<?= $s ?>" <?= ($criteria->userState ?? '') === $s ? 'selected' : '' ?>>
                            <?= $p('admin_user_state_' . $s) ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div>
                <label class="form-label">
                    <?= $p('admin_user_registered_after') ?>
                </label>
                <input type="date" name="registered_after" class="form-control"
                    value="<?= $e($criteria->registeredAfter ?? '') ?>">
            </div>
            <div>
                <label class="form-label">
                    <?= $p('admin_user_registered_before') ?>
                </label>
                <input type="date" name="registered_before" class="form-control"
                    value="<?= $e($criteria->registeredBefore ?? '') ?>">
            </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <div>
                <label class="form-label">
                    <?= $p('admin_user_ip_address') ?>
                </label>
                <input type="text" name="ip_address" class="form-control" placeholder="192.168.1.1"
                    value="<?= $e($criteria->ipAddress ?? '') ?>">
            </div>
            <div class="flex items-end gap-4">
                <label class="flex items-center gap-2 text-sm">
                    <input type="checkbox" name="is_banned" value="1" <?= ($criteria->isBanned ?? false) ? 'checked' : '' ?> class="form-checkbox">
                    <?= $p('admin_user_is_banned') ?>
                </label>
                <label class="flex items-center gap-2 text-sm">
                    <input type="checkbox" name="is_discouraged" value="1" <?= ($criteria->isDiscouraged ?? false) ? 'checked' : '' ?> class="form-checkbox">
                    <?= $p('admin_user_is_discouraged') ?>
                </label>
            </div>
            <div class="flex items-end">
                <button type="submit" class="btn btn-primary w-full"><i class="fas fa-search mr-1"></i>
                    <?= $p('admin_user_search_btn') ?>
                </button>
            </div>
        </div>
    </form>
</div>

<!-- Results -->
<?php if (isset($users) && count($users) > 0): ?>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
        <div class="px-4 py-3 border-b border-[var(--color-border-dark)] flex justify-between items-center">
            <span class="text-sm text-dim">
                <?= $p('admin_user_found') ?>: <strong class="text-[var(--color-text-primary)]">
                    <?= $total ?>
                </strong>
            </span>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full">
                <thead>
                    <tr class="border-b border-[var(--color-border-dark)]">
                        <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_user_username') ?>
                        </th>
                        <th
                            class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden md:table-cell">
                            <?= $p('admin_user_email') ?>
                        </th>
                        <th class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_user_state') ?>
                        </th>
                        <th
                            class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden sm:table-cell">
                            <?= $p('admin_user_registered') ?>
                        </th>
                        <th class="text-right px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_user_actions') ?>
                        </th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-[var(--color-border-dark)]">
                    <?php foreach ($users as $u): ?>
                        <tr class="hover:bg-[rgba(99,102,241,0.04)] transition-colors">
                            <td class="px-4 py-2.5">
                                <div class="flex items-center gap-2">
                                    <?= $__callMacro('partials/user_identity::user_avatar', [
                                    'username'  => $u['username'] ?? '?',
                                    'userId'    => (string)($u['id'] ?? 0),
                                    'avatarUrl' => $u['avatar_url'] ?? '',
                                    'size'      => 'sm',
                                ], '') ?>
                                    <span class="text-sm font-medium">
                                        <?= $e($u['username'] ?? '') ?>
                                    </span>
                                </div>
                            </td>
                            <td class="px-4 py-2.5 text-sm text-dim hidden md:table-cell">
                                <?= $e($u['email'] ?? '') ?>
                            </td>
                            <td class="px-4 py-2.5 text-center">
                                <span
                                    class="badge <?= ($u['user_state'] ?? '') === 'valid' ? 'badge-success' : 'badge-warning' ?> text-[0.6rem]">
                                    <?= $p('admin_user_state_' . ($u['user_state'] ?? 'valid')) ?>
                                </span>
                            </td>
                            <td class="px-4 py-2.5 text-center text-xs text-dim hidden sm:table-cell">
                                <?= date('d.m.Y', strtotime($u['register_date'] ?? 'now')) ?>
                            </td>
                            <td class="px-4 py-2.5 text-right">
                                <a href="/admin/users/<?= $u['id'] ?>/edit" class="btn btn-outline btn-sm text-xs"><i
                                        class="fas fa-pen"></i></a>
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
                    <a href="?<?= http_build_query(array_merge($_GET, ['page' => $pg])) ?>"
                        class="w-8 h-8 flex items-center justify-center rounded text-xs <?= $pg === $page ? 'bg-indigo-600 text-white' : 'text-dim hover:bg-[var(--color-surface)]' ?>">
                        <?= $pg ?>
                    </a>
                <?php endfor; ?>
            </div>
        <?php endif; ?>
    </div>
<?php elseif (isset($users)): ?>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-8 text-center">
        <i class="fas fa-user-slash text-3xl text-dim mb-3"></i>
        <p class="text-dim">
            <?= $p('admin_user_no_results') ?>
        </p>
    </div>
<?php endif; ?>