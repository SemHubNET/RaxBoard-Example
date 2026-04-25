<rax:extends template="layouts/main" />

<rax:php> $pageTitle = $p('forum_home') ?? 'Forums'; </rax:php>

<?php
/**
 * Recursive node renderer — Figma design.
 * Categories = card with header, forums = rows inside card.
 */
function renderNodeTree(array $entries, array $extras, callable $e, callable $p, int $depth = 0, ?callable $avatarGradient = null, ?callable $macroFn = null): void
{
    foreach ($entries as $entry) {
        $node = $entry['node'];
        $children = $entry['children'];
        $ex = $extras[$node->id] ?? [];
        $discCount = (int) ($ex['discussion_count'] ?? 0);
        $msgCount = (int) ($ex['message_count'] ?? 0);
        $lastUser = (string) ($ex['last_post_username'] ?? '');
        $lastDate = (int) ($ex['last_post_date'] ?? 0);
        $lastThread = (string) ($ex['last_thread_title'] ?? '');

        $slug = $node->nodeName ?? strtolower(preg_replace('/[^a-z0-9-]/i', '-', $node->title));

        if ($node->isCategory()) {
            ?>
            <div class="rounded-xl overflow-hidden animate-slide-up rbs7-b2d3daea"
               >
                <!-- Category Header -->
                <div class="flex items-center justify-between px-5 py-2.5 rbs7-5aa1fe11"
                   >
                    <h3 class="font-semibold shrink-0 rbs7-7bb0102d">
                        <a href="/forums/<?= $e($slug) ?>.<?= $node->id ?>" class="no-underline transition-colors rbs7-7bb0102d"
                            onmouseover="this.style.color='var(--primary)'"
                            onmouseout="this.style.color='var(--foreground)'">
                            <?= $e($node->title) ?>
                        </a>
                    </h3>
                    <?php if ($node->description): ?>
                        <p class="text-xs truncate ml-4 rbs7-8c2f1735"><?= $e($node->description) ?></p>
                    <?php endif; ?>
                </div>

                <!-- Forums List -->
                <?php if (!empty($children)): ?>
                    <div>
                        <?php renderNodeTree($children, $extras, $e, $p, $depth + 1, $avatarGradient, $macroFn); ?>
                    </div>
                <?php endif; ?>
            </div>
            <?php
        } else {
            $indent = max(0, $depth - 1) * 16;
            $forumUrl = '/forums/' . $e($slug) . '.' . $node->id;
            $lastAvatarUrl = (string) ($ex['last_post_avatar_url'] ?? '');
            ?>
            <div class="flex items-center gap-4 px-5 py-4 transition-colors group cursor-pointer"
                style="border-bottom: 1px solid var(--border); <?= $indent > 0 ? "padding-left:" . (20 + $indent) . "px;" : "" ?>"
                onclick="if(!event.target.closest('a')){window.location='<?= $forumUrl ?>';}"
                onmouseover="this.style.background='color-mix(in srgb, var(--muted) 50%, transparent)'"
                onmouseout="this.style.background='transparent'" role="link" tabindex="0">

                <!-- Forum Icon -->
                <a href="<?= $forumUrl ?>" class="no-underline shrink-0">
                    <div class="w-10 h-10 rounded-lg flex items-center justify-center rbs7-1c08dc5f"
                       >
                        <?php if ($node->iconType === 'image' && $node->iconValue): ?>
                            <img class="rbs7-7814a760" src="/data/uploads/node_icons/<?= $e($node->iconValue) ?>"
                                alt="">
                        <?php elseif ($node->iconType === 'fa' && $node->iconValue): ?>
                            <i class="fas <?= $e($node->iconValue) ?> rbs7-2a571eec"></i>
                        <?php else: ?>
                            <i class="fas fa-comments rbs7-2a571eec"></i>
                        <?php endif; ?>
                    </div>
                </a>

                <!-- Info -->
                <div class="flex-1 min-w-0">
                    <h4 class="font-semibold transition-colors rbs7-7bb0102d">
                        <a href="<?= $forumUrl ?>" class="no-underline transition-colors rbs7-7bb0102d"
                            onmouseover="this.style.color='var(--primary)'" onmouseout="this.style.color='var(--foreground)'">
                            <?= $e($node->title) ?>
                        </a>
                    </h4>
                    <?php if ($node->description): ?>
                        <p class="text-sm line-clamp-1 rbs7-8c2f1735"><?= $e($node->description) ?></p>
                    <?php endif; ?>

                    <!-- Sub-forums -->
                    <?php if (!empty($children)): ?>
                        <div class="flex flex-wrap gap-1 mt-1.5">
                            <span class="rbs7-bb88be9d"><i class="fas fa-folder mr-0.5"></i></span>
                            <?php foreach ($children as $i => $child):
                                $cn = $child['node'];
                                $cs = $cn->nodeName ?? strtolower(preg_replace('/[^a-z0-9-]/i', '-', $cn->title));
                                ?>
                                <a href="/forums/<?= $e($cs) ?>.<?= $cn->id ?>"
                                    class="hover:underline no-underline rbs7-02a9849a"><?= $e($cn->title) ?></a><?php if ($i < count($children) - 1): ?><span class="rbs7-d58adbfb"
                                       >,</span><?php endif; ?>
                            <?php endforeach; ?>
                        </div>
                    <?php endif; ?>
                </div>

                <!-- Stats -->
                <div class="hidden sm:flex items-center gap-6 shrink-0">
                    <div class="text-center">
                        <div class="font-semibold rbs7-7bb0102d"><?= number_format($discCount) ?></div>
                        <div class="text-xs rbs7-8c2f1735"><?= $p('forum_topics') ?? 'Topics' ?></div>
                    </div>
                    <div class="text-center">
                        <div class="font-semibold rbs7-7bb0102d"><?= number_format($msgCount) ?></div>
                        <div class="text-xs rbs7-8c2f1735"><?= $p('forum_messages') ?? 'Messages' ?></div>
                    </div>
                </div>

                <!-- Last Post -->
                <div class="hidden md:flex items-center gap-3 shrink-0 rbs7-24c90611">
                    <?php if ($lastUser && $macroFn): ?>
                        <?= $macroFn('partials/user_identity::user_avatar', [
                            'username' => $lastUser,
                            'userId' => (string) ($ex['last_post_user_id'] ?? 0),
                            'avatarUrl' => $lastAvatarUrl,
                            'size' => 'sm',
                        ], '') ?>
                    <?php endif; ?>
                    <?php if ($lastUser): ?>
                        <div class="flex-1 min-w-0">
                            <?php if ($lastThread): ?>
                                <div class="font-medium text-sm line-clamp-1 rbs7-7bb0102d">
                                    <?php if ($macroFn && !empty($ex['last_thread_prefix'])): ?>
                                        <?= $macroFn('partials/thread_prefix_badge::prefix_badge', [
                                            'prefix' => $ex['last_thread_prefix'],
                                            'bgColor' => $ex['last_thread_prefix_bg'] ?? '',
                                            'textColor' => $ex['last_thread_prefix_fg'] ?? '',
                                            'designStyle' => $ex['last_thread_prefix_design'] ?? 'flat',
                                            'iconClass' => $ex['last_thread_prefix_icon'] ?? '',
                                            'fontSize' => $ex['last_thread_prefix_font_size'] ?? '0.75rem',
                                            'padding' => $ex['last_thread_prefix_padding'] ?? '3px 10px',
                                            'borderRadius' => $ex['last_thread_prefix_border_radius'] ?? '4px',
                                            'fontWeight' => $ex['last_thread_prefix_font_weight'] ?? '700',
                                            'letterSpacing' => $ex['last_thread_prefix_letter_spacing'] ?? '0.02em',
                                        ], '') ?>
                                    <?php endif; ?>
                                    <?= $e($lastThread) ?>
                                </div>
                            <?php endif; ?>
                            <div class="text-xs rbs7-8c2f1735">
                                <?php if ($macroFn): ?>
                                    <?= $macroFn('partials/user_identity::user_name', [
                                        'username' => $lastUser,
                                        'userId' => (string) ($ex['last_post_user_id'] ?? 0),
                                    ], '') ?>
                                <?php else: ?>
                                    <?= $e($lastUser) ?>
                                <?php endif; ?>
                                <?php if ($lastDate > 0): ?> · <?= date('d M Y', $lastDate) ?><?php endif; ?>
                            </div>
                        </div>
                        <i class="fas fa-chevron-right shrink-0 opacity-0 group-hover:opacity-100 transition-opacity rbs7-9fbcde80"
                           ></i>
                    <?php else: ?>
                        <div class="w-full flex items-center justify-center">
                            <span class="text-sm rbs7-8c2f1735"
                               ><?= $p('forum_no_messages') ?? 'No messages yet' ?></span>
                        </div>
                        <i class="fas fa-chevron-right shrink-0 opacity-0 group-hover:opacity-100 transition-opacity ml-auto rbs7-9fbcde80"
                           ></i>
                    <?php endif; ?>
                </div>
            </div>
            <?php
        }
    }
}
?>

<!-- Main Content with Sidebar -->
<?php $__layoutMode = $layoutMode ?? 'classic'; ?>

<?php if ($__layoutMode === 'discuss'): ?>
    <!-- ══════════════════════════════════════════════════════ -->
    <!-- DISCUSS LAYOUT (Flarum-inspired design)               -->
    <!-- ══════════════════════════════════════════════════════ -->
    <style>
        .fl-layout {
            display: flex;
            gap: 1.25rem;
        }

        .fl-sidebar {
            width: 240px;
            flex-shrink: 0;
        }

        .fl-sidebar-inner {
            position: sticky;
            top: 70px;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 12px;
            padding: 1rem;
            overflow: hidden;
        }

        .fl-start-btn {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            width: 100%;
            padding: 0.75rem 1rem;
            margin-bottom: 1.5rem;
            background: var(--primary);
            color: #fff;
            border: none;
            border-radius: 4px;
            font-size: 0.85rem;
            font-weight: 700;
            text-decoration: none;
            transition: all 0.2s;
            cursor: pointer;
            box-shadow: 0 4px 14px color-mix(in srgb, var(--primary) 35%, transparent);
        }

        .fl-start-btn:hover {
            filter: brightness(1.08);
            transform: translateY(-1px);
            box-shadow: 0 6px 20px color-mix(in srgb, var(--primary) 45%, transparent);
        }

        .fl-nav-item {
            display: flex;
            align-items: center;
            gap: 0.65rem;
            padding: 0.55rem 0.75rem;
            margin-bottom: 1px;
            font-size: 0.82rem;
            font-weight: 500;
            color: var(--muted-foreground);
            text-decoration: none;
            border-radius: 8px;
            transition: all 0.15s;
        }

        .fl-nav-item:hover {
            background: color-mix(in srgb, var(--muted) 30%, transparent);
            color: var(--foreground);
        }

        .fl-nav-item.active {
            background: color-mix(in srgb, var(--primary) 10%, transparent);
            color: var(--primary);
            font-weight: 600;
        }

        .fl-nav-icon {
            width: 14px;
            height: 14px;
            border-radius: 50%;
            flex-shrink: 0;
        }

        .fl-nav-fa {
            width: 18px;
            text-align: center;
            font-size: 0.72rem;
            flex-shrink: 0;
        }

        .fl-main {
            flex: 1;
            min-width: 0;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 12px;
            overflow: hidden;
        }

        .fl-sort {
            display: flex; align-items: center; gap: 0.5rem;
            padding: 0.65rem 1.25rem; border-bottom: 1px solid var(--border);
            background: color-mix(in srgb, var(--muted) 8%, transparent);
        }

        .fl-sort-btn {
            display: inline-flex; align-items: center; gap: 0.35rem;
            padding: 0.3rem 0.65rem; border-radius: 4px;
            font-size: 0.78rem; font-weight: 600; color: var(--foreground);
            background: var(--surface); border: 1px solid var(--border);
            cursor: pointer; transition: all 0.15s; text-decoration: none;
        }
        .fl-sort-btn:hover { background: color-mix(in srgb, var(--muted) 25%, transparent); }
        .fl-sort-btn i { font-size: 0.55rem; opacity: 0.5; }

        .fl-thread {
            display: flex; align-items: flex-start; gap: 1rem;
            padding: 0.85rem 1.25rem;
            border-bottom: 1px solid var(--border);
            transition: background 0.12s; cursor: pointer;
        }
        .fl-thread:last-child { border-bottom: none; }
        .fl-thread:hover { background: color-mix(in srgb, var(--muted) 12%, transparent); }

        .fl-avatar {
            width: 42px; height: 42px; border-radius: 50%;
            flex-shrink: 0; object-fit: cover;
            box-shadow: 0 0 0 2px color-mix(in srgb, var(--border) 60%, transparent);
        }
        .fl-avatar-ph {
            width: 42px; height: 42px; border-radius: 50%; flex-shrink: 0;
            display: flex; align-items: center; justify-content: center;
            font-weight: 700; font-size: 0.82rem; color: #fff;
            box-shadow: 0 0 0 2px color-mix(in srgb, var(--border) 60%, transparent);
        }

        .fl-content { flex: 1; min-width: 0; }
        .fl-title {
            font-size: 0.9rem; font-weight: 600; line-height: 1.4;
            margin: 0; color: var(--foreground);
        }
        .fl-title a { color: inherit; text-decoration: none; }
        .fl-title a:hover { color: var(--primary); }
        .fl-meta {
            font-size: 0.7rem; color: var(--muted-foreground); margin-top: 0.2rem;
            display: flex; align-items: center; gap: 0.3rem; flex-wrap: wrap;
            line-height: 1.6;
        }
        .fl-meta a { color: var(--primary); text-decoration: none; font-weight: 600; opacity: 0.8; }
        .fl-meta a:hover { opacity: 1; }
        .fl-excerpt {
            font-size: 0.78rem; line-height: 1.5; color: var(--muted-foreground);
            margin-top: 0.3rem; display: -webkit-box; -webkit-line-clamp: 1;
            -webkit-box-orient: vertical; overflow: hidden; opacity: 0.55;
        }

        .fl-right {
            display: flex; align-items: center; gap: 0.75rem;
            flex-shrink: 0; margin-left: auto; padding-left: 1rem;
            align-self: center;
        }
        .fl-tags { display: flex; flex-wrap: wrap; gap: 0.3rem; justify-content: flex-end; }
        .fl-tag {
            display: inline-flex; align-items: center; gap: 0.2rem;
            padding: 0.2rem 0.55rem; border-radius: 10px;
            font-size: 0.6rem; font-weight: 600; white-space: nowrap;
            text-decoration: none; transition: filter 0.12s;
        }
        .fl-tag:hover { filter: brightness(1.1); }
        .fl-replies {
            display: flex; align-items: center; gap: 0.3rem;
            font-size: 0.72rem; color: var(--muted-foreground);
            white-space: nowrap; min-width: 32px; justify-content: flex-end;
            opacity: 0.7;
        }
        .fl-replies i { font-size: 0.6rem; }

        .fl-cat-header {
            margin-top: 0.75rem;
            padding: 0.4rem 0.65rem 0.15rem;
            font-size: 0.58rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.08em;
            color: var(--muted-foreground);
            opacity: 0.65;
        }

        @media (max-width: 1024px) {
            .fl-sidebar {
                display: none;
            }
        }

        @media (max-width: 640px) {
            .fl-right {
                display: none;
            }

            .fl-excerpt {
                -webkit-line-clamp: 1;
            }
        }
    </style>

    <div class="fl-layout">
        <!-- ═══ Left Sidebar ═══ -->
        <div class="fl-sidebar">
            <div class="fl-sidebar-inner">
                <?php if (isset($currentUser) && $currentUser): ?>
                    <a href="/thread/create" class="fl-start-btn">
                        <i class="fas fa-pen-to-square"></i> <?= $p('forum_discuss_start_discussion') ?>
                    </a>
                <?php endif; ?>

                <!-- All Discussions -->
                <a href="/" class="fl-nav-item active">
                    <i class="fas fa-comments fl-nav-fa rbs7-035cc887"></i>
                    <span><?= $p('forum_discuss_all_discussions') ?></span>
                </a>

                <!-- Category List -->
                <?php
                $catColors = ['#e74c3c', '#e67e22', '#f1c40f', '#2ecc71', '#1abc9c', '#3498db', '#9b59b6', '#e91e63', '#00bcd4', '#ff5722', '#795548', '#607d8b'];
                $catColorIdx = 0;
                foreach (($flatCategories ?? []) as $cat):
                    if ($cat['is_category']):
                        ?>
                        <div class="fl-cat-header">
                            <?= htmlspecialchars($cat['title']) ?>
                        </div>
                    <?php else:
                        $catColor = $catColors[$catColorIdx % count($catColors)];
                        $catColorIdx++;
                        ?>
                        <a href="/forums/<?= htmlspecialchars($cat['slug']) ?>.<?= $cat['id'] ?>" class="fl-nav-item">
                            <?php if ($cat['icon_type'] === 'image' && $cat['icon_value']): ?>
                                <img src="/data/uploads/node_icons/<?= htmlspecialchars($cat['icon_value']) ?>" class="fl-nav-icon rbs7-a2bbb072"
                                    alt="">
                            <?php elseif ($cat['icon_type'] === 'fa' && $cat['icon_value']): ?>
                                <i class="fas <?= htmlspecialchars($cat['icon_value']) ?> fl-nav-fa"
                                    style="color:<?= $catColor ?>;"></i>
                            <?php else: ?>
                                <span class="fl-nav-icon" style="background:<?= $catColor ?>; border-radius:50%;"></span>
                            <?php endif; ?>
                            <span><?= htmlspecialchars($cat['title']) ?></span>
                        </a>
                        <?php
                    endif;
                endforeach;
                ?>
                <rax:hook name="discuss_sidebar_bottom" />
            </div>
        </div>

        <!-- ═══ Thread List ═══ -->
        <div class="fl-main">
            <rax:hook name="discuss_above_threads" />

            <!-- Welcome Banner (guests only) -->
            <?php if (!isset($currentUser) || !$currentUser): ?>
                <div class="rounded-xl p-6 relative mb-5 rbs7-e3129a49"
                   >
                    <h2 class="text-2xl font-semibold mb-2 rbs7-7bb0102d">
                        <?= $p('forum_welcome_title') ?? 'Welcome to RaxBoard!' ?>
                    </h2>
                    <p class="text-sm rbs7-a44e14d0">
                        <?= $p('forum_welcome_desc') ?? 'Join our community.' ?>
                    </p>
                    <div class="flex gap-2 mt-4 justify-center">
                        <a href="/register" class="btn btn-primary"><?= $p('header_register') ?></a>
                        <a href="/login" class="btn btn-secondary"><?= $p('header_login') ?></a>
                    </div>
                </div>
            <?php endif; ?>

            <!-- Sort Bar -->
            <div class="fl-sort">
                <button class="fl-sort-btn">
                    <?= $p('forum_discuss_latest') ?> <i class="fas fa-caret-down"></i>
                </button>
            </div>

            <!-- Thread List -->
            <?php if (!empty($recentThreads)): ?>
                <?php foreach ($recentThreads as $thread): ?>
                    <?php
                    $threadUrl = '/threads/' . htmlspecialchars($thread['slug']) . '.' . $thread['id'];
                    $ts = $thread['last_post_date'] ?: $thread['post_date'];
                    $timeAgo = '';
                    if ($ts > 0) {
                        $diff = time() - $ts;
                        if ($diff < 60)
                            $timeAgo = $diff . 's ago';
                        elseif ($diff < 3600)
                            $timeAgo = floor($diff / 60) . 'm ago';
                        elseif ($diff < 86400)
                            $timeAgo = floor($diff / 3600) . 'h ago';
                        elseif ($diff < 604800)
                            $timeAgo = floor($diff / 86400) . 'd ago';
                        else
                            $timeAgo = date('M j', $ts);
                    }
                    $avatarColors = ['#6366f1', '#ec4899', '#f59e0b', '#10b981', '#8b5cf6', '#ef4444', '#0ea5e9', '#f97316'];
                    $avatarBg = $avatarColors[($thread['user_id'] ?? 0) % count($avatarColors)];
                    $initial = mb_strtoupper(mb_substr($thread['username'] ?? '?', 0, 1));
                    $snippet = $thread['snippet'] ?? '';
                    $lastUser = $thread['last_post_username'] ?? '';
                    ?>
                    <div class="fl-thread" onclick="if(!event.target.closest('a'))window.location='<?= $threadUrl ?>'">
                        <!-- Avatar -->
                        <?php if (!empty($thread['avatar_url'])): ?>
                            <img src="<?= htmlspecialchars($thread['avatar_url']) ?>" class="fl-avatar" alt="" loading="lazy">
                        <?php else: ?>
                            <div class="fl-avatar-ph" style="background:<?= $avatarBg ?>;"><?= $initial ?></div>
                        <?php endif; ?>

                        <!-- Content -->
                        <div class="fl-content">
                            <h4 class="fl-title">
                                <a href="<?= $threadUrl ?>">
                                    <?= htmlspecialchars($thread['title']) ?>
                                </a>
                            </h4>
                            <div class="fl-meta">
                                <a
                                    href="/profile/<?= htmlspecialchars(strtolower($thread['username'])) ?>.<?= $thread['user_id'] ?>">
                                    <?= htmlspecialchars($thread['username']) ?>
                                </a>
                                <?php if ($lastUser && $lastUser !== $thread['username']): ?>
                                    <span class="rbs7-8c2f1735">·</span>
                                    <span><a
                                            href="/profile/<?= htmlspecialchars(strtolower($lastUser)) ?>.<?= $thread['last_post_user_id'] ?>"><?= htmlspecialchars($lastUser) ?></a>
                                        <?= $p('forum_discuss_replied') ?? 'replied' ?>                 <?= $timeAgo ?></span>
                                <?php else: ?>
                                    <span class="rbs7-8c2f1735">·</span>
                                    <span><?= $timeAgo ?></span>
                                <?php endif; ?>
                            </div>
                            <?php if ($snippet): ?>
                                <div class="fl-excerpt"><?= htmlspecialchars($snippet) ?></div>
                            <?php endif; ?>
                        </div>

                        <!-- Right: Tags + Reply Count -->
                        <div class="fl-right">
                            <?php if ($thread['prefix']): ?>
                                <div class="fl-tags">
                                    <span class="fl-tag"
                                        style="background:<?= htmlspecialchars($thread['prefix_bg_color'] ?: 'var(--primary)') ?>; color:<?= htmlspecialchars($thread['prefix_text_color'] ?: '#fff') ?>;">
                                        <?= htmlspecialchars($thread['prefix']) ?>
                                    </span>
                                </div>
                            <?php endif; ?>
                            <?php if ($thread['node_title']): ?>
                                <div class="fl-tags">
                                    <a href="/forums/<?= htmlspecialchars($thread['node_slug'] ?: '') ?>.<?= $thread['node_id'] ?>"
                                        class="fl-tag rbs7-3f18a87c"
                                       >
                                        <?= htmlspecialchars($thread['node_title']) ?>
                                    </a>
                                </div>
                            <?php endif; ?>
                            <div class="fl-replies">
                                <i class="far fa-comment"></i>
                                <span><?= number_format($thread['reply_count']) ?></span>
                            </div>
                        </div>
                    </div>
                <?php endforeach; ?>
            <?php else: ?>
                <div class="rbs7-063d2d98">
                    <i class="fas fa-comments rbs7-ddedf7fd"></i>
                    <p class="text-sm"><?= $p('forum_no_forums') ?? 'No discussions yet' ?></p>
                </div>
            <?php endif; ?>
        </div>
    </div>

<?php else: ?>
    <!-- ══════════════════════════════════════════════════════ -->
    <!-- CLASSIC LAYOUT (Original XenForo-style)               -->
    <!-- ══════════════════════════════════════════════════════ -->
    <?php
    // Read sidebar position and width from style properties
    $__sidebarPosRaw = $__props['widgetSidebarPosition'] ?? '{"value":"right"}';
    $__sidebarPosDec = is_string($__sidebarPosRaw) ? json_decode($__sidebarPosRaw, true) : null;
    $__sidebarPos = $__sidebarPosDec['value'] ?? (is_string($__sidebarPosRaw) ? trim($__sidebarPosRaw, '"') : 'right');
    $__sidebarWidthRaw = $__props['widgetSidebarWidth'] ?? '{"value":"16rem"}';
    $__sidebarWidthDec = is_string($__sidebarWidthRaw) ? json_decode($__sidebarWidthRaw, true) : null;
    $__sidebarWidth = $__sidebarWidthDec['value'] ?? (is_string($__sidebarWidthRaw) ? trim($__sidebarWidthRaw, '"') : '16rem');
    ?>
    <div class="flex gap-6" <?= $__sidebarPos === 'left' ? 'style="flex-direction:row-reverse;"' : '' ?>>
        <!-- Main Content -->
        <div class="flex-1 min-w-0 space-y-6">

            <!-- Welcome Banner -->
            <?php if (isset($currentUser) && $currentUser): ?>
            <?php else: ?>
                <div class="rounded-xl p-6 relative rbs7-1beb9321"
                   >
                    <h2 class="text-2xl font-semibold mb-2 rbs7-7bb0102d">
                        <?= $p('forum_welcome_title') ?? 'Welcome to RaxBoard!' ?>
                    </h2>
                    <p class="rbs7-8c2f1735">
                        <?= $p('forum_welcome_desc') ?? 'Join our community and connect with thousands of members. Share your thoughts, ask questions, and be part of the conversation.' ?>
                    </p>
                    <div class="flex gap-2 mt-4">
                        <a href="/register" class="btn btn-primary"><?= $p('header_register') ?></a>
                        <a href="/login" class="btn btn-secondary"><?= $p('header_login') ?></a>
                    </div>
                </div>
            <?php endif; ?>

            <rax:hook name="homepage_above_categories" />
            <!-- Forum Categories -->
            <rax:if is="isset($tree) && count($tree) > 0">
                <div class="space-y-6">
                    <?php renderNodeTree($tree, $extras ?? [], $e, $p, 0, $avatarGradient ?? null, $__callMacro ?? null); ?>
                </div>
                <rax:else />
                <div class="rounded-xl overflow-hidden rbs7-b2d3daea"
                   >
                    <div class="flex flex-col items-center justify-center py-12 text-center rbs7-8c2f1735"
                       >
                        <i class="fas fa-folder-open text-4xl mb-3 opacity-40"></i>
                        <p class="text-sm font-semibold mb-1"><?= $p('forum_no_forums') ?? 'No forums yet' ?></p>
                        <p class="text-xs">
                            <?= $p('forum_no_forums_desc') ?? 'You can create forums from the admin panel.' ?>
                        </p>
                    </div>
                </div>
            </rax:if>
            <rax:hook name="homepage_below_categories" />
        </div>

        <?php if ($__sidebarPos !== 'off'): ?>
            <!-- Sidebar (Widgets) -->
            <aside class="space-y-6 shrink-0 hidden lg:block" style="width:<?= htmlspecialchars($__sidebarWidth) ?>;">
                <rax:hook name="sidebar_top" />
                <?php if (!empty($widgetHtml)): ?>
                    <?= $widgetHtml ?>
                <?php else: ?>
                    <!-- Fallback: no widgets configured -->
                    <div class="rounded-xl p-5 rbs7-b2d3daea">
                        <p class="text-sm rbs7-8c2f1735">
                            <?= $p('forum_no_widgets') ?>
                        </p>
                    </div>
                <?php endif; ?>
                <rax:hook name="sidebar_bottom" />
            </aside>
        <?php endif; ?>
    </div>
<?php endif; ?>