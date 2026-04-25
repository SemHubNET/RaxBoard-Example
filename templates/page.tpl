<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $title ?? 'Page'; </rax:php>

<div class="max-w-4xl mx-auto">
    <h1 class="text-2xl font-semibold mb-6 rbs7-7bb0102d">
        <?= htmlspecialchars($title ?? '') ?>
    </h1>

    <div class="rounded-xl p-8 rbs7-b2d3daea">
        <?php if (!empty($hasContent) && !empty($pageContent)): ?>
            <div class="prose rbs7-3cf18a43">
                <?php if (!empty($advancedMode)): ?>
                    <?= $pageContent ?>
                <?php else: ?>
                    <?= nl2br(htmlspecialchars($pageContent)) ?>
                <?php endif; ?>
            </div>
        <?php else: ?>
            <div class="text-center py-8">
                <i class="fas fa-file-alt text-4xl mb-4 rbs7-7e7559eb"></i>
                <p class="rbs7-8c2f1735">
                    <?= $p('page_no_content') ?>
                </p>
            </div>
        <?php endif; ?>
    </div>
</div>