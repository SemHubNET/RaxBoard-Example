<rax:extends template="layouts/main" />

<rax:php> $pageTitle = $p('bookmark_title') ?? 'Bookmarks'; </rax:php>

<div class="flex gap-6">
    <!-- Main Content -->
    <div class="flex-1 max-w-4xl mx-auto min-w-0">
        <!-- Header -->
        <div class="mb-6">
            <h1 class="text-2xl font-semibold mb-2 rbs7-7bb0102d">
                <?= $p('bookmark_title') ?? 'Bookmarks' ?>
            </h1>
            <p class="rbs7-8c2f1735">
                <?= $p('bookmark_subtitle') ?? 'Threads and posts you\'ve saved for later' ?>
            </p>
        </div>

        <!-- Type Filter -->
        <div class="flex items-center gap-2 mb-6">
            <a href="/bookmarks" class="px-3 py-1.5 rounded-lg text-sm no-underline transition-colors"
                style="<?= empty($currentType) ? 'background: var(--primary); color: #fff;' : 'color: var(--muted-foreground);' ?>">
                <?= $p('bookmark_all') ?? 'All' ?>
            </a>
            <a href="/bookmarks?type=thread" class="px-3 py-1.5 rounded-lg text-sm no-underline transition-colors"
                style="<?= ($currentType ?? '') === 'thread' ? 'background: var(--primary); color: #fff;' : 'color: var(--muted-foreground);' ?>">
                <i class="fas fa-comments mr-1 rbs7-2115502d"></i>
                <?= $p('bookmark_threads') ?? 'Threads' ?>
            </a>
            <a href="/bookmarks?type=post" class="px-3 py-1.5 rounded-lg text-sm no-underline transition-colors"
                style="<?= ($currentType ?? '') === 'post' ? 'background: var(--primary); color: #fff;' : 'color: var(--muted-foreground);' ?>">
                <i class="fas fa-reply mr-1 rbs7-2115502d"></i>
                <?= $p('bookmark_posts') ?? 'Posts' ?>
            </a>
        </div>

        <!-- Bookmarks List -->
        <?php if (!empty($bookmarks) && count($bookmarks) > 0): ?>
            <div class="space-y-3">
                <?php foreach ($bookmarks as $bm):
                    $bmTitle = is_object($bm) ? ($bm->content_title ?? '') : ($bm['content_title'] ?? '');
                    $bmType = is_object($bm) ? ($bm->content_type ?? 'thread') : ($bm['content_type'] ?? 'thread');
                    $bmId = is_object($bm) ? ($bm->content_id ?? 0) : ($bm['content_id'] ?? 0);
                    $bmNote = is_object($bm) ? ($bm->message ?? '') : ($bm['message'] ?? '');
                    $bmDate = is_object($bm) ? ($bm->created_at ?? '') : ($bm['created_at'] ?? '');
                    ?>
                    <div class="rounded-xl p-5 transition-colors rbs7-b2d3daea"
                       
                        onmouseover="this.style.borderColor='color-mix(in srgb, var(--primary) 50%, transparent)'"
                        onmouseout="this.style.borderColor='var(--border)'">
                        <div class="flex gap-4">
                            <!-- Icon -->
                            <div class="shrink-0 pt-1">
                                <i class="fas fa-bookmark rbs7-035cc887"></i>
                            </div>

                            <div class="flex-1 min-w-0">
                                <a href="<?= $bmType === 'post' ? '#post-' . (int) $bmId : '/threads/thread.' . (int) $bmId ?>"
                                    class="font-semibold text-sm no-underline block mb-2 transition-colors rbs7-7bb0102d"
                                    onmouseover="this.style.color='var(--primary)'"
                                    onmouseout="this.style.color='var(--foreground)'">
                                    <?= htmlspecialchars($bmTitle ?: 'Bookmark #' . $bmId) ?>
                                </a>
                                <div class="flex items-center gap-3 text-xs mb-2 rbs7-8c2f1735">
                                    <span class="px-2 py-0.5 rounded-md text-xs rbs7-3deb62f7">
                                        <?= ucfirst(htmlspecialchars($bmType)) ?>
                                    </span>
                                    <?php if ($bmDate): ?>
                                        <span>
                                            <?= $p('bookmark_saved') ?? 'Saved' ?>
                                            <?= htmlspecialchars($bmDate) ?>
                                        </span>
                                    <?php endif; ?>
                                </div>
                                <?php if ($bmNote): ?>
                                    <p class="text-sm rbs7-8c2f1735">
                                        <?= htmlspecialchars($bmNote) ?>
                                    </p>
                                <?php endif; ?>
                            </div>

                            <!-- Remove -->
                            <div class="shrink-0">
                                <button type="button"
                                    class="w-9 h-9 rounded-lg flex items-center justify-center transition-colors rbs7-8c2f1735"
                                   
                                    onmouseover="this.style.color='var(--danger)';this.style.background='color-mix(in srgb, var(--danger) 10%, transparent)'"
                                    onmouseout="this.style.color='var(--muted-foreground)';this.style.background='transparent'"
                                    onclick="fetch('/bookmarks/toggle',{method:'POST',headers:{'Content-Type':'application/x-www-form-urlencoded','X-Requested-With':'XMLHttpRequest'},body:'content_type=<?= urlencode($bmType) ?>&content_id=<?= (int) $bmId ?>&_csrf_token=<?= urlencode($csrf_token ?? '') ?>'}).then(()=>this.closest('.rounded-xl').remove())">
                                    <i class="fas fa-trash-alt rbs7-8b8072bf"></i>
                                </button>
                            </div>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>

            <!-- Pagination -->
            <?= $__callMacro('macros/layout/pagination::pagination', [
                'page' => $page ?? 1,
                'totalPages' => $totalPages ?? 1,
                'baseUrl' => '?page=',
                'extraParams' => $currentType ? '&type=' . urlencode($currentType) : '',
            ], '') ?>

        <?php else: ?>
            <!-- Empty State -->
            <div class="text-center py-16 rounded-xl rbs7-b2d3daea">
                <i class="fas fa-bookmark text-4xl mb-4 rbs7-7e7559eb"></i>
                <h3 class="font-semibold mb-2 rbs7-7bb0102d">
                    <?= $p('bookmark_empty') ?? 'No bookmarks yet' ?>
                </h3>
                <p class="text-sm mb-4 rbs7-8c2f1735">
                    <?= $p('bookmark_empty_desc') ?? 'Save threads and posts you want to read later' ?>
                </p>
                <a href="/" class="btn btn-primary">
                    <?= $p('bookmark_browse') ?? 'Browse Forums' ?>
                </a>
            </div>
        <?php endif; ?>
    </div>

    <!-- Right Sidebar -->
    <aside class="w-64 shrink-0 space-y-6 hidden lg:block">
        <div class="rounded-xl p-5 rbs7-b2d3daea">
            <h3 class="font-semibold text-sm mb-3 rbs7-7bb0102d">
                <?= $p('bookmark_about') ?? 'About Bookmarks' ?>
            </h3>
            <p class="text-sm rbs7-8c2f1735">
                <?= $p('bookmark_about_desc') ?? 'Bookmark threads and posts to easily find them later. Your bookmarks are private and only visible to you.' ?>
            </p>
        </div>
    </aside>
</div>