<rax:extends template="layouts/main" />

<rax:php> $pageTitle = $p('conversation_new_title') ?? 'New Conversation'; </rax:php>

<div class="max-w-5xl mx-auto">
    <!-- Header -->
    <div class="mb-8">
        <a href="/conversations" class="inline-flex items-center gap-2 text-sm mb-4 no-underline transition-colors rbs7-8c2f1735"
            onmouseover="this.style.color='var(--foreground)'"
            onmouseout="this.style.color='var(--muted-foreground)'">
            <i class="fas fa-arrow-left rbs7-4dc05622"></i>
            <?= $p('conversation_back_to_inbox') ?? 'Back to Conversations' ?>
        </a>
        <div class="flex items-center justify-between">
            <div>
                <h1 class="text-2xl font-semibold mb-1 rbs7-7bb0102d">
                    <?= $p('conversation_new_title') ?? 'New Conversation' ?>
                </h1>
                <p class="rbs7-8c2f1735">
                    <?= $p('conversation_new_desc') ?? 'Start a private conversation with one or more members' ?>
                </p>
            </div>
        </div>
    </div>

    <!-- Validation Errors (from controller redirect flash or direct) -->
    <?php
    $flashError = $flashError ?? '';
    $flashOld = $flashOld ?? [];
    // Merge old input: direct $old from controller OR flash old_input from redirect
    if (empty($old) && $flashOld) {
        $old = $flashOld;
    }
    $displayErrors = $errors ?? [];
    if ($flashError && empty($displayErrors)) {
        $displayErrors = [$flashError];
    }
    ?>
    <?php if (!empty($displayErrors)): ?>
        <div class="rounded-xl p-4 mb-6 rbs7-f8f55e0d"
           >
            <div class="flex items-start gap-3">
                <i class="fas fa-exclamation-circle mt-0.5 rbs7-a7ceb264"></i>
                <div>
                    <?php foreach ((array) $displayErrors as $err): ?>
                        <p class="text-sm rbs7-a7ceb264">
                            <?= htmlspecialchars($err) ?>
                        </p>
                    <?php endforeach; ?>
                </div>
            </div>
        </div>
    <?php endif; ?>

    <form action="/conversations/store" method="post" class="space-y-6">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

        <div class="flex gap-6">
            <!-- Main Form -->
            <div class="flex-1 space-y-6 min-w-0">

                <!-- Recipients -->
                <div class="rounded-xl p-5 rbs7-b2d3daea">
                    <div class="flex items-center gap-2 mb-4">
                        <i class="fas fa-users rbs7-035cc887"></i>
                        <h3 class="font-semibold text-sm rbs7-7bb0102d">
                            <?= $p('conversation_recipients') ?? 'Recipients' ?>
                        </h3>
                    </div>
                    <input type="text" name="recipients" value="<?= htmlspecialchars(
                        !empty($presetTo) ? (is_array($presetTo) ? implode(', ', $presetTo) : $presetTo)
                        : ($old['recipients'] ?? '')
                    ) ?>"
                        placeholder="<?= $p('conversation_recipients_placeholder') ?? 'Enter usernames, separated by commas...' ?>"
                        class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                       
                        onfocus="this.style.borderColor='var(--primary)';this.style.boxShadow='0 0 0 2px rgba(59,130,246,0.15)'"
                        onblur="this.style.borderColor='var(--border)';this.style.boxShadow='none'" required>
                </div>

                <!-- Title -->
                <div class="rounded-xl p-5 rbs7-b2d3daea">
                    <label class="block mb-3 font-semibold text-sm rbs7-7bb0102d">
                        <?= $p('conversation_title_label') ?? 'Title' ?>
                    </label>
                    <input type="text" name="title" value="<?= htmlspecialchars($old['title'] ?? '') ?>"
                        placeholder="<?= $p('conversation_title_placeholder') ?? 'Enter a subject for this conversation...' ?>"
                        class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                       
                        onfocus="this.style.borderColor='var(--primary)';this.style.boxShadow='0 0 0 2px rgba(59,130,246,0.15)'"
                        onblur="this.style.borderColor='var(--border)';this.style.boxShadow='none'" required>
                </div>

                <!-- Message -->
                <div class="rounded-xl p-5 rbs7-b2d3daea">
                    <label class="block mb-3 font-semibold text-sm rbs7-7bb0102d">
                        <?= $p('conversation_your_message') ?? 'Your Message' ?>
                    </label>
                    <textarea name="message" rows="8"
                        placeholder="<?= $p('conversation_message_placeholder') ?? 'Type your message here...' ?>"
                        class="w-full rounded-lg text-sm outline-none resize-none p-3 rbs7-c8793664"
                       
                        onfocus="this.style.borderColor='var(--primary)'"
                        onblur="this.style.borderColor='var(--border)'"
                        required><?= htmlspecialchars($old['message'] ?? '') ?></textarea>
                </div>

                <!-- Submit -->
                <div class="flex justify-end">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-paper-plane mr-1.5"></i>
                        <?= $p('conversation_start') ?? 'Start Conversation' ?>
                    </button>
                </div>
            </div>

            <!-- Right Sidebar -->
            <aside class="w-72 shrink-0 space-y-6 hidden lg:block">
                <!-- Privacy -->
                <div class="rounded-xl p-4 rbs7-c7c5e746"
                   >
                    <div class="flex gap-2">
                        <span class="text-xl shrink-0">🔒</span>
                        <div>
                            <h4 class="font-semibold text-sm mb-1 rbs7-7bb0102d">
                                <?= $p('conversation_private_secure') ?? 'Private & Secure' ?>
                            </h4>
                            <p class="text-xs rbs7-8c2f1735">
                                <?= $p('conversation_private_notice') ?? 'Conversations are private and only visible to participants' ?>
                            </p>
                        </div>
                    </div>
                </div>

                <!-- Tips -->
                <div class="rounded-xl p-5 rbs7-b2d3daea">
                    <h3 class="font-semibold text-sm mb-4 rbs7-7bb0102d">
                        💡
                        <?= $p('conversation_tips_title') ?? 'Tips' ?>
                    </h3>
                    <ul class="text-sm space-y-3 rbs7-8c2f1735">
                        <li class="flex gap-2">
                            <span class="shrink-0 rbs7-035cc887">•</span>
                            <span>
                                <?= $p('conversation_create_tip_1') ?? 'Separate multiple usernames with commas' ?>
                            </span>
                        </li>
                        <li class="flex gap-2">
                            <span class="shrink-0 rbs7-035cc887">•</span>
                            <span>
                                <?= $p('conversation_create_tip_2') ?? 'All participants will be notified' ?>
                            </span>
                        </li>
                        <li class="flex gap-2">
                            <span class="shrink-0 rbs7-035cc887">•</span>
                            <span>
                                <?= $p('conversation_create_tip_3') ?? 'Start with a friendly message to break the ice' ?>
                            </span>
                        </li>
                    </ul>
                </div>
            </aside>
        </div>
    </form>
</div>