<rax:extends template="layouts/main" />
<rax:hook name="member_view_above_profile" />

<rax:php> $pageTitle = ($user['username'] ?? 'Profile') . ' — Profile'; </rax:php>

<?php
$slug = strtolower($user['username'] ?? 'user');
$profileUrl = "/profile/{$slug}.{$user['id']}";
$nameHash = crc32($user['username'] ?? 'user');
$avatarHue = abs($nameHash) % 360;
$avatarColor = "hsl({$avatarHue}, 45%, 45%)";
?>

<div class="space-y-6">
    <!-- Cover & Avatar -->
    <div class="relative">
        <!-- Cover Image -->
        <div class="h-48 rounded-b-xl overflow-hidden relative group/cover">
            <?php if (!empty($user['cover_url'])): ?>
                <img src="<?= $e($user['cover_url']) ?>" alt="Cover" class="w-full h-full object-cover">
            <?php else: ?>
                <div class="w-full h-full rbs7-8a085f39"
                   >
                    <div class="absolute inset-0 rbs7-98096144"
                       >
                    </div>
                </div>
            <?php endif; ?>
            <div class="absolute inset-0 bg-gradient-to-t from-black/30 to-transparent"></div>

            <?php if ($isOwnProfile ?? false): ?>
                <form action="<?= $profileUrl ?>/cover" method="POST" enctype="multipart/form-data"
                    class="absolute inset-0">
                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                    <label
                        class="absolute inset-0 flex items-center justify-center bg-black/0 group-hover/cover:bg-black/40 opacity-0 group-hover/cover:opacity-100 transition-all duration-300 cursor-pointer">
                        <span
                            class="flex items-center gap-2 text-white text-sm font-medium bg-black/60 px-4 py-2 rounded-lg backdrop-blur-sm">
                            <i class="fas fa-camera"></i> <?= $p('profile_change_cover') ?>
                        </span>
                        <input type="file" name="cover" accept="image/jpeg,image/png,image/webp" class="hidden"
                            onchange="this.form.submit()">
                    </label>
                </form>
            <?php endif; ?>
        </div>

        <!-- Profile Info Container -->
        <div class="px-6">
            <div class="relative -mt-16 pb-6 rbs7-fedef8fa">
                <div class="flex items-end gap-6 mb-4">
                    <!-- Avatar -->
                    <div class="relative group/avatar shrink-0">
                        <?= $__callMacro('partials/user_identity::user_avatar', [
                            'username' => $user['username'] ?? '',
                            'userId' => (string) ($user['id'] ?? 0),
                            'avatarUrl' => $user['avatar_url'] ?? '',
                            'size' => 'lg',
                            'extraClass' => 'w-32 h-32 shadow-xl',
                        ], '') ?>

                        <?php if ($isOwnProfile ?? false): ?>
                            <form action="<?= $profileUrl ?>/avatar" method="POST" enctype="multipart/form-data"
                                class="absolute inset-0">
                                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                <div class="absolute bottom-0 right-0 w-8 h-8 rounded-full flex items-center justify-center shadow-lg pointer-events-none rbs7-e2f3b71a"
                                   >
                                    <i class="fas fa-camera text-white text-xs"></i>
                                </div>
                                <label
                                    class="absolute inset-0 rounded-full bg-black/0 group-hover/avatar:bg-black/50 flex items-center justify-center opacity-0 group-hover/avatar:opacity-100 transition-all duration-300 cursor-pointer">
                                    <div class="text-center text-white">
                                        <i class="fas fa-camera text-xl mb-1"></i>
                                        <p class="rbs7-2fb278ec"><?= $p('profile_change_avatar') ?>
                                        </p>
                                    </div>
                                    <input type="file" name="avatar" accept="image/jpeg,image/png,image/gif,image/webp"
                                        class="hidden" onchange="this.form.submit()">
                                </label>
                            </form>
                        <?php endif; ?>
                    </div>

                    <!-- Name & Role -->
                    <div class="flex-1 pb-2">
                        <h1 class="text-3xl font-semibold mb-1"
                            style="<?= !empty($usernameCss) ? $e($usernameCss) : 'color: ' . (!empty($bannerColor) && $bannerColor !== 'var(--primary)' ? $e($bannerColor) : 'var(--foreground)') . ';' ?>">
                            <?= $__callMacro('partials/user_identity::user_name', [
                                'username' => $user['username'] ?? '',
                                'userId' => (string) ($user['id'] ?? 0),
                                'usernameCss' => $usernameCss ?? '',
                            ], '') ?>
                        </h1>
                        <div class="flex items-center gap-3 mt-1">
                            <?php if (!empty($userTitle)): ?>
                                <span class="text-sm font-medium rbs7-8c2f1735"
                                   ><?= $e($userTitle) ?></span>
                                <span class="rbs7-3c076446">·</span>
                            <?php endif; ?>
                            <?php $__isOnline = !empty($user['is_online']); ?>
                            <span class="inline-flex items-center gap-1.5 text-xs font-semibold"
                                style="color: <?= $__isOnline ? '#22c55e' : 'var(--muted-foreground)' ?>;">
                                <span
                                    style="width:8px; height:8px; border-radius:50%; display:inline-block; background:<?= $__isOnline ? '#22c55e' : 'var(--muted-foreground)' ?>; <?= $__isOnline ? 'box-shadow:0 0 6px #22c55e;' : '' ?>"></span>
                                <?= $__isOnline ? $p('profile_status_online') : $p('profile_status_offline') ?>
                            </span>
                        </div>
                        <?= $__callMacro('partials/user_identity::user_badges', [
                            'bannersJson' => json_encode($allBanners ?? []),
                            'userId' => (string) ($user['id'] ?? 0),
                            'layout' => 'inline',
                        ], '') ?>
                    </div>

                    <!-- Actions -->
                    <?php if (isset($currentUser) && $currentUser && ($currentUser->id ?? 0) != ($user['id'] ?? -1)): ?>
                        <div class="flex gap-2 pb-2" x-data="followToggle(<?= $e($user['id'] ?? 0) ?>)">
                            <!-- Follow Button -->
                            <button @click="toggle()"
                                class="inline-flex items-center gap-2 px-4 py-2 rounded-lg text-sm font-medium transition-all"
                                :style="following ? 'background: transparent; border: 1px solid var(--border); color: var(--foreground);' : 'background: var(--primary); color: var(--primary-foreground);'">
                                <i class="fas rbs7-8b8072bf" :class="following ? 'fa-user-check' : 'fa-user-plus'"
                                   ></i>
                                <span
                                    x-text="following ? '<?= $p('profile_following') ?>' : '<?= $p('profile_follow') ?>'"></span>
                            </button>
                            <!-- Message Button -->
                            <a href="/conversations/create?to=<?= $e($user['username'] ?? '') ?>"
                                class="inline-flex items-center gap-2 px-4 py-2 rounded-lg text-sm font-medium transition-all no-underline rbs7-91838e44"
                               
                                onmouseover="this.style.background='var(--muted)'"
                                onmouseout="this.style.background='transparent'">
                                <i class="fas fa-envelope rbs7-8b8072bf"></i>
                                <?= $p('profile_message') ?? 'Message' ?>
                            </a>
                            <!-- More Button (Dropdown) -->
                            <div class="relative" x-data="{ moreOpen: false }" @click.outside="moreOpen = false">
                                <button @click="moreOpen = !moreOpen"
                                    class="inline-flex items-center justify-center w-10 h-10 rounded-lg transition-all rbs7-91838e44"
                                   
                                    onmouseover="this.style.background='var(--muted)'"
                                    onmouseout="this.style.background='transparent'">
                                    <i class="fas fa-ellipsis-h rbs7-076e1d4d"></i>
                                </button>
                                <div x-show="moreOpen" x-transition x-cloak
                                    class="absolute right-0 top-full mt-1 w-48 rounded-xl shadow-xl py-1 z-50 rbs7-b2d3daea"
                                   >
                                    <a href="/profile/<?= $e(strtolower($user['username'] ?? '')) ?>.<?= $e($user['id'] ?? '') ?>/report"
                                        class="flex items-center gap-2 px-4 py-2 text-sm transition-colors no-underline rbs7-7bb0102d"
                                        onmouseover="this.style.background='var(--muted)'"
                                        onmouseout="this.style.background='transparent'">
                                        <i class="fas fa-flag rbs7-6ed3a37f"
                                           ></i>
                                        <?= $p('profile_report') ?? 'Report' ?>
                                    </a>
                                    <?php
                                    $profileCanWarn = $canWarn ?? false;
                                    ?>
                                    <?php if ($profileCanWarn): ?>
                                        <button type="button"
                                            class="flex items-center gap-2 px-4 py-2 text-sm transition-colors no-underline w-full text-left rbs7-9d904ef5"
                                           
                                            onmouseover="this.style.background='color-mix(in srgb, var(--warning) 10%, transparent)'"
                                            onmouseout="this.style.background='transparent'"
                                            onclick="openProfileWarnModal(<?= (int) ($user['id'] ?? 0) ?>, '<?= htmlspecialchars($user['username'] ?? '', ENT_QUOTES) ?>')">
                                            <i class="fas fa-exclamation-triangle rbs7-e02d048f"></i>
                                            <?= $p('forum_warn_user') ?>
                                        </button>
                                    <?php endif; ?>
                                    <?php if ($canBan ?? false): ?>
                                        <?php $__isBanned = !empty($user['is_banned']); ?>
                                        <?php if ($__isBanned): ?>
                                            <!-- Unban: simple confirm -->
                                            <div x-data="{ unbanConfirm: false }" class="w-full">
                                                <template x-if="!unbanConfirm">
                                                    <button type="button" @click="unbanConfirm = true"
                                                        class="flex items-center gap-2 px-4 py-2 text-sm transition-colors w-full text-left rbs7-d4b386e6"
                                                       
                                                        onmouseover="this.style.background='color-mix(in srgb, #22c55e 10%, transparent)'"
                                                        onmouseout="this.style.background='transparent'">
                                                        <i class="fas fa-user-check rbs7-e02d048f"></i>
                                                        <?= $p('profile_unban_user') ?>
                                                    </button>
                                                </template>
                                                <template x-if="unbanConfirm">
                                                    <div class="flex items-center gap-1 px-4 py-2">
                                                        <span class="text-xs rbs7-8c2f1735"
                                                           ><?= $p('admin_confirm') ?>?</span>
                                                        <button type="button" @click="
                                                            fetch('/profile/<?= $e(strtolower($user['username'] ?? '')) ?>.<?= (int) ($user['id'] ?? 0) ?>/ban', {
                                                                method: 'POST',
                                                                headers: {'Content-Type': 'application/json', 'X-CSRF-TOKEN': '<?= $e($csrf_token ?? '') ?>'},
                                                                body: JSON.stringify({})
                                                            }).then(r => r.json()).then(d => { if (d.success) window.location.reload(); });
                                                        " class="text-xs px-2 py-0.5 rounded rbs7-019a6123"
                                                           >
                                                            <?= $p('admin_confirm') ?>
                                                        </button>
                                                        <button type="button" @click="unbanConfirm = false"
                                                            class="text-xs px-1 py-0.5 rbs7-11613a8c"
                                                           >
                                                            <?= $p('admin_cancel') ?>
                                                        </button>
                                                    </div>
                                                </template>
                                            </div>
                                        <?php else: ?>
                                            <!-- Ban: open modal -->
                                            <button type="button" onclick="document.getElementById('banModal').style.display='flex'"
                                                class="flex items-center gap-2 px-4 py-2 text-sm transition-colors w-full text-left rbs7-dcab36bb"
                                               
                                                onmouseover="this.style.background='color-mix(in srgb, #ef4444 10%, transparent)'"
                                                onmouseout="this.style.background='transparent'">
                                                <i class="fas fa-gavel rbs7-e02d048f"></i>
                                                <?= $p('profile_ban_user') ?>
                                            </button>
                                        <?php endif; ?>
                                        <div class="rbs7-6b59bfd4"></div>
                                    <?php endif; ?>
                                    <?php $__blocked = $isBlocked ?? false; ?>
                                    <button type="button" id="profileBlockBtn"
                                        class="flex items-center gap-2 px-4 py-2 text-sm transition-colors no-underline w-full text-left"
                                        style="color: <?= $__blocked ? '#22c55e' : 'var(--danger)' ?>; background: transparent; border: none; cursor: pointer;"
                                        onmouseover="this.style.background='color-mix(in srgb, <?= $__blocked ? '#22c55e' : 'var(--danger)' ?> 10%, transparent)'"
                                        onmouseout="this.style.background='transparent'"
                                        onclick="toggleBlock(<?= (int) ($user['id'] ?? 0) ?>)">
                                        <i class="fas <?= $__blocked ? 'fa-unlock' : 'fa-ban' ?> rbs7-e02d048f"
                                           ></i>
                                        <span
                                            id="profileBlockLabel"><?= $__blocked ? ($p('account_unblock') ?? 'Unblock') : ($p('profile_block') ?? 'Block') ?></span>
                                    </button>
                                </div>
                            </div>
                        </div>
                    <?php endif; ?>
                </div>

                <!-- Bio & Stats -->
                <div class="flex gap-12">
                    <div class="flex-1">
                        <?php if (!empty($user['about'])): ?>
                            <p class="mb-4 max-w-2xl rbs7-8c2f1735">
                                <?= $e(mb_strimwidth($user['about'], 0, 200, '...')) ?>
                            </p>
                        <?php endif; ?>

                        <div class="flex items-center gap-6 text-sm rbs7-8c2f1735">
                            <?php if (!empty($user['location'])): ?>
                                <div class="flex items-center gap-2">
                                    <i class="fas fa-map-marker-alt rbs7-3ea0eb70"></i>
                                    <span><?= $e($user['location']) ?></span>
                                </div>
                            <?php endif; ?>
                            <div class="flex items-center gap-2">
                                <i class="fas fa-calendar-alt rbs7-3ea0eb70"></i>
                                <span><?= $p('profile_joined') ?>: <?= $e($user['register_date'] ?? '') ?></span>
                            </div>
                            <?php if (!empty($user['last_activity'])): ?>
                                <div class="flex items-center gap-2">
                                    <i class="fas fa-clock rbs7-3ea0eb70"></i>
                                    <span><?= $p('profile_last_seen') ?>: <?= $e($user['last_activity'] ?? '') ?></span>
                                </div>
                            <?php endif; ?>
                        </div>
                    </div>

                    <!-- Quick Stats -->
                    <div class="flex gap-8 shrink-0">
                        <div class="text-center">
                            <div class="text-2xl font-semibold rbs7-7bb0102d">
                                <?= number_format($user['message_count'] ?? 0) ?>
                            </div>
                            <div class="text-sm rbs7-8c2f1735"><?= $p('profile_messages') ?>
                            </div>
                        </div>
                        <div class="text-center">
                            <div class="text-2xl font-semibold rbs7-7bb0102d">
                                <?= number_format($user['reaction_score'] ?? 0) ?>
                            </div>
                            <div class="text-sm rbs7-8c2f1735"><?= $p('profile_reactions') ?>
                            </div>
                        </div>
                        <div class="text-center">
                            <div class="text-2xl font-semibold rbs7-7bb0102d">
                                <?= number_format($user['thread_count'] ?? 0) ?>
                            </div>
                            <div class="text-sm rbs7-8c2f1735"><?= $p('profile_threads') ?>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <rax:hook name="profile_header_after" />

    <!-- Content Area -->
    <div class="flex gap-6 px-6 pb-6" x-data="{ tab: 'wall' }">
        <!-- Main Content -->
        <div class="flex-1 min-w-0 space-y-6">
            <div class="flex gap-2 overflow-x-auto pb-1">
                <button @click="tab = 'wall'"
                    class="flex items-center gap-2 px-4 py-2 rounded-lg text-sm font-medium transition-colors no-underline"
                    :style="tab === 'wall' ? 'background: var(--primary); color: var(--primary-foreground);' : 'background: transparent; color: var(--muted-foreground);'"
                    :onmouseover="tab !== 'wall' && 'this.style.background=\'var(--muted)\';this.style.color=\'var(--foreground)\''"
                    :onmouseout="tab !== 'wall' && 'this.style.background=\'transparent\';this.style.color=\'var(--muted-foreground)\''">
                    <i class="fas fa-comments rbs7-4dc05622"></i> <?= $p('profile_tab_wall') ?>
                </button>
                <button @click="tab = 'about'"
                    class="flex items-center gap-2 px-4 py-2 rounded-lg text-sm font-medium transition-colors"
                    :style="tab === 'about' ? 'background: var(--primary); color: var(--primary-foreground);' : 'background: transparent; color: var(--muted-foreground);'">
                    <i class="fas fa-info-circle rbs7-4dc05622"></i> <?= $p('profile_tab_about') ?>
                </button>
                <button @click="tab = 'posts'"
                    class="flex items-center gap-2 px-4 py-2 rounded-lg text-sm font-medium transition-colors"
                    :style="tab === 'posts' ? 'background: var(--primary); color: var(--primary-foreground);' : 'background: transparent; color: var(--muted-foreground);'">
                    <i class="fas fa-pen rbs7-4dc05622"></i> <?= $p('profile_tab_posts') ?>
                </button>
                <button @click="tab = 'trophies'"
                    class="flex items-center gap-2 px-4 py-2 rounded-lg text-sm font-medium transition-colors"
                    :style="tab === 'trophies' ? 'background: var(--primary); color: var(--primary-foreground);' : 'background: transparent; color: var(--muted-foreground);'">
                    <i class="fas fa-trophy rbs7-4dc05622"></i> <?= $p('profile_tab_trophies') ?>
                </button>
                <?php if ($canWarn ?? false): ?>
                    <button @click="tab = 'warnings'"
                        class="flex items-center gap-2 px-4 py-2 rounded-lg text-sm font-medium transition-colors"
                        :style="tab === 'warnings' ? 'background: #ef4444; color: #fff;' : 'background: transparent; color: var(--muted-foreground);'">
                        <i class="fas fa-exclamation-triangle rbs7-4dc05622"></i>
                        <?= $p('forum_profile_warnings_title') ?>
                        <?php $__warnPts = (int) ($user['warning_points'] ?? $profileUser->warningPoints ?? 0); ?>
                        <?php if ($__warnPts > 0): ?>
                            <span class="rbs7-144d8ad5"
                               ><?= $__warnPts ?></span>
                        <?php endif; ?>
                    </button>
                <?php endif; ?>
                <rax:hook name="member_view_tabs_end" />
            </div>

            <!-- Tab: Profile Wall -->
            <div x-show="tab === 'wall'" class="space-y-4">
                <!-- Write Post Form -->
                <rax:if is="isset($currentUser) && $currentUser">
                    <div class="rounded-xl p-5 rbs7-b2d3daea">
                        <form method="POST" action="<?= $profileUrl ?>/post" x-data="{ message: '', submitting: false }"
                            @submit.prevent="
                        if(message.trim()==='') return;
                        submitting=true;
                        const csrf=document.querySelector('meta[name=csrf-token]')?.content||'';
                        fetch('<?= $profileUrl ?>/post',{
                            method:'POST',
                            headers:{'Content-Type':'application/x-www-form-urlencoded','X-Requested-With':'XMLHttpRequest','X-CSRF-TOKEN':csrf},
                            body:new URLSearchParams({message})
                        }).then(r=>r.json()).then(d=>{
                            if(d.success){message='';location.reload();}
                        }).finally(()=>submitting=false);
                    ">
                            <?php $bbcodeTextareaId = 'wall_message'; ?>
                            <rax:include template="partials/bbcode_toolbar" />
                            <textarea x-model="message" id="wall_message"
                                class="w-full bg-transparent outline-none resize-none text-sm rounded-t-none rbs7-980466a8"
                               
                                placeholder="<?= $p('profile_write_post') ?>"></textarea>
                            <div class="flex justify-end">
                                <button type="submit" class="btn btn-primary btn-sm"
                                    :disabled="submitting || message.trim()===''">
                                    <i class="fas fa-paper-plane mr-1"></i> <?= $p('profile_post_btn') ?>
                                </button>
                            </div>
                        </form>
                    </div>
                </rax:if>

                <!-- Posts List -->
                <rax:if is="isset($profilePosts) && count($profilePosts) > 0">
                    <rax:foreach loop="$profilePosts as $pp">
                        <div class="rounded-xl p-5 rbs7-b2d3daea"
                           >
                            <div class="flex gap-4">
                                <a href="/profile/<?= strtolower($pp['username'] ?? 'user') ?>.<?= $pp['user_id'] ?>"
                                    class="shrink-0 no-underline">
                                    <?= $__callMacro('partials/user_identity::user_avatar', [
                                        'username' => $pp['username'] ?? '',
                                        'userId' => (string) ($pp['user_id'] ?? 0),
                                        'avatarUrl' => $pp['avatar_url'] ?? '',
                                        'size' => 'md',
                                    ], '') ?>
                                </a>
                                <div class="flex-1 min-w-0">
                                    <div class="flex items-center gap-2 mb-2">
                                        <a href="/profile/<?= strtolower($pp['username'] ?? 'user') ?>.<?= $pp['user_id'] ?>"
                                            class="font-semibold no-underline rbs7-7bb0102d"><?= $__callMacro('partials/user_identity::user_name', [
                                                'username' => $pp['username'] ?? '',
                                                'userId' => (string) ($pp['user_id'] ?? 0),
                                            ], '') ?></a>
                                        <span class="text-sm rbs7-8c2f1735">·</span>
                                        <span class="text-sm rbs7-8c2f1735"
                                           ><?= $pp['time_ago'] ?? '' ?></span>
                                    </div>
                                    <p class="mb-3 rbs7-7bb0102d">
                                        <?= nl2br($e($pp['message'] ?? '')) ?>
                                    </p>
                                    <?php if ($pp['reaction_score'] ?? 0): ?>
                                        <button class="btn btn-sm btn-ghost">
                                            ❤️ <?= $pp['reaction_score'] ?>
                                        </button>
                                    <?php endif; ?>

                                    <!-- Comments -->
                                    <?php if (!empty($pp['comments'])): ?>
                                        <div class="mt-3 pt-3 space-y-2 rbs7-accfabec">
                                            <?php foreach ($pp['comments'] as $c): ?>
                                                <div class="flex items-start gap-2 pl-2">
                                                    <a href="/profile/<?= strtolower($c['username'] ?? 'user') ?>.<?= $c['user_id'] ?>"
                                                        class="shrink-0 no-underline">
                                                        <?= $__callMacro('partials/user_identity::user_avatar', [
                                                            'username' => $c['username'] ?? '',
                                                            'userId' => (string) ($c['user_id'] ?? 0),
                                                            'avatarUrl' => $c['avatar_url'] ?? '',
                                                            'size' => 'xs',
                                                        ], '') ?>
                                                    </a>
                                                    <div class="flex-1 min-w-0">
                                                        <div class="text-xs">
                                                            <a href="/profile/<?= strtolower($c['username'] ?? 'user') ?>.<?= $c['user_id'] ?>"
                                                                class="font-semibold no-underline rbs7-7bb0102d"
                                                               ><?= $__callMacro('partials/user_identity::user_name', [
                                                                    'username' => $c['username'] ?? '',
                                                                    'userId' => (string) ($c['user_id'] ?? 0),
                                                                ], '') ?></a>
                                                            <span class="ml-1 rbs7-8c2f1735"
                                                               ><?= $c['time_ago'] ?? '' ?></span>
                                                        </div>
                                                        <p class="text-xs mt-0.5 rbs7-7bb0102d">
                                                            <?= nl2br($e($c['message'] ?? '')) ?>
                                                        </p>
                                                    </div>
                                                </div>
                                            <?php endforeach; ?>
                                        </div>
                                    <?php endif; ?>

                                    <!-- Comment Form -->
                                    <rax:if is="isset($currentUser) && $currentUser">
                                        <div class="mt-3 pt-2 rbs7-accfabec"
                                            x-data="{ comment: '', submitting: false, open: false }">
                                            <button @click="open = !open" class="text-xs transition-colors rbs7-8c2f1735"
                                                x-show="!open"
                                                onmouseover="this.style.color='var(--primary)'"
                                                onmouseout="this.style.color='var(--muted-foreground)'">
                                                <i class="fas fa-reply mr-0.5"></i> <?= $p('profile_reply') ?>
                                            </button>
                                            <div x-show="open" x-transition class="flex items-start gap-2 mt-1">
                                                <?= $__callMacro('partials/user_identity::user_avatar', [
                                                    'username' => $currentUser->username ?? '',
                                                    'userId' => (string) ($currentUser->id ?? 0),
                                                    'avatarUrl' => $currentUser->avatarUrl ?? '',
                                                    'size' => 'xs',
                                                ], '') ?>
                                                <input type="text" x-model="comment"
                                                    class="flex-1 h-8 px-3 rounded-lg text-xs outline-none rbs7-4c4ca9ac"
                                                   
                                                    placeholder="<?= $p('profile_write_comment') ?>" @keydown.enter="
                                        if(comment.trim()===''||submitting) return;
                                        submitting=true;
                                        const csrf=document.querySelector('meta[name=csrf-token]')?.content||'';
                                        fetch('<?= $profileUrl ?>/comment',{
                                            method:'POST',
                                            headers:{'Content-Type':'application/x-www-form-urlencoded','X-Requested-With':'XMLHttpRequest','X-CSRF-TOKEN':csrf},
                                            body:new URLSearchParams({profile_post_id:<?= (int) $pp['id'] ?>,message:comment})
                                        }).then(r=>r.json()).then(d=>{
                                            if(d.success){comment='';location.reload();}
                                        }).finally(()=>submitting=false);
                                    ">
                                            </div>
                                        </div>
                                    </rax:if>
                                </div>
                            </div>
                        </div>
                    </rax:foreach>
                    <rax:else />
                    <?= $__callMacro('macros/layout/empty_state::empty_state', [
                        'icon' => 'fa-comments',
                        'title' => $p('profile_no_wall_posts'),
                    ], '') ?>
                </rax:if>
            </div>

            <!-- Tab: About -->
            <div x-show="tab === 'about'" x-cloak>
                <rax:hook name="profile_about_before" />
                <div class="rounded-xl p-6 rbs7-b2d3daea">
                    <h3 class="font-semibold mb-4 rbs7-7bb0102d">
                        <?= $p('profile_about_me') ?? 'About' ?> <?= $e($user['username'] ?? '') ?>
                    </h3>
                    <div class="space-y-4 text-sm">
                        <div>
                            <div class="mb-1 rbs7-8c2f1735"><?= $p('profile_location') ?>
                            </div>
                            <div class="font-medium rbs7-7bb0102d">
                                <?= $e($user['location'] ?? '—') ?>
                            </div>
                        </div>
                        <div>
                            <div class="mb-1 rbs7-8c2f1735"><?= $p('profile_joined') ?></div>
                            <div class="font-medium rbs7-7bb0102d">
                                <?= $e($user['register_date'] ?? '') ?>
                            </div>
                        </div>
                        <?php if (!empty($user['last_activity'])): ?>
                            <div>
                                <div class="mb-1 rbs7-8c2f1735"><?= $p('profile_last_seen') ?>
                                </div>
                                <div class="font-medium rbs7-7bb0102d">
                                    <?= $e($user['last_activity'] ?? '') ?>
                                </div>
                            </div>
                        <?php endif; ?>
                        <?php if (!empty($user['website'])): ?>
                            <div>
                                <div class="mb-1 rbs7-8c2f1735"><?= $p('profile_website') ?></div>
                                <a href="<?= $e($user['website']) ?>" target="_blank" rel="noopener"
                                    class="font-medium no-underline rbs7-035cc887">
                                    <?= $e($user['website']) ?>
                                </a>
                            </div>
                        <?php endif; ?>
                        <?php if ($user['dob_day'] && $user['dob_month']): ?>
                            <div>
                                <div class="mb-1 rbs7-8c2f1735"><?= $p('profile_birthday') ?>
                                </div>
                                <div class="font-medium rbs7-7bb0102d">
                                    <?= $user['dob_day'] ?>/<?= $user['dob_month'] ?><?= $user['dob_year'] ? '/' . $user['dob_year'] : '' ?>
                                </div>
                            </div>
                        <?php endif; ?>
                        <?php if (!empty($profileCustomFields)): ?>
                            <div class="pt-4 rbs7-accfabec">
                                <div class="flex items-center justify-between mb-2">
                                    <div class="text-xs font-semibold uppercase tracking-wider rbs7-8c2f1735"
                                       >
                                        <?= $p('custom_fields_section_title') ?>
                                    </div>
                                    <?php if (!empty($canModerateProfile) && !empty($moderatorEditableFields)): ?>
                                        <button type="button"
                                            onclick="document.getElementById('modEditCfModal').style.display=''"
                                            class="text-xs font-medium px-2 py-1 rounded-md transition-colors rbs7-b9dd0b9d"
                                           
                                            onmouseover="this.style.background='color-mix(in srgb, var(--warning) 20%, transparent)'"
                                            onmouseout="this.style.background='color-mix(in srgb, var(--warning) 12%, transparent)'">
                                            <i class="fas fa-pen-to-square mr-1 rbs7-7c189427"></i>
                                            <?= $p('custom_fields_mod_edit') ?>
                                        </button>
                                    <?php endif; ?>
                                </div>
                                <?php
                                $customFieldsData = $profileCustomFields;
                                $customFieldLayout = 'table';
                                include __DIR__ . '/../partials/custom_fields_display.php';
                                ?>
                            </div>
                        <?php endif; ?>

                        <?php if (!empty($canModerateProfile) && !empty($moderatorEditableFields)): ?>
                            <!-- Moderator Edit Custom Fields Modal -->
                            <div class="rbs7-6def1de2" id="modEditCfModal"
                               
                                onclick="if(event.target===this)this.style.display='none'">
                                <div class="rbs7-c00ff914"
                                   >
                                    <!-- Header -->
                                    <div class="flex items-center justify-between px-5 py-4 rbs7-d4f9abfd"
                                       >
                                        <div class="flex items-center gap-3">
                                            <div class="w-9 h-9 rounded-lg flex items-center justify-center rbs7-2641de35"
                                               >
                                                <i class="fas fa-shield-halved"></i>
                                            </div>
                                            <div>
                                                <h3 class="font-semibold text-sm rbs7-7bb0102d">
                                                    <?= $p('custom_fields_mod_edit_title') ?>
                                                </h3>
                                                <p class="text-xs rbs7-8c2f1735">
                                                    <?= $e($user['username'] ?? '') ?>
                                                </p>
                                            </div>
                                        </div>
                                        <button onclick="document.getElementById('modEditCfModal').style.display='none'"
                                            class="w-8 h-8 rounded-lg flex items-center justify-center transition-colors rbs7-a8fb4539"
                                           
                                            onmouseover="this.style.background='var(--muted)'"
                                            onmouseout="this.style.background='none'">
                                            <i class="fas fa-times"></i>
                                        </button>
                                    </div>
                                    <!-- Form Body -->
                                    <form id="modEditCfForm" class="px-5 py-4">
                                        <?php
                                        $registrationFields = array_map(fn($d) => $d['field'], $moderatorEditableFields);
                                        $fieldValues = [];
                                        foreach ($moderatorEditableFields as $fid => $d) {
                                            $fieldValues[$fid] = $d['value'] ?? '';
                                        }
                                        include __DIR__ . '/../partials/custom_fields_input.php';
                                        ?>
                                        <!-- Footer -->
                                        <div class="flex items-center justify-end gap-2 pt-4 mt-4 rbs7-accfabec"
                                           >
                                            <button type="button"
                                                onclick="document.getElementById('modEditCfModal').style.display='none'"
                                                class="btn btn-sm btn-ghost"><?= $p('system_cancel') ?></button>
                                            <button type="submit" class="btn btn-sm rbs7-2f4e8c64"
                                               >
                                                <i class="fas fa-save mr-1"></i> <?= $p('custom_fields_saved') ?>
                                            </button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                            <script>                             document.getElementById('modEditCfForm').addEventListener('submit', function (e) { e.preventDefault(); var form = this; var btn = form.querySelector('[type="submit"]'); var origText = btn.innerHTML; btn.disabled = true; btn.innerHTML = '<i class="fas fa-spinner fa-spin mr-1"></i> Saving...'; var fd = new FormData(form); var csrf = document.querySelector('meta[name="csrf-token"]')?.content || ''; fd.append('_csrf_token', csrf); fetch('<?= $profileUrl ?>/custom-fields', { method: 'POST', headers: { 'X-Requested-With': 'XMLHttpRequest', 'X-CSRF-TOKEN': csrf }, body: fd }).then(function (r) { return r.json(); }).then(function (d) { if (d.success) { document.getElementById('modEditCfModal').style.display = 'none'; if (typeof showToast === 'function') showToast('Custom fields saved successfully.', 'success'); setTimeout(function () { location.reload(); }, 600); } else { var errMsg = d.error || (d.errors ? Object.values(d.errors).join(', ') : 'Save failed.'); if (typeof showToast === 'function') showToast(errMsg, 'error'); } }).catch(function () { if (typeof showToast === 'function') showToast('Network error', 'error'); }).finally(function () { btn.disabled = false; btn.innerHTML = origText; }); });
                            </script>
                        <?php endif; ?>
                        <?php if (!empty($user['about'])): ?>
                            <div class="pt-4 rbs7-accfabec">
                                <div class="leading-relaxed bbcode-content rbs7-7bb0102d">
                                    {!! $user['about_html'] ?? nl2br($e($user['about'])) !!}
                                </div>
                            </div>
                        <?php endif; ?>
                        <?php if (!empty($user['signature'])): ?>
                            <div class="pt-4 rbs7-accfabec">
                                <div class="mb-1 rbs7-8c2f1735"><?= $p('profile_signature') ?>
                                </div>
                                <div class="leading-relaxed bbcode-content rbs7-8c2f1735">
                                    {!! $user['signature_html'] ?? nl2br($e($user['signature'])) !!}
                                </div>
                            </div>
                        <?php endif; ?>
                    </div>
                </div>

                <?php if (!empty($groups)): ?>
                    <div class="rounded-xl p-6 mt-4 rbs7-b2d3daea">
                        <h3 class="font-semibold mb-3 rbs7-7bb0102d"><?= $p('profile_groups') ?></h3>
                        <div class="flex flex-wrap gap-2">
                            <?php foreach ($groups as $g): ?>
                                <span class="inline-flex items-center px-3 py-1 rounded-full text-xs font-medium rbs7-30578d46"
                                   >
                                    <?= $e($g->title ?? '') ?>
                                </span>
                            <?php endforeach; ?>
                        </div>
                    </div>
                <?php endif; ?>
                <rax:hook name="profile_about_after" />
            </div>

            <!-- Tab: Recent Posts -->
            <div x-show="tab === 'posts'" x-cloak class="space-y-3">
                <rax:if is="isset($recentPosts) && count($recentPosts) > 0">
                    <rax:foreach loop="$recentPosts as $rp">
                        <div class="rounded-xl p-5 rbs7-b2d3daea"
                           >
                            <div class="flex items-start gap-4">
                                <div class="w-10 h-10 rounded-lg flex items-center justify-center shrink-0 rbs7-1c08dc5f"
                                   >
                                    <i class="fas fa-comment rbs7-035cc887"></i>
                                </div>
                                <div class="flex-1 min-w-0">
                                    <p class="font-medium mb-1 rbs7-7bb0102d">
                                        <a href="/threads/thread.<?= $rp['thread_id'] ?>" class="no-underline rbs7-035cc887"
                                           >
                                            <?= $e($rp['thread_title'] ?? '') ?>
                                        </a>
                                    </p>
                                    <p class="text-sm line-clamp-2 rbs7-8c2f1735">
                                        <?= $e(substr($rp['message'] ?? '', 0, 300)) ?>
                                    </p>
                                    <div class="flex items-center gap-3 text-xs mt-2 rbs7-8c2f1735"
                                       >
                                        <span><?= $rp['time_ago'] ?? '' ?></span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </rax:foreach>
                    <rax:else />
                    <?= $__callMacro('macros/layout/empty_state::empty_state', [
                        'icon' => 'fa-pen',
                        'title' => $p('profile_no_posts'),
                    ], '') ?>
                </rax:if>
            </div>

            <!-- Tab: Trophies -->
            <div x-show="tab === 'trophies'" x-cloak>
                <rax:if is="isset($trophies) && count($trophies) > 0">
                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                        <rax:foreach loop="$trophies as $trophy">
                            <div class="rounded-xl p-5 rbs7-b2d3daea"
                               >
                                <div class="flex items-center gap-3">
                                    <div class="w-12 h-12 rounded-lg flex items-center justify-center text-2xl rbs7-7a323a56"
                                       >
                                        🏆
                                    </div>
                                    <div class="flex-1 min-w-0">
                                        <p class="font-semibold text-sm rbs7-7bb0102d">
                                            <?= $e($trophy['title'] ?? '') ?>
                                        </p>
                                        <p class="text-xs rbs7-8c2f1735">
                                            <?= $e($trophy['description'] ?? '') ?>
                                        </p>
                                    </div>
                                    <div class="font-bold text-sm rbs7-65d174f2">
                                        +<?= $e($trophy['trophy_points'] ?? 0) ?></div>
                                </div>
                            </div>
                        </rax:foreach>
                    </div>
                    <rax:else />
                    <?= $__callMacro('macros/layout/empty_state::empty_state', [
                        'icon' => 'fa-trophy',
                        'title' => $p('profile_no_trophies'),
                    ], '') ?>
                </rax:if>
            </div>

            <?php if ($canWarn ?? false): ?>
                <!-- Tab: Warnings (moderator only) -->
                <div x-show="tab === 'warnings'" x-cloak class="space-y-4">
                    <!-- Points Summary Card -->
                    <div class="rounded-xl p-5 rbs7-b2d3daea">
                        <div class="flex items-center justify-between">
                            <div class="flex items-center gap-3">
                                <div class="w-12 h-12 rounded-lg flex items-center justify-center rbs7-5475781c"
                                   >
                                    <i class="fas fa-exclamation-triangle text-xl rbs7-c9e34862"></i>
                                </div>
                                <div>
                                    <div class="text-2xl font-bold rbs7-c9e34862">
                                        <?= (int) ($user['warning_points'] ?? 0) ?>
                                    </div>
                                    <div class="text-xs rbs7-8c2f1735">
                                        <?= $p('forum_profile_warnings_total_points') ?></div>
                                </div>
                            </div>
                            <span class="rbs7-d7a4f0ba">
                                <?= count($userWarnings ?? []) ?>     <?= $p('forum_profile_warnings_count') ?>
                            </span>
                        </div>
                    </div>

                    <?php if (!empty($userWarnings)): ?>
                        <div class="rounded-xl overflow-hidden rbs7-b2d3daea"
                           >
                            <table class="rbs7-fe2db5ae">
                                <thead>
                                    <tr class="rbs7-5aa1fe11"
                                       >
                                        <th class="rbs7-2ae2d4b8"
                                           >
                                            <?= $p('forum_warn_label_title') ?></th>
                                        <th class="rbs7-c103c661"
                                           >
                                            <?= $p('forum_warn_label_points') ?></th>
                                        <th class="rbs7-c103c661"
                                           >
                                            <?= $p('admin.warnings_col_status') ?></th>
                                        <th class="rbs7-c103c661"
                                           >
                                            <?= $p('forum_warn_label_expiry') ?></th>
                                        <th class="rbs7-5fbb3461"
                                           >
                                            <?= $p('admin.warnings_col_date') ?></th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php foreach ($userWarnings as $uw): ?>
                                        <tr class="rbs7-abb596e3"
                                            onmouseover="this.style.background='color-mix(in srgb, var(--muted) 20%, transparent)'"
                                            onmouseout="this.style.background='transparent'">
                                            <td class="rbs7-16e59a0f">
                                                <div class="font-medium rbs7-7bb0102d">
                                                    <?= htmlspecialchars($uw['title'] ?? '') ?></div>
                                                <?php if (!empty($uw['notes'])): ?>
                                                    <div class="text-xs mt-0.5 rbs7-8c2f1735">
                                                        <?= htmlspecialchars($uw['notes']) ?></div>
                                                <?php endif; ?>
                                            </td>
                                            <td class="rbs7-f0f506fc">
                                                <span class="rbs7-8704d556"
                                                   >
                                                    <?= (int) ($uw['points'] ?? 0) ?>             <?= $p('admin.warnings_pts_suffix') ?>
                                                </span>
                                            </td>
                                            <td class="rbs7-f0f506fc">
                                                <?php if ((int) ($uw['is_expired'] ?? 0)): ?>
                                                    <span class="rbs7-62e62f17"
                                                       >
                                                        <?= $p('admin.warnings_status_expired') ?>
                                                    </span>
                                                <?php else: ?>
                                                    <span class="rbs7-24db1874"
                                                       >
                                                        <?= $p('admin.warnings_status_active') ?>
                                                    </span>
                                                <?php endif; ?>
                                            </td>
                                            <td class="rbs7-08fab2bb"
                                               >
                                                <?= !empty($uw['expiry_date']) ? date('d M Y', strtotime($uw['expiry_date'])) : $p('admin.warnings_perm_placeholder') ?>
                                            </td>
                                            <td class="rbs7-61cdc954"
                                               >
                                                <?= isset($uw['created_at']) ? date('d M Y H:i', strtotime($uw['created_at'])) : '—' ?>
                                            </td>
                                        </tr>
                                    <?php endforeach; ?>
                                </tbody>
                            </table>
                        </div>
                    <?php else: ?>
                        <div class="rounded-xl p-8 text-center rbs7-b2d3daea"
                           >
                            <i class="fas fa-shield-alt text-3xl mb-2 opacity-40 rbs7-8c2f1735"></i>
                            <p class="text-sm rbs7-8c2f1735"><?= $p('forum_profile_no_warnings') ?>
                            </p>
                        </div>
                    <?php endif; ?>
                </div>
            <?php endif; ?>
        </div>

        <!-- Right Sidebar -->
        <aside class="w-64 space-y-6 shrink-0 hidden lg:block">
            <!-- Stats Card -->
            <div class="rounded-xl p-5 rbs7-b2d3daea">
                <h3 class="font-semibold mb-4 rbs7-7bb0102d"><?= $p('profile_stats') ?></h3>
                <div class="space-y-3">
                    <div class="flex justify-between items-center">
                        <span class="text-sm rbs7-8c2f1735"
                           ><?= $p('profile_messages') ?></span>
                        <span class="font-semibold rbs7-7bb0102d"
                           ><?= number_format($user['message_count'] ?? 0) ?></span>
                    </div>
                    <div class="flex justify-between items-center">
                        <span class="text-sm rbs7-8c2f1735"
                           ><?= $p('profile_reactions') ?></span>
                        <span class="font-semibold rbs7-7bb0102d"
                           ><?= number_format($user['reaction_score'] ?? 0) ?></span>
                    </div>
                    <div class="flex justify-between items-center">
                        <span class="text-sm rbs7-8c2f1735"
                           ><?= $p('profile_threads') ?></span>
                        <span class="font-semibold rbs7-7bb0102d"
                           ><?= number_format($user['thread_count'] ?? 0) ?></span>
                    </div>
                    <div class="flex justify-between items-center">
                        <span class="text-sm rbs7-8c2f1735"
                           ><?= $p('profile_trophies') ?></span>
                        <span class="font-semibold rbs7-7bb0102d"
                           ><?= number_format($user['trophy_points'] ?? 0) ?></span>
                    </div>
                </div>
            </div>

            <!-- Followers (if available) -->
            <?php if (!empty($followers)): ?>
                <div class="rounded-xl p-5 rbs7-b2d3daea">
                    <div class="flex items-center justify-between mb-4">
                        <h3 class="font-semibold rbs7-7bb0102d">Followers</h3>
                        <span class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium rbs7-e08fce1b"
                           ><?= count($followers) ?></span>
                    </div>
                    <div class="flex flex-wrap gap-2">
                        <?php foreach (array_slice($followers, 0, 6) as $f): ?>
                            <a href="/profile/<?= $e(strtolower($f['username'] ?? '')) ?>.<?= $e($f['id'] ?? '') ?>"
                                class="shrink-0 no-underline">
                                <?= $__callMacro('partials/user_identity::user_avatar', [
                                    'username' => $f['username'] ?? '',
                                    'userId' => (string) ($f['user_id'] ?? $f['id'] ?? 0),
                                    'avatarUrl' => $f['avatar_url'] ?? '',
                                    'size' => 'md',
                                ], '') ?>
                            </a>
                        <?php endforeach; ?>
                    </div>
                </div>
            <?php endif; ?>

            <!-- Trophies Preview -->
            <rax:if is="isset($trophies) && count($trophies) > 0">
                <div class="rounded-xl p-5 rbs7-b2d3daea">
                    <h3 class="font-semibold mb-4 rbs7-7bb0102d"><?= $p('profile_tab_trophies') ?>
                    </h3>
                    <div class="grid grid-cols-3 gap-3">
                        <?php foreach (array_slice($trophies, 0, 6) as $t): ?>
                            <div class="aspect-square rounded-lg flex items-center justify-center text-3xl transition-colors cursor-pointer rbs7-ea44fc23"
                               
                                onmouseover="this.style.background='var(--muted)'"
                                onmouseout="this.style.background='color-mix(in srgb, var(--muted) 50%, transparent)'"
                                title="<?= $e($t['title'] ?? '') ?>">
                                🏆
                            </div>
                        <?php endforeach; ?>
                    </div>
                </div>
            </rax:if>
        </aside>
    </div>
</div>



<?php if ($profileCanWarn ?? false): ?>
    <!-- Warning Modal (Profile) -->
    <div class="rbs7-6def1de2" id="profileWarnModal"
       
        onclick="if(event.target===this)closeProfileWarnModal()">
        <div class="rbs7-3eee5e3b"
           >
            <div class="rbs7-08db7be4">
                <h3 class="rbs7-5b44fb25"
                   >
                    <i class="fas fa-exclamation-triangle rbs7-65d174f2"></i>
                    <span id="profileWarnTitle"><?= $p('forum_warn_user') ?></span>
                </h3>
                <button class="rbs7-6edcfd5e" onclick="closeProfileWarnModal()"
                   >
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <form id="profileWarnForm" onsubmit="return false;">
                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                <input type="hidden" name="user_id" id="profileWarnUserId">
                <div class="rbs7-fa3e1c7d">
                    <label class="rbs7-e182686b"
                       ><?= $p('forum_warn_label_user') ?></label>
                    <div class="rbs7-e88d3a2c" id="profileWarnUsername"></div>
                </div>
                <div class="rbs7-fa3e1c7d">
                    <label class="rbs7-e182686b"
                       ><?= $p('forum_warn_label_title') ?>
                        <span class="rbs7-c9e34862">*</span></label>
                    <input type="text" name="title" required class="form-control rbs7-076e1d4d"
                        placeholder="<?= $p('admin.warnings_title_placeholder') ?>">
                </div>
                <div class="rbs7-36f6aa48">
                    <div>
                        <label class="rbs7-e182686b"
                           ><?= $p('forum_warn_label_points') ?></label>
                        <input type="number" name="points" value="1" min="0" max="100" class="form-control rbs7-076e1d4d"
                           >
                    </div>
                    <div>
                        <label class="rbs7-e182686b"
                           ><?= $p('forum_warn_label_expiry') ?></label>
                        <input type="date" name="expiry_date" class="form-control rbs7-076e1d4d">
                    </div>
                </div>
                <div class="rbs7-8e86974b">
                    <label class="rbs7-e182686b"
                       ><?= $p('forum_warn_label_notes') ?></label>
                    <textarea name="notes" rows="2" class="form-control rbs7-8b8072bf"
                        placeholder="<?= $p('admin_mod_notes_placeholder') ?? 'Internal moderator notes...' ?>"
                       ></textarea>
                </div>
                <div class="rbs7-143882ac">
                    <button type="button" onclick="closeProfileWarnModal()"
                        class="btn btn-sm btn-ghost"><?= $p('system_cancel') ?></button>
                    <button type="submit" class="btn btn-sm rbs7-2f4e8c64"
                       >
                        <i class="fas fa-gavel rbs7-831b94f4"></i> <?= $p('forum_warn_submit') ?>
                    </button>
                </div>
            </form>
        </div>
    </div>
    <script>     function openProfileWarnModal(userId, username) { document.getElementById('profileWarnUserId').value = userId; document.getElementById('profileWarnUsername').textContent = username; document.getElementById('profileWarnTitle').textContent = '<?= $p('forum_warn_user') ?>' + ' — ' + username; document.getElementById('profileWarnModal').style.display = ''; } function closeProfileWarnModal() { document.getElementById('profileWarnModal').style.display = 'none'; document.getElementById('profileWarnForm').reset(); } document.getElementById('profileWarnForm').addEventListener('submit', function (e) { e.preventDefault(); var fd = new FormData(this); fetch('/warn', { method: 'POST', body: fd }).then(function (r) { return r.json(); }).then(function (d) { closeProfileWarnModal(); if (d.success) { showToast('<?= $p('forum_warn_success') ?>', 'success'); } else { showToast(d.error || '<?= $p('forum_warn_failed') ?>', 'error'); } }).catch(function () { showToast('<?= $p('forum_warn_error') ?>', 'error'); }); });
    </script>
<?php endif; ?>

<script>
    async function toggleBlock(userId) {
        const btn = document.getElementById('profileBlockBtn');
        const label = document.getElementById('profileBlockLabel');
        if (!btn || !userId) return;
        btn.disabled = true;
        const oldText = label.textContent;
        label.innerHTML = '<i class="fas fa-spinner fa-spin"></i>';
        try {
            const csrf = document.querySelector('meta[name="csrf-token"]')?.content || '';
            const res = await fetch('/blocks/toggle', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded', 'X-Requested-With': 'XMLHttpRequest', 'X-CSRF-TOKEN': csrf },
                body: new URLSearchParams({ user_id: userId, _csrf_token: csrf })
            });
            const data = await res.json();
            if (data.success) {
                const icon = btn.querySelector('i.fa-ban, i.fa-unlock');
                if (data.action === 'blocked') {
                    label.textContent = 'Unblock';
                    btn.style.color = '#22c55e';
                    if (icon) { icon.classList.remove('fa-ban'); icon.classList.add('fa-unlock'); }
                } else {
                    label.textContent = 'Block';
                    btn.style.color = 'var(--danger)';
                    if (icon) { icon.classList.remove('fa-unlock'); icon.classList.add('fa-ban'); }
                }
            } else {
                showToast(data.error || 'Error', 'error');
                label.textContent = oldText;
            }
        } catch (e) { label.textContent = oldText; }
        btn.disabled = false;
    }
</script>

<?php if ($canBan ?? false): ?>
    <!-- Ban Modal -->
    <div class="rbs7-5232203e" id="banModal"
       
        onclick="if(event.target===this) this.style.display='none'">
        <div class="rbs7-fecc9f24"
            onclick="event.stopPropagation()">
            <!-- Header -->
            <div class="rbs7-646981e7"
               >
                <i class="fas fa-gavel rbs7-1a039bef"></i>
                <div>
                    <h3 class="rbs7-62722f07">
                        <?= $p('profile_ban_user') ?>: <?= $e($user['username'] ?? '') ?>
                    </h3>
                </div>
            </div>

            <div class="rbs7-48e8b93c">
                <!-- Reason -->
                <div class="rbs7-9590f79e">
                    <label class="rbs7-f0c27333"
                       >
                        <?= $p('ban_reason_label') ?>
                    </label>
                    <textarea class="rbs7-28a0bb32" id="banReason" rows="3" placeholder="<?= $p('ban_reason_placeholder') ?>"
                       ></textarea>
                </div>

                <!-- Duration -->
                <div class="rbs7-d4033180">
                    <label class="rbs7-f0c27333"
                       >
                        <?= $p('ban_duration_label') ?>
                    </label>
                    <div class="rbs7-819192ef">
                        <button type="button" class="ban-dur-btn rbs7-e620da60" data-days="0" onclick="selectBanDuration(this, 0)"
                           >
                            <?= $p('ban_permanent') ?>
                        </button>
                        <button type="button" class="ban-dur-btn rbs7-e620da60" data-days="1" onclick="selectBanDuration(this, 1)"
                           >
                            1 <?= $p('ban_day') ?>
                        </button>
                        <button type="button" class="ban-dur-btn rbs7-e620da60" data-days="7" onclick="selectBanDuration(this, 7)"
                           >
                            7 <?= $p('ban_days') ?>
                        </button>
                        <button type="button" class="ban-dur-btn rbs7-e620da60" data-days="30" onclick="selectBanDuration(this, 30)"
                           >
                            30 <?= $p('ban_days') ?>
                        </button>
                        <button type="button" class="ban-dur-btn rbs7-e620da60" data-days="custom" onclick="selectBanDuration(this, -1)"
                           >
                            <?= $p('ban_custom') ?>
                        </button>
                    </div>
                    <div class="rbs7-cfd95920" id="banCustomDays">
                        <input class="rbs7-3d6f6f29" type="date" id="banCustomDate" min="<?= date('Y-m-d', strtotime('+1 day')) ?>"
                            max="<?= date('Y-m-d', strtotime('+10 years')) ?>"
                           >
                    </div>
                </div>

                <!-- Actions -->
                <div class="rbs7-8bb2940a">
                    <button class="rbs7-30b492f1" type="button" onclick="document.getElementById('banModal').style.display='none'"
                       >
                        <?= $p('admin_cancel') ?>
                    </button>
                    <button class="rbs7-25e27f28" type="button" id="banSubmitBtn" onclick="submitBan()"
                       >
                        <i class="fas fa-gavel rbs7-9c2c0c20"></i>
                        <?= $p('profile_ban_user') ?>
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script>     let selectedBanDays = 0; function selectBanDuration(btn, days) {
            document.querySelectorAll('.ban-dur-btn').forEach(b => { b.style.background = 'var(--muted)'; b.style.borderColor = 'var(--border)'; b.style.color = 'var(--foreground)'; }); btn.style.background = '#dc2626'; btn.style.borderColor = '#dc2626'; btn.style.color = '#fff';
            if (days === -1) { document.getElementById('banCustomDays').style.display = 'block'; selectedBanDays = -1; } else { document.getElementById('banCustomDays').style.display = 'none'; selectedBanDays = days; }
        }     // Default: permanent     document.addEventListener('DOMContentLoaded', () => {         const first = document.querySelector('.ban-dur-btn[data-days="0"]');         if (first) selectBanDuration(first, 0);     });
        async function submitBan() {
            const btn = document.getElementById('banSubmitBtn'); btn.disabled = true; btn.style.opacity = '0.6';
            let duration = selectedBanDays; if (duration === -1) { const dateVal = document.getElementById('banCustomDate').value; if (!dateVal) { if (typeof showToast === 'function') showToast('Please select a date', 'error'); btn.disabled = false; btn.style.opacity = '1'; return; } const endTs = new Date(dateVal).getTime(); const nowTs = Date.now(); duration = Math.ceil((endTs - nowTs) / 86400000); if (duration < 1) duration = 1; }
            const reason = document.getElementById('banReason').value.trim();
            try { const res = await fetch('/profile/<?= $e(strtolower($user['username'] ?? '')) ?>.<?= (int) ($user['id'] ?? 0) ?>/ban', { method: 'POST', headers: { 'Content-Type': 'application/json', 'X-CSRF-TOKEN': '<?= $e($csrf_token ?? '') ?>' }, body: JSON.stringify({ reason, duration }) }); if (!res.ok) { const text = await res.text(); console.error('Ban error response:', res.status, text); try { const errData = JSON.parse(text); const msg = errData?.error?.message || errData?.error || 'Server error'; if (typeof showToast === 'function') showToast(typeof msg === 'string' ? msg : JSON.stringify(msg), 'error'); } catch (pe) { if (typeof showToast === 'function') showToast('Server error (' + res.status + ')', 'error'); } btn.disabled = false; btn.style.opacity = '1'; return; } const data = await res.json(); if (data.success) { window.location.reload(); } else { const errMsg = (typeof data.error === 'object' && data.error !== null) ? (data.error.message || JSON.stringify(data.error)) : (data.error || 'Error'); if (typeof showToast === 'function') showToast(errMsg, 'error'); btn.disabled = false; btn.style.opacity = '1'; } } catch (e) { console.error('Ban fetch error:', e); if (typeof showToast === 'function') showToast('Network error', 'error'); btn.disabled = false; btn.style.opacity = '1'; }
        }
    </script>
<?php endif; ?>