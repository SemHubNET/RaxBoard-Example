<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_usergroup.members_title') . ': ' . $e($group->title); $adminPage = 'user-groups';
</rax:php>

<div class="mx-auto">
    <!-- Header -->
    <div class="flex items-center justify-between mb-4">
        <div class="flex items-center gap-3">
            <a href="/admin/user-groups/<?= $group->id ?>/edit" class="text-dim hover:text-white transition-colors">
                <i class="fas fa-arrow-left"></i>
            </a>
            <div>
                <h2 class="text-lg font-bold text-white"><?= $p('admin_usergroup.members_title') ?></h2>
                <p class="text-xs text-dim">
                    <?= $e($group->title) ?> —
                    <?= $total ?> <?= $p('admin_usergroup.members_count') ?>
                </p>
            </div>
        </div>
    </div>

    <!-- Search + Add Member -->
    <div class="flex flex-col sm:flex-row gap-3 mb-4">
        <form action="/admin/user-groups/<?= $group->id ?>/members" method="GET" class="flex gap-2 flex-1">
            <div class="relative flex-1">
                <i class="fas fa-magnifying-glass absolute left-3 top-1/2 -translate-y-1/2 text-dim text-xs"></i>
                <input type="text" name="q" class="form-control pl-8 text-sm"
                    placeholder="<?= $p('admin_usergroup.search_members') ?>" value="<?= $e($search ?? '') ?>">
            </div>
            <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-search"></i></button>
        </form>

        <!-- Add Member Form -->
        <div x-data="{ open: false }" class="relative">
            <button @click="open = !open"
                class="btn btn-sm bg-green-600/20 text-green-300 hover:bg-green-600/30 border border-green-600/30">
                <i class="fas fa-user-plus mr-1"></i> <?= $p('admin_usergroup.add_member') ?>
            </button>
            <div x-show="open" @click.away="open = false"
                class="absolute right-0 top-full mt-2 z-50 bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4 shadow-2xl w-72">
                <form action="/admin/user-groups/<?= $group->id ?>/members/add" method="POST">
                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                    <input type="hidden" name="group_id" value="<?= $group->id ?>">
                    <label
                        class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5"><?= $p('admin_usergroup.user_id') ?></label>
                    <input type="number" name="user_id" class="form-control text-sm mb-3"
                        placeholder="<?= $p('admin_usergroup.user_id') ?>" min="1" required>
                    <button type="submit" class="btn btn-primary btn-sm w-full">
                        <i class="fas fa-plus mr-1"></i> <?= $p('admin_usergroup.add_to_group') ?>
                    </button>
                </form>
            </div>
        </div>
    </div>

    <!-- Members Table -->
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full">
                <thead>
                    <tr class="border-b border-[var(--color-border-dark)]">
                        <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_usergroup.col_user') ?>
                        </th>
                        <th
                            class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden md:table-cell">
                            <?= $p('admin_usergroup.col_email') ?>
                        </th>
                        <th
                            class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim hidden sm:table-cell">
                            <?= $p('admin_usergroup.col_type') ?>
                        </th>
                        <th class="text-right px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                            <?= $p('admin_usergroup.col_action') ?>
                        </th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-[var(--color-border-dark)]">
                    <rax:if is="isset($users) && count($users) > 0">
                        <rax:foreach loop="$users as $u">
                            <tr class="hover:bg-[rgba(99,102,241,0.04)] transition-colors">
                                <td class="px-4 py-2.5">
                                    <div class="flex items-center gap-3">
                                        <div
                                            class="w-8 h-8 rounded-full bg-indigo-500/20 flex items-center justify-center text-indigo-300 text-xs font-bold">
                                            <?php if (!empty($u['avatar_url'])): ?>
                                                <img src="<?= $e($u['avatar_url']) ?>"
                                                    class="w-8 h-8 rounded-full object-cover" alt="">
                                            <?php else: ?>
                                                <?= strtoupper(substr($u['username'], 0, 1)) ?>
                                            <?php endif; ?>
                                        </div>
                                        <div>
                                            <span class="text-sm text-white font-medium">
                                                <?= $e($u['username']) ?>
                                            </span>
                                            <span class="text-[0.6rem] text-dim ml-1">#
                                                <?= $u['id'] ?>
                                            </span>
                                        </div>
                                    </div>
                                </td>
                                <td class="text-center px-4 py-2.5 text-sm text-dim hidden md:table-cell">
                                    <?= $e($u['email'] ?? '') ?>
                                </td>
                                <td class="text-center px-4 py-2.5 hidden sm:table-cell">
                                    <?php if ($u['is_primary']): ?>
                                        <span
                                            class="px-1.5 py-0.5 bg-indigo-500/15 text-indigo-300 text-[0.6rem] rounded font-bold"><?= $p('admin_usergroup.primary') ?></span>
                                    <?php else: ?>
                                        <span class="text-dim text-xs"><?= $p('admin_usergroup.secondary') ?></span>
                                    <?php endif; ?>
                                </td>
                                <td class="text-right px-4 py-2.5">
                                    <?php if (!$u['is_primary']): ?>
                                        <form action="/admin/user-groups/<?= $group->id ?>/members/remove" method="POST"
                                            class="inline"
                                            onsubmit="event.preventDefault();raxConfirm('<?= $p('admin_usergroup.remove_confirm') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                                            <input type="hidden" name="_csrf_token"
                                                value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                            <input type="hidden" name="group_id" value="<?= $group->id ?>">
                                            <input type="hidden" name="user_id" value="<?= $u['id'] ?>">
                                            <button type="submit"
                                                class="p-1.5 rounded hover:bg-red-500/10 text-dim hover:text-red-400 transition-colors"
                                                title="<?= $p('admin_usergroup.remove_confirm') ?>">
                                                <i class="fas fa-user-minus text-xs"></i>
                                            </button>
                                        </form>
                                    <?php else: ?>
                                        <span class="text-dim/40 text-xs">
                                            <i class="fas fa-lock text-xs"></i>
                                        </span>
                                    <?php endif; ?>
                                </td>
                            </tr>
                        </rax:foreach>
                        <rax:else />
                        <tr>
                            <td colspan="4" class="text-center py-8 text-dim text-sm">
                                <?= $search ? $p('admin_usergroup.no_members_search') : $p('admin_usergroup.no_members') ?>
                            </td>
                        </tr>
                    </rax:if>
                </tbody>
            </table>
        </div>

        <!-- Pagination -->
        <?php if ($total > $perPage): ?>
            <div class="flex items-center justify-center gap-2 p-4 border-t border-[var(--color-border-dark)]">
                <?php $totalPages = (int) ceil($total / $perPage); ?>
                <?php for ($i = 1; $i <= $totalPages; $i++): ?>
                    <?php $params = ['page' => $i];
                    if ($search)
                        $params['q'] = $search; ?>
                    <a href="/admin/user-groups/<?= $group->id ?>/members?<?= http_build_query($params) ?>"
                        class="px-3 py-1 rounded text-sm <?= $i === $page ? 'bg-indigo-500 text-white' : 'text-dim hover:text-white hover:bg-white/5' ?>">
                        <?= $i ?>
                    </a>
                <?php endfor; ?>
            </div>
        <?php endif; ?>
    </div>
</div>