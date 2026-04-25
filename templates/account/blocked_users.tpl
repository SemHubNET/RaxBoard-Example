<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('settings_blocked_users'); $activePage = 'blocked'; </rax:php>

<div class="flex gap-8 rbs7-b1d9891f">
    <?php $activePage = 'blocked'; ?>
    <rax:include template="partials/account_sidebar" />

    <div class="flex-1 min-w-0">
        <div class="mb-6">
            <h1 class="text-2xl font-semibold mb-1 rbs7-7bb0102d">
                <?= $p('settings_blocked_users') ?>
            </h1>
            <p class="text-sm rbs7-8c2f1735"><?= $p('blocked_page_desc') ?></p>
        </div>

        <?php if (!empty($blocks) && count($blocks) > 0): ?>
            <div class="rounded-xl overflow-hidden rbs7-b2d3daea">
                <?php foreach ($blocks as $idx => $block):
                    $bUser = $block['username'] ?? $block['blocked_username'] ?? '';
                    $bAvatar = $block['avatar_url'] ?? '';
                    $bDate = isset($block['blocked_at']) ? date('M j, Y', strtotime($block['blocked_at'])) : (isset($block['created_at']) ? date('M j, Y', is_numeric($block['created_at']) ? (int) $block['created_at'] : strtotime($block['created_at'])) : '');
                    $bId = $block['blocked_user_id'] ?? $block['user_id'] ?? 0;
                    $initial = strtoupper(mb_substr($bUser, 0, 1));
                    $palette = ['#ef4444', '#f97316', '#eab308', '#22c55e', '#06b6d4', '#3b82f6', '#6366f1', '#8b5cf6'];
                    $color = $palette[((int) $bId) % count($palette)];
                    ?>
                    <div class="px-6 py-5 flex items-center gap-4 transition-colors"
                        style="<?= $idx < count($blocks) - 1 ? 'border-bottom: 1px solid var(--border);' : '' ?>"
                        onmouseover="this.style.background='var(--muted)'" onmouseout="this.style.background='transparent'">
                        <!-- Avatar -->
                        <?php if ($bAvatar): ?>
                            <img src="<?= htmlspecialchars($bAvatar) ?>" alt="" class="w-10 h-10 rounded-full object-cover">
                        <?php else: ?>
                            <div class="w-10 h-10 rounded-full flex items-center justify-center text-white text-sm font-bold"
                                style="background: <?= $color ?>;"><?= $initial ?></div>
                        <?php endif; ?>

                        <!-- Info -->
                        <div class="flex-1 min-w-0">
                            <div class="font-medium text-sm truncate rbs7-7bb0102d">
                                <?= htmlspecialchars($bUser) ?>
                            </div>
                            <div class="text-xs rbs7-8c2f1735"><?= $p('blocked_since') ?>
                                <?= $bDate ?>
                            </div>
                        </div>

                        <!-- Unblock -->
                        <form action="/account/blocked-users/<?= (int) $bId ?>/unblock" method="post" class="shrink-0"
                            onsubmit="return confirm('<?= $p('blocked_unblock_confirm') ?>')">
                            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                            <button type="submit"
                                class="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs font-medium transition-colors rbs7-54c969a4"
                               
                                onmouseover="this.style.background='color-mix(in srgb, var(--danger) 15%, transparent)'"
                                onmouseout="this.style.background='color-mix(in srgb, var(--danger) 8%, transparent)'">
                                <i class="fas fa-user-check rbs7-2115502d"></i> <?= $p('blocked_unblock') ?>
                            </button>
                        </form>
                    </div>
                <?php endforeach; ?>
            </div>

            <!-- Pagination -->
            <?php if (($totalPages ?? 1) > 1): ?>
                <div class="flex items-center justify-center gap-2 mt-6">
                    <?php for ($_pg = 1; $_pg <= $totalPages; $_pg++): ?>
                        <a href="?page=<?= $_pg ?>"
                            class="w-9 h-9 rounded-lg flex items-center justify-center text-sm no-underline transition-colors"
                            style="<?= $_pg === ($page ?? 1) ? 'background: var(--primary); color: #fff;' : 'background: var(--surface); border: 1px solid var(--border); color: var(--foreground);' ?>"><?= $_pg ?></a>
                    <?php endfor; ?>
                </div>
            <?php endif; ?>

            <div class="text-center mt-4">
                <p class="text-xs rbs7-8c2f1735"><?= (int) ($total ?? count($blocks)) ?>
                    <?= $p('blocked_total_users') ?>
                </p>
            </div>
        <?php else: ?>
            <div class="text-center py-20 rounded-xl rbs7-b2d3daea">
                <div class="w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4 rbs7-9d8bb9e0"
                   >
                    <i class="fas fa-user-friends text-2xl rbs7-cab00454"></i>
                </div>
                <h3 class="font-semibold mb-2 rbs7-7bb0102d"><?= $p('blocked_no_users') ?></h3>
                <p class="text-sm rbs7-8c2f1735"><?= $p('blocked_no_users_desc') ?></p>
            </div>
        <?php endif; ?>
    </div>
</div>