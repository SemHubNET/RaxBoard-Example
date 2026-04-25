<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin.warnings_title'); $adminPage = 'warnings'; </rax:php>

<!-- Alerts -->
<rax:if is="isset($_GET['issued'])">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i> <?= $p('admin.warnings_issued') ?></div>
</rax:if>
<rax:if is="isset($_GET['deleted'])">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i> <?= $p('admin.warnings_deleted') ?></div>
</rax:if>
<rax:if is="isset($_GET['expired'])">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i> <?= $p('admin.warnings_expired') ?></div>
</rax:if>
<rax:if is="isset($_GET['action_saved'])">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i> <?= $p('admin.warnings_action_saved') ?>
    </div>
</rax:if>
<rax:if is="isset($_GET['action_deleted'])">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i> <?= $p('admin.warnings_action_deleted') ?>
    </div>
</rax:if>
<rax:if is="isset($_GET['error'])">
    <div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i>
        <?= $p('admin.warnings_error_required') ?>
    </div>
</rax:if>

<!-- Stats Cards -->
<?php $st = $stats ?? ['total' => 0, 'active' => 0, 'expired' => 0, 'total_points' => 0]; ?>
<div class="grid grid-cols-2 sm:grid-cols-4 gap-3 mb-5">
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-indigo-500/15 flex items-center justify-center">
                <i class="fas fa-exclamation-triangle text-indigo-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $st['total'] ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin.warnings_stat_total') ?>
                </div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-amber-500/15 flex items-center justify-center">
                <i class="fas fa-circle-exclamation text-amber-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $st['active'] ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin.warnings_stat_active') ?>
                </div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-green-500/15 flex items-center justify-center">
                <i class="fas fa-clock-rotate-left text-green-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $st['expired'] ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin.warnings_stat_expired') ?>
                </div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-red-500/15 flex items-center justify-center">
                <i class="fas fa-bolt text-red-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $st['total_points'] ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin.warnings_stat_points') ?>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Header + Actions -->
<div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 mb-4">
    <p class="text-xs text-dim"><?= $p('admin.warnings_subtitle') ?></p>
    <button type="button" class="btn btn-sm btn-primary"
        onclick="document.getElementById('issueWarningModal').classList.toggle('hidden')">
        <i class="fas fa-plus mr-1"></i> <?= $p('admin.warnings_issue') ?>
    </button>
</div>

<!-- Issue Warning Form (Collapsible) -->
<div id="issueWarningModal" class="hidden mb-5">
    <div class="card p-5">
        <h3 class="text-sm font-bold mb-4"><i class="fas fa-exclamation-triangle mr-1 text-amber-400"></i>
            <?= $p('admin.warnings_issue') ?>
        </h3>
        <form method="POST" action="/admin/warnings/issue">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
                <div>
                    <label class="form-label"><?= $p('admin.warnings_form_user') ?> <span
                            class="text-red-400">*</span></label>
                    <div class="relative">
                        <input type="text" id="userSearchInput" class="form-control" autocomplete="off"
                            placeholder="<?= $p('admin.warnings_search_user_ph') ?>">
                        <input type="hidden" name="user_id" id="userIdInput">
                        <div id="userSearchResults"
                            class="absolute z-50 w-full mt-1 bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-lg shadow-xl hidden max-h-48 overflow-y-auto">
                        </div>
                    </div>
                </div>
                <div>
                    <label class="form-label"><?= $p('admin.warnings_form_title') ?> <span
                            class="text-red-400">*</span></label>
                    <input type="text" name="title" class="form-control" required
                        placeholder="<?= $p('admin.warnings_title_placeholder') ?>">
                </div>
                <div>
                    <label class="form-label"><?= $p('admin.warnings_form_points') ?></label>
                    <input type="number" name="points" class="form-control" value="1" min="0" max="100">
                </div>
                <div>
                    <label class="form-label"><?= $p('admin.warnings_form_expiry') ?></label>
                    <input type="date" name="expiry_date" class="form-control">
                </div>
            </div>
            <div class="mt-3">
                <label class="form-label"><?= $p('admin.warnings_form_notes') ?></label>
                <textarea name="notes" rows="2" class="form-control text-xs"
                    placeholder="<?= $p('admin_mod_notes_placeholder') ?? 'Internal moderator notes...' ?>"></textarea>
            </div>
            <div class="flex justify-end gap-2 mt-4">
                <button type="button" class="btn btn-ghost btn-sm"
                    onclick="document.getElementById('issueWarningModal').classList.add('hidden')">
                    <?= $p('admin_cancel') ?>
                </button>
                <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-gavel mr-1"></i>
                    <?= $p('admin.warnings_issue') ?>
                </button>
            </div>
        </form>
    </div>
</div>

<!-- Filters -->
<div class="flex flex-wrap gap-2 mb-4">
    <a href="/admin/warnings" class="btn btn-sm <?= empty($filterStatus) ? 'btn-primary' : 'btn-ghost' ?>">
        <?= $p('admin.warnings_filter_all') ?> (<?= $st['total'] ?>)
    </a>
    <a href="/admin/warnings?status=active"
        class="btn btn-sm <?= ($filterStatus ?? '') === 'active' ? 'btn-primary' : 'btn-ghost' ?>">
        <?= $p('admin.warnings_filter_active') ?> (<?= $st['active'] ?>)
    </a>
    <a href="/admin/warnings?status=expired"
        class="btn btn-sm <?= ($filterStatus ?? '') === 'expired' ? 'btn-primary' : 'btn-ghost' ?>">
        <?= $p('admin.warnings_filter_expired') ?> (<?= $st['expired'] ?>)
    </a>
</div>

<!-- Warnings Table -->
<div class="card overflow-hidden">
    <div class="overflow-x-auto">
        <table class="w-full text-sm">
            <thead>
                <tr class="border-b border-[var(--color-border-dark)] bg-[rgba(99,102,241,0.04)]">
                    <th class="px-4 py-3 text-left text-xs font-semibold text-dim"><?= $p('admin.warnings_col_id') ?>
                    </th>
                    <th class="px-4 py-3 text-left text-xs font-semibold text-dim"><?= $p('admin.warnings_col_user') ?>
                    </th>
                    <th class="px-4 py-3 text-left text-xs font-semibold text-dim"><?= $p('admin.warnings_col_title') ?>
                    </th>
                    <th class="px-4 py-3 text-center text-xs font-semibold text-dim">
                        <?= $p('admin.warnings_col_points') ?>
                    </th>
                    <th class="px-4 py-3 text-left text-xs font-semibold text-dim hidden md:table-cell">
                        <?= $p('admin.warnings_col_moderator') ?>
                    </th>
                    <th class="px-4 py-3 text-left text-xs font-semibold text-dim hidden sm:table-cell">
                        <?= $p('admin.warnings_col_date') ?>
                    </th>
                    <th class="px-4 py-3 text-center text-xs font-semibold text-dim">
                        <?= $p('admin.warnings_col_status') ?>
                    </th>
                    <th class="px-4 py-3 text-right text-xs font-semibold text-dim">
                        <?= $p('admin_bbcode_col_actions') ?>
                    </th>
                </tr>
            </thead>
            <tbody class="divide-y divide-[var(--color-border-dark)]">
                <rax:if is="isset($warnings) && count($warnings) > 0">
                    <?php foreach ($warnings as $w): ?>
                        <tr class="hover:bg-[rgba(99,102,241,0.04)] transition-colors">
                            <td class="px-4 py-3 text-dim text-xs">#<?= (int) $w['id'] ?></td>
                            <td class="px-4 py-3">
                                <a href="/admin/users/<?= (int) $w['user_id'] ?>/edit"
                                    class="font-medium text-[var(--color-primary-400)] hover:underline text-sm">
                                    <?= htmlspecialchars($w['warned_username'] ?? 'User #' . $w['user_id']) ?>
                                </a>
                            </td>
                            <td class="px-4 py-3">
                                <div class="text-sm"><?= htmlspecialchars($w['title'] ?? '') ?></div>
                                <?php if (!empty($w['notes'])): ?>
                                    <div class="text-[0.65rem] text-dim mt-0.5"><?= htmlspecialchars($w['notes']) ?></div>
                                <?php endif; ?>
                            </td>
                            <td class="px-4 py-3 text-center">
                                <span class="badge badge-warning"><?= (int) ($w['points'] ?? 0) ?></span>
                            </td>
                            <td class="px-4 py-3 text-sm text-dim hidden md:table-cell">
                                <?= htmlspecialchars($w['moderator_username'] ?? 'System') ?>
                            </td>
                            <td class="px-4 py-3 text-xs text-dim hidden sm:table-cell">
                                <?= isset($w['created_at']) ? date('d.m.Y H:i', strtotime($w['created_at'])) : '—' ?>
                            </td>
                            <td class="px-4 py-3 text-center">
                                <?php if ((int) ($w['is_expired'] ?? 0)): ?>
                                    <span
                                        class="badge badge-success text-[0.5rem]"><?= $p('admin.warnings_status_expired') ?></span>
                                <?php else: ?>
                                    <span
                                        class="badge badge-warning text-[0.5rem]"><?= $p('admin.warnings_status_active') ?></span>
                                <?php endif; ?>
                            </td>
                            <td class="px-4 py-3">
                                <div class="flex items-center gap-1 justify-end">
                                    <?php if (!(int) ($w['is_expired'] ?? 0)): ?>
                                        <form method="POST" action="/admin/warnings/<?= (int) $w['id'] ?>/expire" class="inline"
                                            x-data="{ confirming: false }" onsubmit="return this.dataset.confirmed === 'yes'">
                                            <input type="hidden" name="_csrf_token"
                                                value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                            <template x-if="!confirming">
                                                <button type="button" @click="confirming = true"
                                                    class="btn btn-icon btn-ghost btn-sm"
                                                    title="<?= $p('admin.warnings_confirm_expire') ?>">
                                                    <i class="fas fa-clock text-xs text-amber-400"></i>
                                                </button>
                                            </template>
                                            <template x-if="confirming">
                                                <span class="inline-flex gap-1 items-center">
                                                    <button type="submit" @click="$el.closest('form').dataset.confirmed = 'yes'"
                                                        class="text-xs bg-amber-500/20 text-amber-300 px-2 py-0.5 rounded hover:bg-amber-500/30">
                                                        <?= $p('admin_confirm') ?>
                                                    </button>
                                                    <button type="button" @click="confirming = false"
                                                        class="text-xs text-dim hover:text-white px-1">
                                                        <?= $p('admin_cancel') ?>
                                                    </button>
                                                </span>
                                            </template>
                                        </form>
                                    <?php endif; ?>
                                    <form method="POST" action="/admin/warnings/<?= (int) $w['id'] ?>/delete" class="inline"
                                        x-data="{ confirming: false }" onsubmit="return this.dataset.confirmed === 'yes'">
                                        <input type="hidden" name="_csrf_token"
                                            value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                        <template x-if="!confirming">
                                            <button type="button" @click="confirming = true"
                                                class="btn btn-icon btn-ghost btn-sm text-[var(--color-danger)]"
                                                title="<?= $p('admin_delete') ?>">
                                                <i class="fas fa-trash text-xs"></i>
                                            </button>
                                        </template>
                                        <template x-if="confirming">
                                            <span class="inline-flex gap-1 items-center">
                                                <button type="submit" @click="$el.closest('form').dataset.confirmed = 'yes'"
                                                    class="text-xs bg-red-500/20 text-red-300 px-2 py-0.5 rounded hover:bg-red-500/30">
                                                    <?= $p('admin_confirm') ?>
                                                </button>
                                                <button type="button" @click="confirming = false"
                                                    class="text-xs text-dim hover:text-white px-1">
                                                    <?= $p('admin_cancel') ?>
                                                </button>
                                            </span>
                                        </template>
                                    </form>
                                </div>
                            </td>
                        </tr>
                    <?php endforeach; ?>
                    <rax:else />
                    <tr>
                        <td colspan="8" class="px-4 py-8 text-center text-dim">
                            <i class="fas fa-shield-halved text-2xl mb-2 block"></i>
                            <p class="text-sm"><?= $p('admin.warnings_none') ?></p>
                        </td>
                    </tr>
                </rax:if>
            </tbody>
        </table>
    </div>
</div>

<!-- Pagination -->
<rax:if is="isset($totalPages) && $totalPages > 1">
    <div class="flex justify-center gap-1 mt-4">
        <?php
        $baseUrl = '/admin/warnings?';
        if (!empty($filterStatus))
            $baseUrl .= 'status=' . urlencode($filterStatus) . '&';
        if (!empty($filterUserId))
            $baseUrl .= 'user_id=' . $filterUserId . '&';
        for ($_pg = 1; $_pg <= $totalPages; $_pg++): ?>
            <a href="<?= $baseUrl ?>page=<?= $_pg ?>"
                class="px-3 py-1.5 rounded-lg text-xs <?= ($_pg === ($currentPage ?? 1)) ? 'bg-[var(--color-primary-500)] text-white' : 'bg-white/5 text-dim hover:bg-white/10' ?> transition-colors">
                <?= $_pg ?>
            </a>
        <?php endfor; ?>
    </div>
</rax:if>

<!-- Warning Actions (Thresholds) -->
<div class="mt-8">
    <div class="flex items-center justify-between mb-4">
        <div>
            <h3 class="text-sm font-bold text-white"><?= $p('admin.warnings_actions_title') ?></h3>
            <p class="text-[0.65rem] text-dim mt-0.5"><?= $p('admin.warnings_actions_subtitle') ?></p>
        </div>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-2 gap-5">
        <!-- Current Actions -->
        <div class="card overflow-hidden">
            <?php if (!empty($actions)): ?>
                <table class="w-full text-sm">
                    <thead>
                        <tr class="border-b border-[var(--color-border-dark)] bg-[rgba(99,102,241,0.04)]">
                            <th class="px-4 py-2.5 text-left text-xs font-semibold text-dim">
                                <?= $p('admin.warnings_actions_threshold') ?>
                            </th>
                            <th class="px-4 py-2.5 text-left text-xs font-semibold text-dim">
                                <?= $p('admin.warnings_actions_type') ?>
                            </th>
                            <th class="px-4 py-2.5 text-center text-xs font-semibold text-dim">
                                <?= $p('admin.warnings_actions_ban_days') ?>
                            </th>
                            <th class="px-4 py-2.5 text-right text-xs font-semibold text-dim"></th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-[var(--color-border-dark)]">
                        <?php foreach ($actions as $action): ?>
                            <tr class="hover:bg-[rgba(99,102,241,0.04)] transition-colors">
                                <td class="px-4 py-2.5">
                                    <span class="badge badge-warning"><?= (int) $action['points_threshold'] ?>
                                        <?= $p('admin.warnings_pts_suffix') ?></span>
                                </td>
                                <td class="px-4 py-2.5 text-sm">
                                    <?php if (($action['action_type'] ?? '') === 'ban'): ?>
                                        <i class="fas fa-ban text-red-400 mr-1"></i>
                                    <?php elseif (($action['action_type'] ?? '') === 'discourage'): ?>
                                        <i class="fas fa-exclamation-circle text-amber-400 mr-1"></i>
                                    <?php elseif (($action['action_type'] ?? '') === 'post_moderation'): ?>
                                        <i class="fas fa-comment-slash text-blue-400 mr-1"></i>
                                    <?php else: ?>
                                        <i class="fas fa-bolt text-yellow-400 mr-1"></i>
                                    <?php endif; ?>
                                    <?= htmlspecialchars(ucfirst(str_replace('_', ' ', $action['action_type'] ?? ''))) ?>
                                </td>
                                <td class="px-4 py-2.5 text-center text-sm">
                                    <?= (int) $action['ban_length_days'] === 0
                                        ? '<span class="text-red-400 font-bold">' . $p('admin.warnings_actions_ban_perm') . '</span>'
                                        : (int) $action['ban_length_days'] . ' ' . $p('admin.warnings_days') ?>
                                </td>
                                <td class="px-4 py-2.5 text-right">
                                    <form method="POST" action="/admin/warning-actions/<?= (int) $action['id'] ?>/delete"
                                        class="inline" x-data="{ confirming: false }"
                                        onsubmit="return this.dataset.confirmed === 'yes'">
                                        <input type="hidden" name="_csrf_token"
                                            value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                        <template x-if="!confirming">
                                            <button type="button" @click="confirming = true"
                                                class="btn btn-icon btn-ghost btn-sm text-[var(--color-danger)]">
                                                <i class="fas fa-trash text-xs"></i>
                                            </button>
                                        </template>
                                        <template x-if="confirming">
                                            <span class="inline-flex gap-1 items-center">
                                                <button type="submit" @click="$el.closest('form').dataset.confirmed = 'yes'"
                                                    class="text-xs bg-red-500/20 text-red-300 px-2 py-0.5 rounded hover:bg-red-500/30">
                                                    <?= $p('admin_confirm') ?>
                                                </button>
                                                <button type="button" @click="confirming = false"
                                                    class="text-xs text-dim hover:text-white px-1">
                                                    <?= $p('admin_cancel') ?>
                                                </button>
                                            </span>
                                        </template>
                                    </form>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            <?php else: ?>
                <div class="py-6 text-center text-sm text-dim">
                    <i class="fas fa-bolt text-2xl mb-2 block"></i>
                    <?= $p('admin.warnings_actions_none') ?>
                </div>
            <?php endif; ?>
        </div>

        <!-- Add Action Form -->
        <div class="card p-5">
            <h4 class="text-xs font-bold mb-3"><i class="fas fa-plus text-[var(--color-primary-400)] mr-1"></i>
                <?= $p('admin.warnings_actions_add') ?>
            </h4>
            <form method="POST" action="/admin/warning-actions/store">
                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                <div class="space-y-3">
                    <div>
                        <label class="form-label"><?= $p('admin.warnings_actions_threshold') ?></label>
                        <input type="number" name="points_threshold" class="form-control" min="1" value="10" required>
                    </div>
                    <div>
                        <label class="form-label"><?= $p('admin.warnings_actions_type') ?></label>
                        <select name="action_type" class="form-control">
                            <option value="ban"><?= $p('admin.warnings_action_ban') ?></option>
                            <option value="discourage"><?= $p('admin.warnings_action_discourage') ?></option>
                            <option value="post_moderation"><?= $p('admin.warnings_action_post_moderation') ?></option>
                        </select>
                    </div>
                    <div>
                        <label class="form-label"><?= $p('admin.warnings_actions_ban_days') ?></label>
                        <input type="number" name="ban_length_days" class="form-control" min="0" value="7"
                            placeholder="<?= $p('admin.warnings_perm_placeholder') ?>">
                        <p class="text-[0.6rem] text-dim mt-1">0 = <?= $p('admin.warnings_actions_ban_perm') ?></p>
                    </div>
                    <button type="submit" class="btn btn-primary btn-sm w-full"><i class="fas fa-plus mr-1"></i>
                        <?= $p('admin.warnings_actions_add') ?>
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    (function () {
        var input = document.getElementById('userSearchInput');
        var hidden = document.getElementById('userIdInput');
        var results = document.getElementById('userSearchResults');
        if (!input) return;

        var debounce;
        input.addEventListener('input', function () {
            clearTimeout(debounce);
            var q = this.value.trim();
            if (q.length < 2) { results.classList.add('hidden'); return; }
            debounce = setTimeout(function () {
                fetch('/admin/warnings/search-users?q=' + encodeURIComponent(q))
                    .then(function (r) { return r.json(); })
                    .then(function (users) {
                        if (!users.length) { results.classList.add('hidden'); return; }
                        results.innerHTML = '';
                        users.forEach(function (u) {
                            var div = document.createElement('div');
                            div.className = 'px-3 py-2 hover:bg-white/10 cursor-pointer text-sm transition-colors';
                            div.textContent = u.username + ' (#' + u.id + ')';
                            div.addEventListener('click', function () {
                                input.value = u.username;
                                hidden.value = u.id;
                                results.classList.add('hidden');
                            });
                            results.appendChild(div);
                        });
                        results.classList.remove('hidden');
                    });
            }, 300);
        });

        document.addEventListener('click', function (e) {
            if (!results.contains(e.target) && e.target !== input) results.classList.add('hidden');
        });
    })();
</script>