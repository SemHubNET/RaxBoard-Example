<rax:extends template="layouts/main" />

<rax:php> $pageTitle = htmlspecialchars($conversation->title ?? 'Conversation'); </rax:php>

<div class="flex gap-0 rounded-xl overflow-hidden rbs7-4a95921d">

    <!-- Main Chat Area -->
    <div class="flex-1 flex flex-col min-w-0">
        <!-- Chat Header -->
        <div class="flex items-center justify-between gap-4 px-6 shrink-0 rbs7-6ed73e19"
           >
            <div class="flex items-center gap-4 min-w-0">
                <a href="/conversations" class="w-9 h-9 rounded-lg flex items-center justify-center transition-colors no-underline shrink-0 rbs7-8c2f1735"
                   
                    onmouseover="this.style.background='var(--muted)'"
                    onmouseout="this.style.background='transparent'">
                    <i class="fas fa-arrow-left"></i>
                </a>
                <?php
                // Find first other participant from recipients (array of assoc arrays)
                $otherName = '';
                $otherInitial = '?';
                if (!empty($recipients)) {
                    foreach ($recipients as $r) {
                        if ((int)($r['user_id'] ?? 0) !== (int)$currentUserId) {
                            $otherName = $r['username'] ?? '';
                            break;
                        }
                    }
                    if (!$otherName && !empty($recipients[0])) {
                        $otherName = $recipients[0]['username'] ?? '';
                    }
                }
                $otherInitial = $otherName ? strtoupper(mb_substr($otherName, 0, 1)) : '?';
                $colors = ['#6366f1','#8b5cf6','#ec4899','#f43f5e','#f97316','#eab308','#22c55e','#06b6d4'];
                $otherColor = $colors[abs(crc32($otherName ?: 'x')) % count($colors)];
                ?>
                <div class="w-10 h-10 rounded-full flex items-center justify-center text-white font-bold shrink-0"
                    style="background: <?= $otherColor ?>;"><?= $otherInitial ?></div>
                <div class="min-w-0">
                    <h2 class="font-semibold text-sm truncate rbs7-7bb0102d">
                        <?= htmlspecialchars($conversation->title) ?>
                    </h2>
                    <p class="text-xs rbs7-8c2f1735">
                        <?= count($recipients) ?> <?= $p('conversation_participants') ?>
                    </p>
                </div>
            </div>
            <button type="button" class="w-9 h-9 rounded-lg flex items-center justify-center transition-colors rbs7-8c2f1735"
               
                onmouseover="this.style.background='var(--muted)'"
                onmouseout="this.style.background='transparent'"
                onclick="document.getElementById('conv-details').classList.toggle('hidden')">
                <i class="fas fa-info-circle"></i>
            </button>
        </div>

        <!-- Messages Area -->
        <div class="flex-1 overflow-y-auto p-6 space-y-4 rbs7-0472dcd2" id="conv-messages"
           >

            <?php if (empty($messages) || count($messages) === 0): ?>
                <div class="text-center py-12">
                    <i class="fas fa-comments text-3xl mb-3 rbs7-7e7559eb"></i>
                    <p class="text-sm rbs7-8c2f1735">
                        <?= $p('conversation_no_messages') ?>
                    </p>
                </div>
            <?php else: ?>
                <!-- Load older messages -->
                <?php if (($page ?? 1) < ($totalPages ?? 1)): ?>
                    <div class="text-center mb-4">
                        <a href="?page=<?= ($page ?? 1) + 1 ?>" class="text-sm font-medium no-underline px-4 py-2 rounded-lg inline-block rbs7-ddbb5a21"
                           >
                            <i class="fas fa-chevron-up mr-1"></i>
                            <?= $p('conversation_older_messages') ?>
                        </a>
                    </div>
                <?php endif; ?>

                <?php
                $lastDate = '';
                foreach ($messages as $msg):
                    // ConversationMessage entity: id, conversationId, userId, message, createdAt, username, avatarUrl
                    $isMe = (int)$msg->userId === (int)$currentUserId;
                    $msgUser = $msg->username ?? 'Unknown';
                    $msgInitial = strtoupper(mb_substr($msgUser, 0, 1));
                    $msgColor = $colors[abs(crc32($msgUser)) % count($colors)];

                    // Date/time from createdAt
                    $ts = strtotime($msg->createdAt);
                    $dateStr = date('M j, Y', $ts);
                    $timeStr = date('g:i A', $ts);
                ?>
                    <?php if ($dateStr !== $lastDate): ?>
                        <div class="flex items-center gap-3 my-6">
                            <div class="flex-1 h-px rbs7-8438768a"></div>
                            <span class="text-xs font-medium rbs7-8c2f1735"><?= $dateStr ?></span>
                            <div class="flex-1 h-px rbs7-8438768a"></div>
                        </div>
                        <?php $lastDate = $dateStr; ?>
                    <?php endif; ?>

                    <!-- Message Bubble -->
                    <div class="flex gap-3 <?= $isMe ? 'flex-row-reverse' : '' ?>">
                        <!-- Avatar -->
                        <?php if ($msg->avatarUrl): ?>
                            <img src="<?= htmlspecialchars($msg->avatarUrl) ?>" alt=""
                                class="w-10 h-10 rounded-full object-cover shrink-0">
                        <?php else: ?>
                            <div class="w-10 h-10 rounded-full flex items-center justify-center text-white font-bold text-sm shrink-0"
                                style="background: <?= $msgColor ?>;"><?= $msgInitial ?></div>
                        <?php endif; ?>

                        <div class="flex flex-col <?= $isMe ? 'items-end' : 'items-start' ?> rbs7-a9ee5ab2">
                            <?php if (!$isMe): ?>
                                <span class="text-xs font-medium mb-1 px-1 rbs7-8c2f1735">
                                    <?= htmlspecialchars($msgUser) ?>
                                </span>
                            <?php endif; ?>
                            <div class="rounded-xl px-4 py-2.5"
                                style="<?= $isMe
                                    ? 'background: var(--primary); color: #fff;'
                                    : 'background: var(--surface); border: 1px solid var(--border); color: var(--foreground);'
                                ?>">
                                <div class="text-sm leading-relaxed break-words"><?= nl2br(htmlspecialchars($msg->message)) ?></div>
                            </div>
                            <span class="text-xs mt-1 px-1 rbs7-8c2f1735">
                                <?= $timeStr ?>
                            </span>
                        </div>
                    </div>
                <?php endforeach; ?>
            <?php endif; ?>
        </div>

        <!-- Reply Form -->
        <div class="shrink-0 p-4 rbs7-b14dcd23">
            <form action="/conversations/<?= (int)$conversation->id ?>/reply" method="post">
                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                <div class="flex gap-3 items-end">
                    <textarea name="message" rows="2" required
                        placeholder="<?= $p('conversation_type_message') ?>"
                        class="flex-1 rounded-lg text-sm outline-none resize-none p-3 rbs7-3d9910ca"
                       
                        onfocus="this.style.borderColor='var(--primary)'"
                        onblur="this.style.borderColor='var(--border)'"
                        onkeydown="if(event.key==='Enter'&&!event.shiftKey){event.preventDefault();this.closest('form').submit()}"
                    ></textarea>
                    <button type="submit" class="btn btn-primary shrink-0 rbs7-5747d4be">
                        <i class="fas fa-paper-plane"></i>
                    </button>
                </div>
                <p class="text-xs mt-2 rbs7-8c2f1735">
                    <?= $p('conversation_enter_to_send') ?>
                </p>
            </form>
        </div>
    </div>

    <!-- Right Detail Panel -->
    <div id="conv-details" class="w-72 shrink-0 overflow-y-auto hidden lg:block rbs7-49e930f5"
       >

        <div class="p-5 flex items-center justify-between rbs7-fedef8fa">
            <h3 class="font-semibold text-sm rbs7-7bb0102d">
                <?= $p('conversation_details') ?>
            </h3>
        </div>

        <!-- Participants (array of assoc arrays with user_id, username) -->
        <div class="p-5 rbs7-fedef8fa">
            <h4 class="text-xs font-semibold mb-4 rbs7-18fb5d5b">
                <?= $p('conversation_participants') ?>
            </h4>
            <div class="space-y-3">
                <?php foreach (($recipients ?? []) as $r):
                    $rName = $r['username'] ?? '';
                    $rInitial = strtoupper(mb_substr($rName, 0, 1));
                    $rColor = $colors[abs(crc32($rName)) % count($colors)];
                    $rId = (int)($r['user_id'] ?? 0);
                ?>
                    <div class="flex items-center gap-3">
                        <div class="w-10 h-10 rounded-full flex items-center justify-center text-white font-bold text-sm"
                            style="background: <?= $rColor ?>;"><?= $rInitial ?></div>
                        <div class="flex-1 min-w-0">
                            <div class="text-sm font-medium truncate rbs7-7bb0102d">
                                <?= htmlspecialchars($rName) ?>
                                <?php if ($rId === (int)$currentUserId): ?>
                                    <span class="text-xs rbs7-8c2f1735">(<?= $p('conversation_you') ?>)</span>
                                <?php endif; ?>
                            </div>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>
        </div>

        <!-- Actions -->
        <div class="p-5">
            <h4 class="text-xs font-semibold mb-3 rbs7-18fb5d5b">
                <?= $p('conversation_actions') ?>
            </h4>
            <form action="/conversations/<?= (int)$conversation->id ?>/leave" method="post"
                onsubmit="return confirm('<?= $p('conversation_leave_confirm') ?>')">
                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                <button type="submit" class="w-full text-left flex items-center gap-2 px-3 py-2 rounded-lg text-sm transition-colors rbs7-f4dcaa09"
                   
                    onmouseover="this.style.background='color-mix(in srgb, var(--danger) 10%, transparent)'"
                    onmouseout="this.style.background='transparent'">
                    <i class="fas fa-right-from-bracket rbs7-3ea0eb70"></i>
                    <?= $p('conversation_leave') ?>
                </button>
            </form>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    var el = document.getElementById('conv-messages');
    if (el) el.scrollTop = el.scrollHeight;
});
</script>