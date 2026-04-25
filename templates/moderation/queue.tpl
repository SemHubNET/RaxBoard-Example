<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('moderation_queue_title') ?? 'Moderation Queue'; </rax:php>

<div class="max-w-4xl mx-auto">
    <h1 class="text-2xl font-semibold mb-6 rbs7-7bb0102d">
        <i class="fas fa-clipboard-check mr-2 rbs7-035cc887"></i>
        <?= $p('moderation_queue_title') ?>
    </h1>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
        <!-- Moderated Threads -->
        <div class="rounded-xl p-6 rbs7-b2d3daea">
            <div class="flex items-center gap-4">
                <div class="w-14 h-14 rounded-xl flex items-center justify-center rbs7-bd45ad5f"
                   >
                    <i class="fas fa-comments text-xl rbs7-65d174f2"></i>
                </div>
                <div>
                    <div class="text-3xl font-bold rbs7-7bb0102d">
                        <?= (int) ($moderatedThreads ?? 0) ?>
                    </div>
                    <div class="text-sm rbs7-8c2f1735">
                        <?= $p('moderation_pending_threads') ?>
                    </div>
                </div>
            </div>
        </div>

        <!-- Moderated Posts -->
        <div class="rounded-xl p-6 rbs7-b2d3daea">
            <div class="flex items-center gap-4">
                <div class="w-14 h-14 rounded-xl flex items-center justify-center rbs7-1c08dc5f"
                   >
                    <i class="fas fa-comment text-xl rbs7-035cc887"></i>
                </div>
                <div>
                    <div class="text-3xl font-bold rbs7-7bb0102d">
                        <?= (int) ($moderatedPosts ?? 0) ?>
                    </div>
                    <div class="text-sm rbs7-8c2f1735">
                        <?= $p('moderation_pending_posts') ?>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <?php if (($moderatedThreads ?? 0) === 0 && ($moderatedPosts ?? 0) === 0): ?>
        <div class="text-center py-16 rounded-xl rbs7-b2d3daea">
            <i class="fas fa-check-circle text-4xl mb-4 rbs7-76359bdf"></i>
            <h3 class="font-semibold mb-2 rbs7-7bb0102d">
                <?= $p('moderation_queue_empty') ?>
            </h3>
            <p class="text-sm rbs7-8c2f1735">
                <?= $p('moderation_queue_empty_desc') ?>
            </p>
        </div>
    <?php else: ?>
        <p class="text-sm rbs7-8c2f1735">
            <?= $p('moderation_queue_hint') ?>
        </p>
    <?php endif; ?>
</div>