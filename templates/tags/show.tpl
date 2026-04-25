<rax:extends template="layouts/main" />
<rax:php> $pageTitle = ($tag['tag'] ?? $tag['name'] ?? 'Tag') . ' — Tags'; </rax:php>

<?php $tagName = $tag['tag'] ?? $tag['name'] ?? ''; ?>

<div class="flex gap-6">
    <div class="flex-1 min-w-0">
        <h1 class="text-2xl font-semibold mb-6 rbs7-7bb0102d">
            <i class="fas fa-tag mr-2 rbs7-035cc887"></i>
            <span class="px-3 py-1 rounded-full text-sm rbs7-30578d46"
               >
                <?= htmlspecialchars($tagName) ?>
            </span>
            <span class="text-sm font-normal ml-2 rbs7-8c2f1735">(
                <?= (int) ($total ?? 0) ?> threads)
            </span>
        </h1>

        <?php if (!empty($threads)): ?>
            <div class="space-y-3">
                <?php foreach ($threads as $t): ?>
                    <a href="/threads/<?= (int) ($t['id'] ?? 0) ?>" class="block rounded-xl p-5 no-underline transition-colors rbs7-b2d3daea"
                       
                        onmouseover="this.style.background='var(--muted)'" onmouseout="this.style.background='var(--surface)'">
                        <h3 class="font-semibold text-sm mb-1 rbs7-7bb0102d">
                            <?= htmlspecialchars($t['title'] ?? '') ?>
                        </h3>
                        <div class="flex items-center gap-4 text-xs rbs7-8c2f1735">
                            <span><i class="fas fa-user mr-1"></i>
                                <?= htmlspecialchars($t['username'] ?? '') ?>
                            </span>
                            <span><i class="fas fa-comment mr-1"></i>
                                <?= (int) ($t['reply_count'] ?? 0) ?>
                            </span>
                            <span><i class="fas fa-eye mr-1"></i>
                                <?= (int) ($t['view_count'] ?? 0) ?>
                            </span>
                            <span>
                                <?= $t['created_at'] ?? '' ?>
                            </span>
                        </div>
                    </a>
                <?php endforeach; ?>
            </div>

            <?php if (($totalPages ?? 1) > 1): ?>
                <div class="flex justify-center gap-2 mt-6">
                    <?php for ($pg = 1; $pg <= $totalPages; $pg++): ?>
                        <a href="?page=<?= $pg ?>" class="w-9 h-9 rounded-lg flex items-center justify-center text-sm no-underline"
                            style="<?= $pg === ($page ?? 1) ? 'background: var(--primary); color: #fff;' : 'background: var(--surface); border: 1px solid var(--border); color: var(--foreground);' ?>">
                            <?= $pg ?>
                        </a>
                    <?php endfor; ?>
                </div>
            <?php endif; ?>
        <?php else: ?>
            <div class="text-center py-16 rounded-xl rbs7-b2d3daea">
                <i class="fas fa-tag text-4xl mb-4 rbs7-7e7559eb"></i>
                <h3 class="font-semibold mb-2 rbs7-7bb0102d">
                    <?= $p('tag_no_threads') ?>
                </h3>
            </div>
        <?php endif; ?>
    </div>

    <!-- Tag Cloud Sidebar -->
    <aside class="w-64 shrink-0 hidden lg:block">
        <?php if (!empty($tagCloud)): ?>
            <div class="rounded-xl p-5 rbs7-b2d3daea">
                <h3 class="font-semibold text-sm mb-3 rbs7-7bb0102d">
                    <i class="fas fa-tags mr-1.5 rbs7-035cc887"></i>
                    <?= $p('tag_popular') ?>
                </h3>
                <div class="flex flex-wrap gap-2">
                    <?php foreach ($tagCloud as $tc): ?>
                        <a href="/tags/<?= htmlspecialchars($tc['tag'] ?? $tc['name'] ?? '') ?>"
                            class="text-xs no-underline px-2.5 py-1 rounded-full transition-colors rbs7-43b767f0"
                           
                            onmouseover="this.style.background='color-mix(in srgb, var(--primary) 15%, transparent)';this.style.color='var(--primary)'"
                            onmouseout="this.style.background='var(--muted)';this.style.color='var(--foreground)'">
                            #
                            <?= htmlspecialchars($tc['tag'] ?? $tc['name'] ?? '') ?>
                        </a>
                    <?php endforeach; ?>
                </div>
            </div>
        <?php endif; ?>
    </aside>
</div>