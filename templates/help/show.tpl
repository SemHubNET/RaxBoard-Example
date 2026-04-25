<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $page['title'] ?? 'Help'; </rax:php>

<div class="max-w-4xl mx-auto">
    <div class="mb-4">
        <a href="/help" class="text-sm no-underline rbs7-035cc887">
            <i class="fas fa-arrow-left mr-1"></i>
            <?= $p('help_back') ?>
        </a>
    </div>

    <h1 class="text-2xl font-semibold mb-6 rbs7-7bb0102d">
        <?= htmlspecialchars($page['title'] ?? '') ?>
    </h1>

    <div class="rounded-xl p-8 rbs7-b2d3daea">
        <div class="prose rbs7-3cf18a43">
            <?php if (!empty($page['advanced_mode'])): ?>
                <?= $page['content'] ?? '' ?>
            <?php else: ?>
                <?= nl2br(htmlspecialchars($page['content'] ?? '')) ?>
            <?php endif; ?>
        </div>
    </div>
</div>