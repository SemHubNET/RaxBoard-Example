<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $category->title ?? 'Category'; </rax:php>

<!-- Category page fallback — typically categories redirect to main forum index since nodes render inline -->
<div class="max-w-4xl mx-auto">
    <h1 class="text-2xl font-semibold mb-6 rbs7-7bb0102d">
        <?= htmlspecialchars($category->title ?? '') ?>
    </h1>
    <?php if (!empty($category->description)): ?>
        <p class="mb-6 rbs7-8c2f1735">
            <?= htmlspecialchars($category->description) ?>
        </p>
    <?php endif; ?>

    <?php if (!empty($forums)): ?>
        <div class="space-y-3">
            <?php foreach ($forums as $forum): ?>
                <a href="/forums/<?= htmlspecialchars($forum['slug'] ?? '') ?>.<?= (int) ($forum['id'] ?? 0) ?>"
                    class="block rounded-xl p-5 no-underline transition-colors rbs7-b2d3daea"
                   
                    onmouseover="this.style.background='var(--muted)'" onmouseout="this.style.background='var(--surface)'">
                    <h3 class="font-semibold text-sm rbs7-7bb0102d">
                        <?= htmlspecialchars($forum['title'] ?? '') ?>
                    </h3>
                    <?php if (!empty($forum['description'])): ?>
                        <p class="text-xs mt-1 rbs7-8c2f1735">
                            <?= htmlspecialchars($forum['description']) ?>
                        </p>
                    <?php endif; ?>
                </a>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
</div>