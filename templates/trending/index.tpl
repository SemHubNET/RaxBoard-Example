<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('trending_title') ?? 'Trending'; </rax:php>

<?php
$periods = ['day' => 'Today', 'week' => 'This Week', 'month' => 'This Month', 'year' => 'This Year'];
$currentPeriod = $period ?? 'week';
?>

<div class="flex gap-6">
    <div class="flex-1 min-w-0">
        <div class="flex items-center justify-between mb-6">
            <h1 class="text-2xl font-semibold rbs7-7bb0102d">
                <i class="fas fa-fire mr-2 rbs7-2a4cda41"></i>
                <?= $p('trending_title') ?>
            </h1>
            <!-- Period Selector -->
            <div class="flex items-center gap-1 p-1 rounded-lg rbs7-a2fb85dd">
                <?php foreach ($periods as $pk => $pl): ?>
                    <a href="?period=<?= $pk ?>"
                        class="px-3 py-1.5 rounded-md text-xs font-medium no-underline transition-all"
                        style="<?= $pk === $currentPeriod ? 'background: var(--surface); color: var(--foreground); box-shadow: 0 1px 2px rgba(0,0,0,.05);' : 'color: var(--muted-foreground);' ?>">
                        <?= $pl ?>
                    </a>
                <?php endforeach; ?>
            </div>
        </div>

        <?php if (!empty($threads)): ?>
            <div class="space-y-3">
                <?php foreach ($threads as $idx => $t):
                    $uid = (int) ($t['user_id'] ?? 0);
                    $avatar = $avatarMap[$uid] ?? '';
                    $uname = $t['username'] ?? '';
                    $initial = strtoupper(mb_substr($uname, 0, 1));
                    $palette = ['#ef4444', '#f97316', '#eab308', '#22c55e', '#14b8a6', '#06b6d4', '#3b82f6', '#6366f1', '#8b5cf6', '#a855f7'];
                    $color = $palette[$uid % count($palette)];
                    ?>
                    <a href="/threads/<?= (int) ($t['id'] ?? 0) ?>"
                        class="flex gap-4 p-5 rounded-xl no-underline transition-colors rbs7-b2d3daea"
                       
                        onmouseover="this.style.background='var(--muted)'" onmouseout="this.style.background='var(--surface)'">
                        <span class="w-8 h-8 rounded-full flex items-center justify-center text-sm font-bold shrink-0 rbs7-91efe516"
                           >
                            <?= $idx + 1 ?>
                        </span>
                        <div class="flex-1 min-w-0">
                            <h3 class="font-semibold text-sm mb-1 truncate rbs7-7bb0102d">
                                <?= htmlspecialchars($t['title'] ?? '') ?>
                            </h3>
                            <div class="flex items-center gap-4 text-xs rbs7-8c2f1735">
                                <span class="flex items-center gap-1">
                                    <?php if ($avatar): ?>
                                        <img src="<?= htmlspecialchars($avatar) ?>" class="w-4 h-4 rounded-full">
                                    <?php else: ?>
                                        <span class="w-4 h-4 rounded-full flex items-center justify-center text-white"
                                            style="background:<?= $color ?>;font-size:.5rem">
                                            <?= $initial ?>
                                        </span>
                                    <?php endif; ?>
                                    <?= htmlspecialchars($uname) ?>
                                </span>
                                <span><i class="fas fa-comment mr-1"></i>
                                    <?= (int) ($t['reply_count'] ?? 0) ?>
                                </span>
                                <span><i class="fas fa-eye mr-1"></i>
                                    <?= number_format((int) ($t['view_count'] ?? 0)) ?>
                                </span>
                            </div>
                        </div>
                    </a>
                <?php endforeach; ?>
            </div>

            <?php if (($totalPages ?? 1) > 1): ?>
                <div class="flex justify-center gap-2 mt-6">
                    <?php for ($pg = 1; $pg <= $totalPages; $pg++): ?>
                        <a href="?period=<?= $currentPeriod ?>&page=<?= $pg ?>"
                            class="w-9 h-9 rounded-lg flex items-center justify-center text-sm no-underline"
                            style="<?= $pg === ($page ?? 1) ? 'background: var(--primary); color: #fff;' : 'background: var(--surface); border: 1px solid var(--border); color: var(--foreground);' ?>">
                            <?= $pg ?>
                        </a>
                    <?php endfor; ?>
                </div>
            <?php endif; ?>
        <?php else: ?>
            <div class="text-center py-16 rounded-xl rbs7-b2d3daea">
                <i class="fas fa-fire text-4xl mb-4 rbs7-7e7559eb"></i>
                <h3 class="font-semibold mb-2 rbs7-7bb0102d">
                    <?= $p('trending_no_threads') ?>
                </h3>
            </div>
        <?php endif; ?>
    </div>

    <!-- Sidebar -->
    <aside class="w-64 shrink-0 hidden lg:block space-y-6">
        <!-- Period Stats -->
        <?php if (!empty($periodStats)): ?>
            <div class="rounded-xl p-5 rbs7-b2d3daea">
                <h3 class="font-semibold text-sm mb-3 rbs7-7bb0102d"><i class="fas fa-chart-bar mr-1.5 rbs7-035cc887"
                       ></i>
                    <?= $p('trending_stats') ?>
                </h3>
                <div class="space-y-2">
                    <div class="flex justify-between text-sm"><span class="rbs7-8c2f1735"
                           >Threads</span><span class="font-semibold rbs7-7bb0102d"
                           >
                            <?= number_format((int) ($periodStats['threads'] ?? 0)) ?>
                        </span></div>
                    <div class="flex justify-between text-sm"><span class="rbs7-8c2f1735"
                           >Posts</span><span class="font-semibold rbs7-7bb0102d"
                           >
                            <?= number_format((int) ($periodStats['posts'] ?? 0)) ?>
                        </span></div>
                    <div class="flex justify-between text-sm"><span class="rbs7-8c2f1735"
                           >Users</span><span class="font-semibold rbs7-7bb0102d"
                           >
                            <?= number_format((int) ($periodStats['users'] ?? 0)) ?>
                        </span></div>
                </div>
            </div>
        <?php endif; ?>

        <!-- Top Posters -->
        <?php if (!empty($topPosters)): ?>
            <div class="rounded-xl p-5 rbs7-b2d3daea">
                <h3 class="font-semibold text-sm mb-3 rbs7-7bb0102d"><i class="fas fa-medal mr-1.5 rbs7-2a4cda41"
                       ></i>
                    <?= $p('trending_top_posters') ?>
                </h3>
                <div class="space-y-2">
                    <?php foreach ($topPosters as $tp): ?>
                        <div class="flex items-center justify-between text-sm">
                            <span class="rbs7-7bb0102d">
                                <?= htmlspecialchars($tp['username'] ?? '') ?>
                            </span>
                            <span class="font-semibold rbs7-035cc887">
                                <?= (int) ($tp['post_count'] ?? 0) ?>
                            </span>
                        </div>
                    <?php endforeach; ?>
                </div>
            </div>
        <?php endif; ?>

        <!-- Hot Forums -->
        <?php if (!empty($hotForums)): ?>
            <div class="rounded-xl p-5 rbs7-b2d3daea">
                <h3 class="font-semibold text-sm mb-3 rbs7-7bb0102d"><i class="fas fa-fire mr-1.5 rbs7-c9e34862"
                       ></i>
                    <?= $p('trending_hot_forums') ?>
                </h3>
                <div class="space-y-2">
                    <?php foreach ($hotForums as $hf): ?>
                        <div class="flex items-center justify-between text-sm">
                            <span class="rbs7-7bb0102d">
                                <?= htmlspecialchars($hf['title'] ?? '') ?>
                            </span>
                            <span class="font-semibold rbs7-035cc887">
                                <?= (int) ($hf['thread_count'] ?? 0) ?>
                            </span>
                        </div>
                    <?php endforeach; ?>
                </div>
            </div>
        <?php endif; ?>
    </aside>
</div>