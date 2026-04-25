<rax:extends template="layouts/main" />
<rax:hook name="member_list_above" />

<rax:php> $pageTitle = $p('members_title'); </rax:php>

<!-- Breadcrumb -->
<nav class="breadcrumb">
    <a href="/"><i class="fas fa-house"></i></a>
    <i class="fas fa-chevron-right text-[0.5rem]"></i>
    <span class="font-semibold">
        <?= $p('members_title') ?>
    </span>
</nav>

<!-- Stats Cards -->
<?php
$_stats = $stats ?? [];
$_statItems = [
    ['icon' => 'fas fa-users', 'label' => $p('members_total'), 'value' => number_format((int) ($_stats['total_members'] ?? 0))],
    ['icon' => 'fas fa-user-plus', 'label' => $p('members_today'), 'value' => (int) ($_stats['today_count'] ?? 0)],
    ['icon' => 'fas fa-chart-line', 'label' => $p('members_weekly_active'), 'value' => number_format((int) ($_stats['weekly_active'] ?? 0))],
    ['icon' => 'fas fa-circle text-green-400', 'label' => $p('members_online_now'), 'value' => (int) ($_stats['online_now'] ?? 0)],
];
?>
<div class="rbs7-58874bee">
    <?php foreach ($_statItems as $si): ?>
        <div class="card rbs7-a4eefc75">
            <div class="rbs7-ae36baac">
                <?= $si['value'] ?>
            </div>
            <div class="rbs7-4519b72e">
                <i class="<?= $si['icon'] ?> rbs7-4aa43e1f"></i>
                <?= $si['label'] ?>
            </div>
        </div>
    <?php endforeach; ?>
</div>

<!-- Staff Team -->
<?php if (!empty($staffMembers)): ?>
    <div class="card rbs7-a69a28b0">
        <h2 class="rbs7-10665625"
           >
            <i class="fas fa-shield-halved rbs7-035cc887"></i>
            <?= $p('members_staff_team') ?>
        </h2>
        <div class="rbs7-9f31a75b">
            <?php foreach ($staffMembers as $staff): ?>
                <?php
                $sSlug = strtolower($staff['username']);
                $sAvUrl = $staff['avatar_url'] ?? '';
                $sInitial = mb_strtoupper(mb_substr($staff['username'], 0, 1));
                $sBg = !empty($staff['banner_bg']) ? $staff['banner_bg'] : 'var(--primary)';
                $sFg = !empty($staff['banner_fg']) ? $staff['banner_fg'] : '#fff';
                ?>
                <a class="rbs7-2bc64fa5" href="/profile/<?= $e($sSlug) ?>.<?= (int) $staff['id'] ?>"
                   
                    onmouseover="this.style.borderColor='var(--primary)'; this.style.background='var(--muted)'"
                    onmouseout="this.style.borderColor='var(--border)'; this.style.background='transparent'">
                    <?php if ($sAvUrl): ?>
                        <img class="rbs7-79951fc1" src="<?= $e($sAvUrl) ?>" alt=""
                           >
                    <?php else: ?>
                        <div
                            style="width:40px; height:40px; border-radius:50%; background:<?= $sBg ?>; color:<?= $sFg ?>; display:flex; align-items:center; justify-content:center; font-weight:700; font-size:0.85rem; flex-shrink:0;">
                            <?= $sInitial ?>
                        </div>
                    <?php endif; ?>
                    <div class="rbs7-3f9f96c6">
                        <div class="rbs7-40a79cb5"
                           >
                            <?= $e($staff['username']) ?>
                        </div>
                        <div
                            style="display:inline-flex; align-items:center; gap:4px; margin-top:3px; padding:1px 8px; border-radius:4px; font-size:0.6rem; font-weight:600; background:<?= $sBg ?>; color:<?= $sFg ?>;">
                            <?php if (!empty($staff['banner_icon'])): ?>
                                <i class="<?= $e($staff['banner_icon']) ?>"></i>
                            <?php endif; ?>
                            <?= $e($staff['banner_text'] ?: $staff['group_title']) ?>
                        </div>
                    </div>
                </a>
            <?php endforeach; ?>
        </div>
    </div>
<?php endif; ?>

<!-- Page Header + Search/Filter -->
<div class="rbs7-41cfdac9"
   >
    <h1 class="rbs7-a32d1269"
       >
        <i class="fas fa-users rbs7-035cc887"></i>
        <?= $p('members_title') ?>
        <span class="rbs7-71568ea7">(
            <?= number_format($total) ?>)
        </span>
    </h1>

    <!-- Search + Group Filter -->
    <div class="rbs7-ab726c7c">
        <form class="rbs7-149d7433" method="get" action="/members">
            <div class="rbs7-c451fdb0">
                <i class="fas fa-search rbs7-7eb1a4e6"
                   ></i>
                <input class="rbs7-bdcfb4e6" type="text" name="q" value="<?= $e($search ?? '') ?>"
                    placeholder="<?= $p('members_search_placeholder') ?>"
                   
                    onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='var(--border)'">
            </div>
            <?php if (!empty($userGroups)): ?>
                <select class="rbs7-142414cd" name="group" onchange="this.form.submit()"
                   >
                    <option value="0">
                        <?= $p('members_all_groups') ?>
                    </option>
                    <?php foreach ($userGroups as $ug): ?>
                        <option value="<?= (int) $ug['id'] ?>" <?= ($groupFilter ?? 0) == $ug['id'] ? 'selected' : '' ?>>
                            <?= $e($ug['title']) ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            <?php endif; ?>
            <input type="hidden" name="sort" value="<?= $e($sortBy ?? 'register_date') ?>">
            <input type="hidden" name="order" value="<?= $e($sortOrder ?? 'DESC') ?>">
        </form>
        <a href="/members/notable" class="btn btn-sm btn-ghost">
            <i class="fas fa-medal mr-1"></i>
            <?= $p('members_notable') ?>
        </a>
    </div>
</div>
<rax:hook name="member_list_search_after" />

<!-- Sort Tabs -->
<div class="flex items-center gap-1 mb-4 overflow-x-auto">
    <?php
    $sorts = [
        'register_date' => ['label' => $p('members_sort_date'), 'icon' => 'fas fa-calendar'],
        'username' => ['label' => $p('members_sort_name'), 'icon' => 'fas fa-font'],
        'last_activity' => ['label' => $p('members_sort_activity'), 'icon' => 'fas fa-clock'],
    ];
    foreach ($sorts as $sKey => $sInfo):
        $isActive = ($sortBy === $sKey);
        $nextOrder = ($isActive && $sortOrder === 'DESC') ? 'ASC' : 'DESC';
        $qs = http_build_query(array_filter(['sort' => $sKey, 'order' => $nextOrder, 'q' => $search ?? '', 'group' => $groupFilter ?? 0]));
        ?>
        <a href="/members?<?= $qs ?>" class="btn btn-sm <?= $isActive ? 'btn-primary' : 'btn-ghost' ?> whitespace-nowrap">
            <i class="<?= $sInfo['icon'] ?> text-xs mr-1"></i>
            <?= $sInfo['label'] ?>
            <?php if ($isActive): ?>
                <i class="fas fa-arrow-<?= $sortOrder === 'DESC' ? 'down' : 'up' ?> text-[10px] ml-0.5"></i>
            <?php endif; ?>
        </a>
    <?php endforeach; ?>
</div>

<!-- Members Grid -->
<?php if (empty($users)): ?>
    <rax:hook name="member_list_grid_before" />
    <div class="card p-8 text-center text-dim">
        <i class="fas fa-users-slash text-3xl mb-3 opacity-30"></i>
        <p>
            <?= $p('members_empty') ?>
        </p>
    </div>
<?php else: ?>
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-3">
        <?php foreach ($users as $user): ?>
            <?php
            $uid = $user->id;
            $uname = $user->username;
            $initial = mb_strtoupper(mb_substr($uname, 0, 1));
            $avatarUrl = $user->avatarUrl ?? '';
            $slug = strtolower($uname);
            $joinDate = $user->registerDate ? strtotime($user->registerDate) : 0;
            $lastActivity = $user->lastActivity ? strtotime($user->lastActivity) : 0;
            $msgCount = $user->messageCount ?? 0;
            $reactionScore = $user->reactionScore ?? 0;
            ?>
            <a href="/profile/<?= $e($slug) ?>.<?= $uid ?>"
                class="card flex items-center gap-3 p-4 hover:border-[var(--color-primary-500)]/30 transition-all group">
                <?= $__callMacro('partials/user_identity::user_avatar', [
                    'username' => $uname,
                    'userId' => (string) $uid,
                    'avatarUrl' => $avatarUrl,
                    'size' => 'lg',
                    'extraClass' => 'group-hover:ring-2 ring-[var(--color-primary-500)]/30 transition-all',
                ], '') ?>

                <div class="flex-1 min-w-0">
                    <div class="font-semibold text-sm group-hover:text-[var(--color-primary-500)] transition-colors truncate">
                        <?= $__callMacro('partials/user_identity::user_name', [
                            'username' => $uname,
                            'userId' => (string) $uid,
                        ], '') ?>
                    </div>
                    <div class="flex items-center gap-3 mt-0.5 text-xs text-dim">
                        <span title="<?= $p('members_joined') ?>">
                            <i class="fas fa-calendar-plus mr-0.5"></i>
                            <?= $joinDate ? date('M j, Y', $joinDate) : '-' ?>
                        </span>
                    </div>
                    <div class="flex items-center gap-3 mt-1 text-xs text-dim">
                        <span title="<?= $p('members_messages') ?>">
                            <i class="fas fa-comment mr-0.5"></i>
                            <?= number_format($msgCount) ?>
                        </span>
                        <span title="<?= $p('members_reactions') ?>">
                            <i class="fas fa-thumbs-up mr-0.5"></i>
                            <?= number_format($reactionScore) ?>
                        </span>
                        <?php if ($lastActivity): ?>
                            <span title="<?= $p('members_last_seen') ?>">
                                <i class="fas fa-clock mr-0.5"></i>
                                <?= date('M j', $lastActivity) ?>
                            </span>
                        <?php endif; ?>
                    </div>
                </div>
            </a>
        <?php endforeach; ?>
    </div>
<?php endif; ?>

<!-- Pagination -->
<?= $__callMacro('macros/layout/pagination::pagination', [
    'page' => $page ?? 1,
    'totalPages' => $totalPages ?? 1,
    'baseUrl' => '/members?page=',
    'extraParams' => '&sort=' . ($e($sortBy ?? 'register_date')) . '&order=' . ($e($sortOrder ?? 'DESC')) . '&q=' . ($e($search ?? '')) . '&group=' . ($groupFilter ?? 0),
], '') ?>
<rax:hook name="member_list_grid_after" />

<!-- Bottom: Online Now + Newest Members -->
<div class="rbs7-2015ab9e">
    <!-- Online Now -->
    <div class="card rbs7-e0c704d9">
        <h3 class="rbs7-bfc14f59"
           >
            <i class="fas fa-circle text-green-400 rbs7-de2b1fff"></i>
            <?= $p('members_online_title') ?>
        </h3>
        <?php if (empty($onlineMembers)): ?>
            <p class="rbs7-9fbcde80">
                <?= $p('members_no_online') ?>
            </p>
        <?php else: ?>
            <div class="rbs7-5439faae">
                <?php foreach ($onlineMembers as $om): ?>
                    <a class="rbs7-65d8dbca" href="/profile/<?= $e(strtolower($om['username'])) ?>.<?= (int) $om['id'] ?>"
                       
                        onmouseover="this.style.borderColor='var(--primary)'"
                        onmouseout="this.style.borderColor='var(--border)'">
                        <?php if (!empty($om['avatar_url'])): ?>
                            <img class="rbs7-296ac242" src="<?= $e($om['avatar_url']) ?>" alt=""
                               >
                        <?php else: ?>
                            <div class="rbs7-d638da0a"
                               >
                                <?= mb_strtoupper(mb_substr($om['username'], 0, 1)) ?>
                            </div>
                        <?php endif; ?>
                        <?= $e($om['username']) ?>
                    </a>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>
    </div>

    <!-- Newest Members -->
    <div class="card rbs7-e0c704d9">
        <h3 class="rbs7-bfc14f59"
           >
            <i class="fas fa-user-plus rbs7-28ac9036"></i>
            <?= $p('members_newest_title') ?>
        </h3>
        <?php if (empty($newestMembers)): ?>
            <p class="rbs7-9fbcde80">
                <?= $p('members_empty') ?>
            </p>
        <?php else: ?>
            <div class="rbs7-e84186d6">
                <?php foreach ($newestMembers as $nm): ?>
                    <a class="rbs7-78f69dd3" href="/profile/<?= $e(strtolower($nm['username'])) ?>.<?= (int) $nm['id'] ?>"
                       
                        onmouseover="this.style.background='var(--muted)'" onmouseout="this.style.background='transparent'">
                        <div class="rbs7-c59ad06b">
                            <?php if (!empty($nm['avatar_url'])): ?>
                                <img class="rbs7-f8ba3c29" src="<?= $e($nm['avatar_url']) ?>" alt=""
                                   >
                            <?php else: ?>
                                <div class="rbs7-f04ae9dd"
                                   >
                                    <?= mb_strtoupper(mb_substr($nm['username'], 0, 1)) ?>
                                </div>
                            <?php endif; ?>
                            <?= $e($nm['username']) ?>
                        </div>
                        <span class="rbs7-bc98a3d6">
                            <?= !empty($nm['register_date']) ? date('M j', strtotime($nm['register_date'])) : '' ?>
                        </span>
                    </a>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>
    </div>
</div>