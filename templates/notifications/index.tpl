<rax:extends template="layouts/main" />

<rax:php> $pageTitle = $p('notification_title') ?? 'Notifications'; </rax:php>

<rax:hook name="notification_list_above" />
<div class="flex gap-6">
    <!-- Main Content -->
    <div class="flex-1 min-w-0">
        <!-- Header -->
        <div class="flex items-center justify-between gap-4 mb-6">
            <div class="flex items-center gap-3">
                <h1 class="text-2xl font-semibold rbs7-7bb0102d">
                    <?= $p('notification_title') ?>
                </h1>
                <?php if (($unreadCount ?? 0) > 0): ?>
                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold text-white rbs7-a40d2afc"
                       >
                        <?= (int) $unreadCount ?>
                    </span>
                <?php endif; ?>
            </div>
            <?php if (($unreadCount ?? 0) > 0): ?>
                <form action="/notifications/mark-read" method="post" id="markAllReadForm">
                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                    <button type="submit" class="text-sm font-medium no-underline transition-colors px-3 py-1.5 rounded-lg rbs7-ddbb5a21"
                       
                        onmouseover="this.style.background='color-mix(in srgb, var(--primary) 15%, transparent)'"
                        onmouseout="this.style.background='color-mix(in srgb, var(--primary) 10%, transparent)'">
                        <i class="fas fa-check-double mr-1"></i>
                        <?= $p('notification_mark_all_read') ?>
                    </button>
                </form>
            <?php endif; ?>
        </div>

        <!-- Tabs: All / Unread -->
        <div class="flex items-center gap-1 mb-6 p-1 rounded-lg rbs7-a2fb85dd"
           >
            <button type="button" id="tab-all" onclick="switchTab('all')"
                class="px-4 py-1.5 rounded-md text-sm font-medium transition-all rbs7-6fd7c99c"
               >
                <?= $p('notification_all') ?>
            </button>
            <button type="button" id="tab-unread" onclick="switchTab('unread')"
                class="px-4 py-1.5 rounded-md text-sm font-medium transition-all rbs7-6073ee8b"
               >
                <?= $p('notification_unread') ?>
                <?php if (($unreadCount ?? 0) > 0): ?>
                    <span class="ml-1 text-xs">(<?= (int) $unreadCount ?>)</span>
                <?php endif; ?>
            </button>
        </div>

        <!-- Notification List -->
        <?php if (!empty($alerts) && count($alerts) > 0): ?>
            <div class="rounded-xl overflow-hidden rbs7-b2d3daea">
                <?php
                // Define action icon helper
                $getActionIcon = function (string $action): string {
                    return match ($action) {
                        'reply' => 'fas fa-reply',
                        'reaction' => 'fas fa-heart',
                        'mention' => 'fas fa-at',
                        'quote' => 'fas fa-quote-right',
                        'conversation_reply' => 'fas fa-envelope',
                        'warning', 'warning_issued' => 'fas fa-exclamation-triangle',
                        'follow' => 'fas fa-user-plus',
                        default => 'fas fa-bell',
                    };
                };
                $getActionColor = function (string $action): string {
                    return match ($action) {
                        'reply' => '#3b82f6',
                        'reaction' => '#ec4899',
                        'mention' => '#6366f1',
                        'quote' => '#14b8a6',
                        'conversation_reply' => '#22c55e',
                        'warning', 'warning_issued' => '#f59e0b',
                        'follow' => '#06b6d4',
                        default => '#9ca3af',
                    };
                };

                // Build sorted messages from raw DB rows
                foreach ($alerts as $alert):
                    // Raw array from user_alerts: id, user_id, sender_user_id, sender_username, content_type, content_id, action, extra_data, created_at, read_date
                    $isRead = ((int) ($alert['read_date'] ?? 0)) > 0;
                    $sender = $alert['sender_username'] ?? 'System';
                    $senderInitial = strtoupper(mb_substr($sender, 0, 1));
                    $action = $alert['action'] ?? '';
                    $contentType = $alert['content_type'] ?? '';
                    $contentId = (int) ($alert['content_id'] ?? 0);
                    $alertId = (int) ($alert['id'] ?? 0);

                    // Parse extra_data
                    $extra = is_string($alert['extra_data'] ?? null)
                        ? json_decode($alert['extra_data'], true) ?? []
                        : ($alert['extra_data'] ?? []);

                    // Build message
                    $message = match ($action) {
                        'reply' => $sender . ' replied to your thread' . (!empty($extra['thread_title']) ? ': ' . $extra['thread_title'] : ''),
                        'reaction' => $sender . ' reacted to your post' . (!empty($extra['reaction_type']) ? ' (' . $extra['reaction_type'] . ')' : ''),
                        'mention' => $sender . ' mentioned you',
                        'quote' => $sender . ' quoted your post',
                        'conversation_reply' => $sender . ' replied in conversation' . (!empty($extra['conversation_title']) ? ': ' . $extra['conversation_title'] : ''),
                        'warning', 'warning_issued' => 'You received a warning' . (!empty($extra['reason']) ? ': ' . $extra['reason'] : ''),
                        'follow' => $sender . ' started following you',
                        default => $sender . ' — ' . $action,
                    };

                    // Build URL
                    $threadSlug = $extra['thread_slug'] ?? '';
                    $threadId = (int) ($extra['thread_id'] ?? 0);
                    $url = match ($contentType) {
                        'post' => '/threads/' . ($threadSlug ? $threadSlug . '.' : '') . $threadId . '#post-' . $contentId,
                        'thread' => '/threads/' . $contentId,
                        'conversation' => '/conversations/' . $contentId,
                        default => '/notifications',
                    };

                    // Time ago
                    $ts = (int) ($alert['created_at'] ?? 0);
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

                    // Avatar color
                    $senderId = (int) ($alert['sender_user_id'] ?? 0);
                    $palette = ['#ef4444', '#f97316', '#eab308', '#22c55e', '#14b8a6', '#06b6d4', '#3b82f6', '#6366f1', '#8b5cf6', '#a855f7', '#ec4899', '#f43f5e'];
                    $avatarBg = $palette[$senderId % count($palette)];

                    $iconClass = $getActionIcon($action);
                    $iconColor = $getActionColor($action);
                    ?>
                    <a href="<?= htmlspecialchars($url) ?>" class="notification-item block p-4 no-underline transition-colors"
                        data-read="<?= $isRead ? '1' : '0' ?>"
                        style="border-bottom: 1px solid var(--border); <?= !$isRead ? 'background: color-mix(in srgb, var(--primary) 5%, transparent);' : '' ?>"
                        onmouseover="this.style.background='color-mix(in srgb, var(--muted) 50%, transparent)'"
                        onmouseout="this.style.background='<?= !$isRead ? 'color-mix(in srgb, var(--primary) 5%, transparent)' : 'transparent' ?>'">
                        <div class="flex gap-4">
                            <!-- Avatar + Action Icon -->
                            <div class="relative shrink-0">
                                <div class="w-12 h-12 rounded-full flex items-center justify-center text-white font-bold text-lg"
                                    style="background: <?= $avatarBg ?>;">
                                    <?= $senderInitial ?>
                                </div>
                                <div class="w-5 h-5 rounded-full flex items-center justify-center absolute -bottom-0.5 -right-0.5 rbs7-ee152367"
                                   >
                                    <i class="<?= $iconClass ?>" style="font-size: 0.55rem; color: <?= $iconColor ?>;"></i>
                                </div>
                            </div>

                            <!-- Content -->
                            <div class="flex-1 min-w-0">
                                <p class="text-sm mb-1 leading-relaxed rbs7-7bb0102d">
                                    <?= htmlspecialchars($message) ?>
                                </p>
                                <span class="text-xs rbs7-8c2f1735">
                                    <?= $timeAgo ?>
                                </span>
                            </div>

                            <!-- Unread Indicator -->
                            <?php if (!$isRead): ?>
                                <div class="shrink-0 self-center">
                                    <span class="w-2.5 h-2.5 rounded-full inline-block rbs7-a40d2afc"></span>
                                </div>
                            <?php endif; ?>
                        </div>
                    </a>
                <?php endforeach; ?>
            </div>

        <?php else: ?>
            <!-- Empty State -->
            <div class="text-center py-16 rounded-xl rbs7-b2d3daea">
                <i class="fas fa-bell text-4xl mb-4 rbs7-7e7559eb"></i>
                <h3 class="font-semibold mb-2 rbs7-7bb0102d">
                    <?= $p('notification_no_notifications') ?>
                </h3>
                <p class="text-sm rbs7-8c2f1735">
                    <?= $p('notification_no_notifications_desc') ?>
                </p>
            </div>
        <?php endif; ?>
    </div>

    <!-- Right Sidebar -->
    <aside class="w-64 shrink-0 space-y-6 hidden lg:block">
        <div class="rounded-xl p-5 rbs7-b2d3daea">
            <h3 class="font-semibold text-sm mb-3 rbs7-7bb0102d">
                <i class="fas fa-cog mr-1.5 rbs7-287993c1"></i>
                <?= $p('notification_preferences_title') ?>
            </h3>
            <a href="/account/notification-preferences" class="text-sm no-underline font-medium rbs7-035cc887"
               >
                <?= $p('notification_manage_preferences') ?>
            </a>
        </div>
        <div class="rounded-xl p-5 rbs7-b2d3daea">
            <h3 class="font-semibold text-sm mb-3 rbs7-7bb0102d">
                <?= $p('notification_activity') ?>
            </h3>
            <div class="space-y-2">
                <div class="flex justify-between text-sm">
                    <span class="rbs7-8c2f1735"><?= $p('notification_total') ?></span>
                    <span class="font-semibold rbs7-7bb0102d"><?= count($alerts ?? []) ?></span>
                </div>
                <div class="flex justify-between text-sm">
                    <span class="rbs7-8c2f1735"><?= $p('notification_unread_label') ?></span>
                    <span class="font-semibold rbs7-035cc887"><?= (int) ($unreadCount ?? 0) ?></span>
                </div>
            </div>
        </div>
    </aside>
</div>

<script>
    function switchTab(tab) {
        var items = document.querySelectorAll('.notification-item');
        var tabAll = document.getElementById('tab-all');
        var tabUnread = document.getElementById('tab-unread');

        if (tab === 'unread') {
            tabUnread.style.background = 'var(--surface)';
            tabUnread.style.color = 'var(--foreground)';
            tabUnread.style.boxShadow = '0 1px 2px rgba(0,0,0,.05)';
            tabAll.style.background = 'transparent';
            tabAll.style.color = 'var(--muted-foreground)';
            tabAll.style.boxShadow = 'none';
            items.forEach(function (el) {
                el.style.display = el.getAttribute('data-read') === '1' ? 'none' : '';
            });
        } else {
            tabAll.style.background = 'var(--surface)';
            tabAll.style.color = 'var(--foreground)';
            tabAll.style.boxShadow = '0 1px 2px rgba(0,0,0,.05)';
            tabUnread.style.background = 'transparent';
            tabUnread.style.color = 'var(--muted-foreground)';
            tabUnread.style.boxShadow = 'none';
            items.forEach(function (el) {
                el.style.display = '';
            });
        }
    }
</script>