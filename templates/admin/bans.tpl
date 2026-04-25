<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_ban_emails'); $adminPage = 'bans'; </rax:php>

<div class="flex items-center justify-between mb-6">
    <h1 class="text-xl font-bold">
        <?= $p('admin_ban_emails') ?> /
        <?= $p('admin_ban_ips') ?>
    </h1>
</div>

<!-- Flash Messages -->
<?php if ($flashSuccess = ($flash['success'] ?? '')): ?>
    <div
        class="mb-4 p-3 rounded-lg bg-green-500/10 border border-green-500/30 text-green-300 text-sm flex items-center gap-2">
        <i class="fas fa-check-circle"></i> <?= $e($flashSuccess) ?>
    </div>
<?php endif; ?>
<?php if ($flashError = ($flash['error'] ?? '')): ?>
    <div class="mb-4 p-3 rounded-lg bg-red-500/10 border border-red-500/30 text-red-300 text-sm flex items-center gap-2">
        <i class="fas fa-exclamation-circle"></i> <?= $e($flashError) ?>
    </div>
<?php endif; ?>

<!-- Email Bans -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-5 mb-6">
    <h2 class="text-sm font-bold mb-3"><i class="fas fa-envelope-circle-xmark mr-1 text-red-400"></i>
        <?= $p('admin_ban_emails') ?>
    </h2>

    <form method="post" action="/admin/bans/email/add" class="flex gap-2 mb-4">
        <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>" />
        <input type="email" name="email" placeholder="user@example.com or *@domain.com" required
            class="flex-1 bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
        <input type="text" name="reason" placeholder="<?= $p('admin_ban_reason') ?>"
            class="flex-1 bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
        <button type="submit" class="btn btn-danger text-sm px-4 py-2 rounded-lg">
            <i class="fas fa-plus mr-1"></i>
            <?= $p('admin_ban_add_email') ?>
        </button>
    </form>

    <rax:if is="empty($emailBans)">
        <p class="text-dim text-sm"><?= $p('admin_ban_no_emails') ?></p>
        <rax:else />
        <table class="w-full text-sm">
            <thead>
                <tr class="border-b border-[var(--color-border-dark)] text-left text-dim text-xs uppercase">
                    <th class="px-4 py-2"><?= $p('admin_ban_email') ?></th>
                    <th class="px-4 py-2">
                        <?= $p('admin_ban_reason') ?>
                    </th>
                    <th class="px-4 py-2"><?= $p('admin_ban_date') ?></th>
                    <th class="px-4 py-2 text-right">
                        <?= $p('admin_actions') ?>
                    </th>
                </tr>
            </thead>
            <tbody>
                <rax:foreach loop="$emailBans as $ban">
                    <tr class="border-b border-[var(--color-border-dark)] hover:bg-[var(--color-dark-hover)]">
                        <td class="px-4 py-2 font-mono text-red-400">
                            <?= $e($ban['banned_email']) ?>
                        </td>
                        <td class="px-4 py-2 text-dim">
                            <?= $e($ban['reason'] ?? '') ?>
                        </td>
                        <td class="px-4 py-2 text-dim text-xs">
                            <?= !empty($ban['create_date']) ? date('Y-m-d H:i', (int) $ban['create_date']) : '—' ?>
                        </td>
                        <td class="px-4 py-2 text-right">
                            <form method="post" action="/admin/bans/email/remove" class="inline"
                                onsubmit="return this.dataset.confirmed === 'yes'" x-data="{ confirming: false }">
                                <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>" />
                                <input type="hidden" name="email" value="<?= $e($ban['banned_email']) ?>" />
                                <template x-if="!confirming">
                                    <button type="button" @click="confirming = true"
                                        class="text-red-400 hover:text-red-300 text-xs">
                                        <i class="fas fa-trash"></i>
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
                </rax:foreach>
            </tbody>
        </table>
    </rax:if>
</div>

<!-- IP Bans -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-5">
    <h2 class="text-sm font-bold mb-3"><i class="fas fa-shield-halved mr-1 text-amber-400"></i>
        <?= $p('admin_ban_ips') ?>
    </h2>

    <form method="post" action="/admin/bans/ip/add" class="flex gap-2 mb-4">
        <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>" />
        <input type="text" name="ip" placeholder="192.168.1.0/24" required
            class="flex-1 bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
        <select name="type"
            class="bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm">
            <option value="banned"><?= $p('admin_ban_type_banned') ?></option>
            <option value="discouraged"><?= $p('admin_ban_type_discouraged') ?></option>
        </select>
        <input type="text" name="reason" placeholder="<?= $p('admin_ban_reason') ?>"
            class="flex-1 bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
        <button type="submit" class="btn btn-warning text-sm px-4 py-2 rounded-lg">
            <i class="fas fa-plus mr-1"></i>
            <?= $p('admin_ban_add_ip') ?>
        </button>
    </form>

    <rax:if is="empty($ipBans)">
        <p class="text-dim text-sm"><?= $p('admin_ban_no_ips') ?></p>
        <rax:else />
        <table class="w-full text-sm">
            <thead>
                <tr class="border-b border-[var(--color-border-dark)] text-left text-dim text-xs uppercase">
                    <th class="px-4 py-2"><?= $p('admin_ban_ip_address') ?></th>
                    <th class="px-4 py-2"><?= $p('admin_ban_type') ?></th>
                    <th class="px-4 py-2">
                        <?= $p('admin_ban_reason') ?>
                    </th>
                    <th class="px-4 py-2"><?= $p('admin_ban_date') ?></th>
                    <th class="px-4 py-2 text-right">
                        <?= $p('admin_actions') ?>
                    </th>
                </tr>
            </thead>
            <tbody>
                <rax:foreach loop="$ipBans as $ban">
                    <tr class="border-b border-[var(--color-border-dark)] hover:bg-[var(--color-dark-hover)]">
                        <td class="px-4 py-2 font-mono">
                            <?= $e($ban['ip']) ?>
                        </td>
                        <td class="px-4 py-2">
                            <span
                                class="px-2 py-0.5 rounded text-xs <?= $ban['match_type'] === 'banned' ? 'bg-red-500/20 text-red-300' : 'bg-amber-500/20 text-amber-300' ?>">
                                <?= $ban['match_type'] === 'banned' ? $p('admin_ban_type_banned') : $p('admin_ban_type_discouraged') ?>
                            </span>
                        </td>
                        <td class="px-4 py-2 text-dim">
                            <?= $e($ban['reason'] ?? '') ?>
                        </td>
                        <td class="px-4 py-2 text-dim text-xs">
                            <?= !empty($ban['create_date']) ? date('Y-m-d H:i', (int) $ban['create_date']) : '—' ?>
                        </td>
                        <td class="px-4 py-2 text-right">
                            <form method="post" action="/admin/bans/ip/remove" class="inline"
                                onsubmit="return this.dataset.confirmed === 'yes'" x-data="{ confirming: false }">
                                <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>" />
                                <input type="hidden" name="id" value="<?= (int) $ban['ip_match_id'] ?>" />
                                <template x-if="!confirming">
                                    <button type="button" @click="confirming = true"
                                        class="text-red-400 hover:text-red-300 text-xs">
                                        <i class="fas fa-trash"></i>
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
                </rax:foreach>
            </tbody>
        </table>
    </rax:if>
</div>

<!-- User Bans -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-5 mb-6">
    <h2 class="text-sm font-bold mb-3"><i class="fas fa-user-slash mr-1 text-red-400"></i>
        <?= $p('admin_ban_users') ?>
    </h2>

    <rax:if is="empty($userBans)">
        <p class="text-dim text-sm"><?= $p('admin_ban_no_users') ?></p>
        <rax:else />
        <table class="w-full text-sm">
            <thead>
                <tr class="border-b border-[var(--color-border-dark)] text-left text-dim text-xs uppercase">
                    <th class="px-4 py-2"><?= $p('admin_ban_username') ?></th>
                    <th class="px-4 py-2"><?= $p('admin_ban_email') ?></th>
                    <th class="px-4 py-2"><?= $p('admin_ban_reason') ?></th>
                    <th class="px-4 py-2"><?= $p('admin_ban_date') ?></th>
                    <th class="px-4 py-2"><?= $p('ban_duration_label') ?></th>
                    <th class="px-4 py-2 text-right"><?= $p('admin_ban_actions') ?></th>
                </tr>
            </thead>
            <tbody>
                <rax:foreach loop="$userBans as $ban">
                    <tr class="border-b border-[var(--color-border-dark)] hover:bg-white/[0.02] transition">
                        <td class="px-4 py-2 font-medium">
                            <a href="/profile/<?= $e(strtolower($ban['username'] ?? '')) ?>.<?= (int) ($ban['user_id'] ?? 0) ?>"
                                class="text-blue-400 hover:underline"><?= $e($ban['username'] ?? '') ?></a>
                        </td>
                        <td class="px-4 py-2 text-dim"><?= $e($ban['email'] ?? '') ?></td>
                        <td class="px-4 py-2 text-dim"><?= $e($ban['user_reason'] ?? '') ?></td>
                        <td class="px-4 py-2 text-dim text-xs">
                            <?= !empty($ban['ban_date']) ? date('Y-m-d H:i', (int) $ban['ban_date']) : '—' ?>
                        </td>
                        <td class="px-4 py-2">
                            <?php $endDate = (int) ($ban['end_date'] ?? 0); ?>
                            <?php if ($endDate === 0): ?>
                                <span
                                    class="px-2 py-0.5 rounded text-xs bg-red-500/20 text-red-300"><?= $p('ban_permanent') ?></span>
                            <?php elseif ($endDate > time()): ?>
                                <?php
                                $rem = $endDate - time();
                                $d = intdiv($rem, 86400);
                                $h = intdiv($rem % 86400, 3600);
                                ?>
                                <span class="px-2 py-0.5 rounded text-xs bg-amber-500/20 text-amber-300">
                                    <?= $d > 0 ? $d . 'd ' : '' ?>     <?= $h ?>h
                                </span>
                            <?php else: ?>
                                <span class="px-2 py-0.5 rounded text-xs bg-green-500/20 text-green-300"><?= $p('admin_ban_expired') ?></span>
                            <?php endif; ?>
                        </td>
                        <td class="px-4 py-2 text-right">
                            <form method="post" action="/admin/bans/user/remove" class="inline"
                                onsubmit="return this.dataset.confirmed === 'yes'" x-data="{ confirming: false }">
                                <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>" />
                                <input type="hidden" name="id" value="<?= (int) $ban['id'] ?>" />
                                <template x-if="!confirming">
                                    <button type="button" @click="confirming = true"
                                        class="text-green-400 hover:text-green-300 text-xs"
                                        title="<?= $p('admin_ban_unban') ?>">
                                        <i class="fas fa-user-check"></i>
                                    </button>
                                </template>
                                <template x-if="confirming">
                                    <span class="inline-flex gap-1 items-center">
                                        <button type="submit" @click="$el.closest('form').dataset.confirmed = 'yes'"
                                            class="text-xs bg-green-500/20 text-green-300 px-2 py-0.5 rounded hover:bg-green-500/30">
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
                </rax:foreach>
            </tbody>
        </table>
    </rax:if>
</div>