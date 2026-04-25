<rax:extends template="layouts/main" />

<rax:php> $pageTitle = $p('feed_title'); </rax:php>

<!-- Breadcrumb -->
<nav class="breadcrumb">
    <a href="/"><i class="fas fa-house"></i></a>
    <i class="fas fa-chevron-right text-[0.5rem]"></i>
    <span class="font-semibold">
        <?= $p('feed_title') ?>
    </span>
</nav>

<!-- Page Header -->
<div class="mb-5">
    <h1 class="text-xl font-bold flex items-center gap-2">
        <i class="fas fa-rss text-[var(--color-primary-500)]"></i>
        <?= $p('feed_title') ?>
    </h1>
</div>

<!-- Feed Items -->
<?php if (empty($entries)): ?>
    <div class="card p-8 text-center text-dim">
        <i class="fas fa-stream text-3xl mb-3 opacity-30"></i>
        <p>
            <?= $p('feed_no_items') ?>
        </p>
    </div>
<?php else: ?>
    <div class="space-y-3">
        <?php foreach ($entries as $entry): ?>
            <div class="card p-4">
                <div class="flex items-start gap-3">
                    <div
                        class="w-8 h-8 rounded-full bg-[var(--color-primary-500)]/10 flex items-center justify-center shrink-0">
                        <i class="fas fa-<?= match ($entry->action ?? '') {
                            'thread_create' => 'pen-to-square',
                            'post_reply' => 'reply',
                            'reaction' => 'heart',
                            'follow' => 'user-plus',
                            default => 'circle-dot'
                        } ?> text-xs text-[var(--color-primary-500)]"></i>
                    </div>
                    <div class="flex-1 min-w-0">
                        <p class="text-sm">
                            <span class="font-semibold">
                                <?= $e($entry->username ?? '') ?>
                            </span>
                            <span class="text-dim">
                                <?= $p('feed_' . ($entry->action ?? 'posted_thread')) ?>
                            </span>
                        </p>
                        <span class="text-xs text-dim">
                            <?= date('M j, Y H:i', $entry->eventDate ?? time()) ?>
                        </span>
                    </div>
                </div>
            </div>
        <?php endforeach; ?>
    </div>
<?php endif; ?>