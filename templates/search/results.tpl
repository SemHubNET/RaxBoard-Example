<rax:extends template="layouts/main" />

<rax:php> $pageTitle = $p('search_title') ?? 'Search Results'; </rax:php>

<rax:hook name="search_results_above" />
<div class="max-w-7xl mx-auto">
    <div class="flex gap-6">
        <!-- Main Content -->
        <div class="flex-1 min-w-0">
            <!-- Header -->
            <div class="mb-6">
                <h1 class="text-2xl font-semibold mb-2 rbs7-7bb0102d">
                    <?= $p('search_results') ?? 'Search Results' ?>
                </h1>
                <p class="rbs7-8c2f1735">
                    <?php if (!empty($query)): ?>
                        <?= $p('search_showing_for') ?? 'Showing results for' ?> "<strong>
                            <?= htmlspecialchars($query) ?>
                        </strong>"
                        <span class="ml-2">(
                            <?= (int) $total ?>
                            <?= $p('search_found') ?? 'found' ?>)
                        </span>
                    <?php else: ?>
                        <?= $p('search_find') ?? 'Find threads, posts, members, and more' ?>
                    <?php endif; ?>
                </p>
            </div>

            <!-- Search Bar -->
            <div class="mb-6">
                <form action="/search" method="get">
                    <div class="relative">
                        <i class="fas fa-search absolute left-4 top-1/2 -translate-y-1/2 rbs7-6343bea8"
                           ></i>
                        <input type="text" name="q" value="<?= htmlspecialchars($query ?? '') ?>"
                            placeholder="<?= $p('search_placeholder') ?? 'Search for anything...' ?>"
                            class="w-full pl-12 pr-4 rounded-xl text-sm outline-none rbs7-b1261669"
                           
                            onfocus="this.style.borderColor='var(--primary)';this.style.boxShadow='0 0 0 2px rgba(59,130,246,0.15)'"
                            onblur="this.style.borderColor='var(--border)';this.style.boxShadow='none'">
                    </div>
                    <!-- Type Filter -->
                    <div class="flex items-center gap-2 mt-3">
                        <a href="/search?q=<?= urlencode($query ?? '') ?>"
                            class="px-3 py-1.5 rounded-lg text-sm no-underline transition-colors"
                            style="<?= empty($type) ? 'background: var(--primary); color: #fff;' : 'color: var(--muted-foreground);' ?>">
                            <?= $p('search_all') ?? 'All' ?>
                        </a>
                        <a href="/search?q=<?= urlencode($query ?? '') ?>&type=thread"
                            class="px-3 py-1.5 rounded-lg text-sm no-underline transition-colors"
                            style="<?= ($type ?? '') === 'thread' ? 'background: var(--primary); color: #fff;' : 'color: var(--muted-foreground);' ?>">
                            <i class="fas fa-comments mr-1 rbs7-2115502d"></i>
                            <?= $p('search_threads') ?? 'Threads' ?>
                        </a>
                        <a href="/search?q=<?= urlencode($query ?? '') ?>&type=post"
                            class="px-3 py-1.5 rounded-lg text-sm no-underline transition-colors"
                            style="<?= ($type ?? '') === 'post' ? 'background: var(--primary); color: #fff;' : 'color: var(--muted-foreground);' ?>">
                            <i class="fas fa-reply mr-1 rbs7-2115502d"></i>
                            <?= $p('search_posts') ?? 'Posts' ?>
                        </a>
                    </div>
                </form>
            </div>

            <!-- Results -->
            <?php if (!empty($query) && !empty($results)): ?>
                <div class="space-y-3">
                    <?php foreach ($results as $result): ?>
                        <a href="<?= htmlspecialchars($result['url'] ?? '#') ?>"
                            class="block rounded-xl p-5 transition-all no-underline group rbs7-b2d3daea"
                           
                            onmouseover="this.style.borderColor='color-mix(in srgb, var(--primary) 50%, transparent)';this.style.boxShadow='0 4px 12px rgba(0,0,0,.08)'"
                            onmouseout="this.style.borderColor='var(--border)';this.style.boxShadow='none'">
                            <div class="flex items-start gap-3">
                                <!-- Type Icon -->
                                <div class="w-10 h-10 rounded-lg flex items-center justify-center shrink-0 rbs7-1c08dc5f"
                                   >
                                    <i class="fas <?= ($result['type'] ?? '') === 'post' ? 'fa-reply' : 'fa-comments' ?> rbs7-7713a979"
                                       ></i>
                                </div>

                                <div class="flex-1 min-w-0">
                                    <!-- Title -->
                                    <h4 class="font-semibold text-sm mb-1 group-hover:text-primary transition-colors rbs7-7bb0102d"
                                       >
                                        <?= $result['title_highlighted'] ?? htmlspecialchars($result['title'] ?? '') ?>
                                    </h4>
                                    <!-- Snippet -->
                                    <p class="text-sm mb-3 line-clamp-2 rbs7-8c2f1735">
                                        <?= $result['snippet_highlighted'] ?? htmlspecialchars($result['snippet'] ?? '') ?>
                                    </p>
                                    <!-- Meta -->
                                    <div class="flex items-center gap-3 text-xs flex-wrap rbs7-8c2f1735"
                                       >
                                        <?php if (!empty($result['forum_title'])): ?>
                                            <span class="flex items-center gap-1">
                                                <i class="fas fa-tag rbs7-04117789"></i>
                                                <?= htmlspecialchars($result['forum_title']) ?>
                                            </span>
                                            <span>·</span>
                                        <?php endif; ?>
                                        <span>
                                            <?= htmlspecialchars($result['username'] ?? '') ?>
                                        </span>
                                        <?php if (!empty($result['reply_count'])): ?>
                                            <span>·</span>
                                            <span class="flex items-center gap-1">
                                                <i class="fas fa-comments rbs7-04117789"></i>
                                                <?= number_format($result['reply_count']) ?>
                                            </span>
                                        <?php endif; ?>
                                        <?php if (!empty($result['view_count'])): ?>
                                            <span>·</span>
                                            <span class="flex items-center gap-1">
                                                <i class="fas fa-eye rbs7-04117789"></i>
                                                <?= number_format($result['view_count']) ?>
                                            </span>
                                        <?php endif; ?>
                                        <?php if (!empty($result['created_at'])): ?>
                                            <span>·</span>
                                            <span class="flex items-center gap-1">
                                                <i class="fas fa-clock rbs7-04117789"></i>
                                                <?= htmlspecialchars($result['created_at']) ?>
                                            </span>
                                        <?php endif; ?>
                                    </div>
                                </div>
                            </div>
                        </a>
                    <?php endforeach; ?>
                </div>

                <!-- Pagination -->
                <?= $__callMacro('macros/layout/pagination::pagination', [
                    'page' => $page ?? 1,
                    'totalPages' => $totalPages ?? 1,
                    'baseUrl' => '?q=' . urlencode($query) . ($type ? '&type=' . urlencode($type) : '') . '&page=',
                ], '') ?>

            <?php elseif (!empty($query)): ?>
                <!-- No Results -->
                <?= $__callMacro('macros/layout/empty_state::empty_state', [
                    'icon' => 'fa-search',
                    'title' => $p('search_no_results') ?? 'No results found',
                    'description' => ($p('search_no_results_desc') ?? 'Try different keywords or check the spelling') . ': "' . htmlspecialchars($query) . '"',
                ], '') ?>
            <?php else: ?>
                <!-- Initial State -->
                <div class="text-center py-16 rounded-xl rbs7-b2d3daea"
                   >
                    <i class="fas fa-search text-4xl mb-4 rbs7-7e7559eb"></i>
                    <h3 class="font-semibold mb-2 rbs7-7bb0102d">
                        <?= $p('search_start') ?? 'Start searching' ?>
                    </h3>
                    <p class="text-sm rbs7-8c2f1735">
                        <?= $p('search_start_desc') ?? 'Type your query above to find threads, posts, and more' ?>
                    </p>
                </div>
            <?php endif; ?>
        </div>

        <!-- Right Sidebar -->
        <aside class="w-72 shrink-0 space-y-6 hidden lg:block">
            <!-- Popular Searches -->
            <?php if (!empty($popularSearches)): ?>
                <div class="rounded-xl p-5 rbs7-b2d3daea">
                    <h3 class="flex items-center gap-2 font-semibold text-sm mb-4 rbs7-7bb0102d">
                        <i class="fas fa-fire rbs7-287993c1"></i>
                        <?= $p('search_popular') ?? 'Popular Searches' ?>
                    </h3>
                    <div class="space-y-1">
                        <?php foreach ($popularSearches as $ps): ?>
                            <a href="/search?q=<?= urlencode($ps) ?>"
                                class="block px-3 py-2 rounded-lg text-sm no-underline transition-colors rbs7-7bb0102d"
                                onmouseover="this.style.background='var(--muted)'"
                                onmouseout="this.style.background='transparent'">
                                <?= htmlspecialchars($ps) ?>
                            </a>
                        <?php endforeach; ?>
                    </div>
                </div>
            <?php endif; ?>

            <!-- Tips -->
            <div class="rounded-xl p-5 rbs7-b2d3daea">
                <h3 class="font-semibold text-sm mb-4 rbs7-7bb0102d">
                    <?= $p('search_tips_title') ?? 'Search Tips' ?>
                </h3>
                <ul class="text-sm space-y-3 rbs7-8c2f1735">
                    <li class="flex gap-2">
                        <span class="shrink-0 rbs7-035cc887">•</span>
                        <span>
                            <?= $p('search_tip_1') ?? 'Use "quotes" for exact phrases' ?>
                        </span>
                    </li>
                    <li class="flex gap-2">
                        <span class="shrink-0 rbs7-035cc887">•</span>
                        <span>
                            <?= $p('search_tip_2') ?? 'Add + before must-have words' ?>
                        </span>
                    </li>
                    <li class="flex gap-2">
                        <span class="shrink-0 rbs7-035cc887">•</span>
                        <span>
                            <?= $p('search_tip_3') ?? 'Add - before excluded words' ?>
                        </span>
                    </li>
                </ul>
            </div>
        </aside>
    </div>
    <rax:hook name="search_results_below" />
</div>