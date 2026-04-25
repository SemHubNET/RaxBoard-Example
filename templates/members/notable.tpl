<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('members_notable_title') ?? 'Notable Members'; </rax:php>

<div class="max-w-5xl mx-auto">
    <div class="flex items-center gap-4 mb-6">
        <h1 class="text-2xl font-semibold rbs7-7bb0102d">
            <i class="fas fa-trophy mr-2 rbs7-65d174f2"></i>
            <?= $p('members_notable_title') ?>
        </h1>
        <a href="/members" class="text-sm no-underline rbs7-035cc887">←
            <?= $p('members_all') ?>
        </a>
    </div>

    <?php if (!empty($leaderboards)):
        $palette = ['#3b82f6', '#ef4444', '#22c55e', '#f59e0b', '#6366f1', '#ec4899', '#06b6d4', '#8b5cf6'];
        $icons = ['most_messages' => 'fas fa-comment', 'most_reactions' => 'fas fa-heart', 'most_trophies' => 'fas fa-trophy', 'newest_members' => 'fas fa-user-plus'];
        ?>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <?php $idx = 0;
            foreach ($leaderboards as $key => $users):
                $sTitle = $statTitles[$key] ?? ucfirst(str_replace('_', ' ', $key));
                $icon = $icons[$key] ?? 'fas fa-star';
                $color = $palette[$idx % count($palette)];
                ?>
                <div class="rounded-xl rbs7-b2d3daea">
                    <div class="px-5 py-4 flex items-center gap-3 rbs7-fedef8fa">
                        <i class="<?= $icon ?>" style="color: <?= $color ?>;"></i>
                        <h3 class="font-semibold text-sm rbs7-7bb0102d">
                            <?= htmlspecialchars($sTitle) ?>
                        </h3>
                    </div>
                    <?php if (!empty($users)): ?>
                        <?php foreach (array_slice($users, 0, 5) as $rank => $member):
                            $mName = $member['username'] ?? '';
                            $mInit = strtoupper(mb_substr($mName, 0, 1));
                            $val = $member['value'] ?? $member['count'] ?? 0;
                            ?>
                            <div class="flex items-center gap-3 px-5 py-3"
                                style="<?= $rank < count($users) - 1 ? 'border-bottom: 1px solid var(--border);' : '' ?>">
                                <span class="w-6 text-center text-xs font-bold"
                                    style="color: <?= $rank < 3 ? $color : 'var(--muted-foreground)' ?>;">
                                    <?= $rank + 1 ?>
                                </span>
                                <div class="w-8 h-8 rounded-full flex items-center justify-center text-white text-xs font-bold"
                                    style="background: <?= $color ?>;">
                                    <?= $mInit ?>
                                </div>
                                <div class="flex-1 min-w-0">
                                    <span class="text-sm font-medium truncate block rbs7-7bb0102d">
                                        <?= htmlspecialchars($mName) ?>
                                    </span>
                                </div>
                                <span class="text-sm font-semibold" style="color: <?= $color ?>;">
                                    <?= number_format((int) $val) ?>
                                </span>
                            </div>
                        <?php endforeach; ?>
                    <?php else: ?>
                        <div class="px-5 py-6 text-center text-sm rbs7-8c2f1735">
                            <?= $p('members_no_data') ?>
                        </div>
                    <?php endif; ?>
                </div>
                <?php $idx++; endforeach; ?>
        </div>
    <?php else: ?>
        <div class="text-center py-16 rounded-xl rbs7-b2d3daea">
            <i class="fas fa-trophy text-4xl mb-4 rbs7-7e7559eb"></i>
            <h3 class="font-semibold mb-2 rbs7-7bb0102d">
                <?= $p('members_no_data') ?>
            </h3>
        </div>
    <?php endif; ?>
</div>