<rax:extends template="layouts/main" />

<rax:php> $pageTitle = $p('conversation_inbox_title') ?? 'Conversations'; </rax:php>

<rax:hook name="conversation_inbox_above" />

<?php
$flashError = $flashError ?? '';
?>
<?php if ($flashError): ?>
    <div class="rounded-xl p-4 mb-6 rbs7-f8f55e0d"
       >
        <div class="flex items-center gap-2">
            <i class="fas fa-exclamation-circle rbs7-a7ceb264"></i>
            <p class="text-sm rbs7-a7ceb264"><?= htmlspecialchars($flashError) ?></p>
        </div>
    </div>
<?php endif; ?>

<!-- Header -->
<div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 mb-6">
    <div class="flex items-center gap-3">
        <h1 class="text-2xl font-semibold rbs7-7bb0102d">
            <?= $p('conversation_inbox_title') ?>
        </h1>
        <?php if ($unreadCount > 0): ?>
            <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold text-white rbs7-a40d2afc"
               >
                <?= (int) $unreadCount ?>     <?= $p('conversation_unread') ?>
            </span>
        <?php endif; ?>
    </div>
    <a href="/conversations/create" class="btn btn-primary shrink-0">
        <i class="fas fa-plus mr-1.5"></i>
        <?= $p('conversation_new') ?>
    </a>
</div>

<div class="flex gap-6">
    <!-- Main Content -->
    <div class="flex-1 min-w-0">

        <!-- Conversation List -->
        <?php if (!empty($conversations) && count($conversations) > 0): ?>
            <div class="rounded-xl overflow-hidden rbs7-b2d3daea">
                <?php foreach ($conversations as $conv):
                    // Unread detection via entity method
                    $isUnread = $conv->isUnread();
                    // Last message info from entity properties
                    $lastUser = $conv->lastMessageUsername ?? '';
                    $snippet = $lastUser ? ($lastUser . ': ' . $p('conversation_replied') ?? 'replied') : '';
                    // Time formatting
                    $timeAgo = '';
                    if ($conv->lastMessageDate) {
                        $ts = strtotime($conv->lastMessageDate);
                        $diff = time() - $ts;
                        if ($diff < 60)
                            $timeAgo = 'just now';
                        elseif ($diff < 3600)
                            $timeAgo = floor($diff / 60) . 'm ago';
                        elseif ($diff < 86400)
                            $timeAgo = floor($diff / 3600) . 'h ago';
                        elseif ($diff < 604800)
                            $timeAgo = floor($diff / 86400) . 'd ago';
                        else
                            $timeAgo = date('M j', $ts);
                    }
                    // Avatar from last message username
                    $avatarInitial = $lastUser ? strtoupper(mb_substr($lastUser, 0, 1)) : strtoupper(mb_substr($conv->title, 0, 1));
                    $colors = ['#6366f1', '#8b5cf6', '#ec4899', '#f43f5e', '#f97316', '#eab308', '#22c55e', '#06b6d4'];
                    $bgColor = $colors[$conv->id % count($colors)];
                    ?>
                    <a href="/conversations/<?= $conv->id ?>" class="block p-4 transition-colors no-underline"
                        style="border-bottom: 1px solid var(--border); <?= $isUnread ? 'background: color-mix(in srgb, var(--primary) 5%, transparent);' : '' ?>"
                        onmouseover="this.style.background='color-mix(in srgb, var(--muted) 50%, transparent)'"
                        onmouseout="this.style.background='<?= $isUnread ? 'color-mix(in srgb, var(--primary) 5%, transparent)' : 'transparent' ?>'">
                        <div class="flex gap-4">
                            <!-- Avatar -->
                            <div class="relative shrink-0">
                                <div class="w-12 h-12 rounded-full flex items-center justify-center text-white font-bold text-lg"
                                    style="background: <?= $bgColor ?>;">
                                    <?= $avatarInitial ?>
                                </div>
                            </div>

                            <!-- Content -->
                            <div class="flex-1 min-w-0">
                                <div class="flex items-start justify-between gap-2 mb-1">
                                    <h3 class="font-semibold text-sm truncate <?= $isUnread ? '' : '' ?> rbs7-7bb0102d"
                                       >
                                        <?= htmlspecialchars($conv->title) ?>
                                    </h3>
                                    <div class="flex items-center gap-2 shrink-0">
                                        <span class="text-xs rbs7-8c2f1735">
                                            <?= $timeAgo ?>
                                        </span>
                                        <?php if ($isUnread): ?>
                                            <span class="w-2.5 h-2.5 rounded-full inline-block rbs7-a40d2afc"
                                               ></span>
                                        <?php endif; ?>
                                    </div>
                                </div>
                                <div class="flex items-center gap-2 text-sm rbs7-8c2f1735">
                                    <?php if ($lastUser): ?>
                                        <span class="truncate"><?= htmlspecialchars($lastUser) ?></span>
                                        <span>·</span>
                                    <?php endif; ?>
                                    <span><?= $conv->replyCount ?>         <?= $p('conversation_replies') ?? 'replies' ?></span>
                                    <span>·</span>
                                    <span><?= $conv->recipientCount ?>         <?= $p('conversation_participants') ?></span>
                                </div>
                            </div>
                        </div>
                    </a>
                <?php endforeach; ?>
            </div>

            <!-- Pagination -->
            <?php if (($totalPages ?? 1) > 1): ?>
                <div class="flex justify-center gap-2 mt-6">
                    <?php for ($pg = 1; $pg <= $totalPages; $pg++): ?>
                        <a href="?page=<?= $pg ?>"
                            class="w-9 h-9 rounded-lg flex items-center justify-center text-sm no-underline transition-colors"
                            style="<?= $pg === ($page ?? 1)
                                ? 'background: var(--primary); color: #fff;'
                                : 'background: var(--surface); border: 1px solid var(--border); color: var(--foreground);' ?>">
                            <?= $pg ?>
                        </a>
                    <?php endfor; ?>
                </div>
            <?php endif; ?>

        <?php else: ?>
            <!-- Empty State -->
            <div class="text-center py-16 rounded-xl rbs7-b2d3daea">
                <i class="fas fa-envelope text-4xl mb-4 rbs7-7e7559eb"></i>
                <h3 class="font-semibold mb-2 rbs7-7bb0102d">
                    <?= $p('conversation_no_conversations') ?>
                </h3>
                <p class="text-sm mb-4 rbs7-8c2f1735">
                    <?= $p('conversation_no_conversations_desc') ?>
                </p>
                <a href="/conversations/create" class="btn btn-primary">
                    <i class="fas fa-plus mr-1.5"></i>
                    <?= $p('conversation_start_first') ?>
                </a>
            </div>
        <?php endif; ?>
    </div>

    <!-- Right Sidebar -->
    <aside class="w-64 shrink-0 space-y-6 hidden lg:block">
        <div class="rounded-xl p-5 rbs7-b2d3daea">
            <h3 class="font-semibold mb-4 rbs7-7bb0102d">
                <?= $p('conversation_overview') ?>
            </h3>
            <div class="space-y-3">
                <div class="flex justify-between items-center">
                    <span class="text-sm rbs7-8c2f1735"><?= $p('conversation_total') ?></span>
                    <span class="font-semibold rbs7-7bb0102d"><?= (int) ($total ?? 0) ?></span>
                </div>
                <div class="flex justify-between items-center">
                    <span class="text-sm rbs7-8c2f1735"
                       ><?= $p('conversation_unread_label') ?></span>
                    <span class="font-semibold rbs7-035cc887"><?= (int) ($unreadCount ?? 0) ?></span>
                </div>
            </div>
        </div>
    </aside>
</div>