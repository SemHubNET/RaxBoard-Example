<rax:extends template="layouts/main" />

<rax:php> $pageTitle = $forum['title'] ?? 'Forum'; </rax:php>

<!-- Breadcrumb -->
<?php
$_bcItems = [];
if (!empty($breadcrumbs)) {
    foreach ($breadcrumbs as $bc) {
        $_bcItems[] = ['url' => '/forums/' . ($bc['slug'] ?? '') . '.' . ($bc['id'] ?? ''), 'title' => $bc['title'] ?? ''];
    }
}
?>
<?= $__callMacro('macros/layout/breadcrumb::breadcrumb', [
    'items' => $_bcItems,
    'current' => $forum['title'] ?? '',
], '') ?>

<rax:hook name="forum_view_above_thread_list" />
<div class="flex gap-6">
<div class="flex-1 min-w-0">
<!-- Forum Header -->
<div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 mb-6">
    <div>
        <h1 class="text-2xl font-semibold rbs7-7bb0102d"><?= $e($forum['title'] ?? '') ?></h1>
        <rax:if is="isset($forum['description']) && $forum['description']">
            <p class="text-sm mt-1 rbs7-8c2f1735"><?= $e($forum['description']) ?></p>
        </rax:if>
    </div>
    <rax:if is="isset($currentUser) && $currentUser && !empty($perms['canPostThread'])">
        <a href="/forums/<?= $e($forum['slug'] ?? '') ?>.<?= $e($forum['id'] ?? '') ?>/create-thread"
            class="btn btn-primary shrink-0">
            <?php if (!empty($isQuestionForum)): ?>
                <i class="fas fa-question-circle mr-1"></i> <?= $p('forum_ask_question') ?? 'Ask a Question' ?>
            <?php elseif (!empty($isArticleForum)): ?>
                <i class="fas fa-pen-fancy mr-1"></i> <?= $p('forum_write_article') ?? 'Write Article' ?>
            <?php else: ?>
                <i class="fas fa-plus mr-1"></i> <?= $p('forum_new_thread') ?? 'New Thread' ?>
            <?php endif; ?>
        </a>
    </rax:if>
</div>
<rax:hook name="forum_view_header_after" />
<!-- Sub-forums -->
<?php if (!empty($childForums)): ?>
    <div class="rounded-xl overflow-hidden mb-6 rbs7-b2d3daea">
        <div class="px-4 py-2.5 text-xs font-semibold rbs7-283a753f"
           >
            <i class="fas fa-folder mr-1"></i> <?= $p('forum_sub_forums') ?? 'Sub-forums' ?>
        </div>
        <div>
            <?php foreach ($childForums as $cf):
                $cn = $cf['node'];
                $cforum = $cf['forum'];
                $cslug = $cf['slug'];
                $cDisc = $cforum ? $cforum->discussionCount : 0;
                $cMsg = $cforum ? $cforum->messageCount : 0;
                ?>
                <a href="/forums/<?= $e($cslug) ?>.<?= $cn->id ?>"
                    class="flex items-center gap-3 px-4 py-3 transition-colors group no-underline rbs7-ec2a219e"
                   
                    onmouseover="this.style.background='color-mix(in srgb, var(--muted) 50%, transparent)'"
                    onmouseout="this.style.background='transparent'">
                    <div class="w-8 h-8 rounded-lg flex items-center justify-center shrink-0 rbs7-1c08dc5f"
                       >
                        <i class="fas <?= $cn->isCategory() ? 'fa-folder' : 'fa-comments' ?> rbs7-44bf44c6"
                           ></i>
                    </div>
                    <div class="flex-1 min-w-0">
                        <h4 class="text-sm font-medium"><?= $e($cn->title) ?></h4>
                        <?php if ($cn->description): ?>
                            <p class="text-xs line-clamp-1 rbs7-8c2f1735"><?= $e($cn->description) ?></p>
                        <?php endif; ?>
                    </div>
                    <div class="hidden sm:flex items-center gap-4 text-xs rbs7-8c2f1735">
                        <span><i class="fas fa-comments mr-0.5"></i> <?= number_format($cDisc) ?></span>
                        <span><i class="fas fa-envelope mr-0.5"></i> <?= number_format($cMsg) ?></span>
                    </div>
                    <i class="fas fa-chevron-right opacity-0 group-hover:opacity-100 transition-opacity rbs7-d58adbfb"
                       ></i>
                </a>
            <?php endforeach; ?>
        </div>
    </div>
<?php endif; ?>

<!-- Prefix Filter Pills -->
<?php if (!empty($prefixes) && count($prefixes) > 0): ?>
    <div class="flex items-center gap-2 flex-wrap mb-4">
        <a href="?sort=<?= $e($sort ?? 'latest') ?>"
            class="px-3 py-1.5 rounded-full text-xs font-medium no-underline transition-all"
            style="<?= empty($_GET['prefix']) ? 'background: var(--primary); color: #fff;' : 'background: color-mix(in srgb, var(--muted) 40%, transparent); color: var(--muted-foreground);' ?>"><?= $p('forum_filter_all') ?></a>
        <?php foreach ($prefixes as $_pf): ?>
            <?php
            $_pfTitle = $_pf['title'] ?? '';
            $_pfBg = $_pf['bg_color'] ?? 'var(--primary)';
            $_pfText = $_pf['text_color'] ?? '#fff';
            $_pfActive = (($_GET['prefix'] ?? '') === $_pfTitle);
            ?>
            <a href="?sort=<?= $e($sort ?? 'latest') ?>&prefix=<?= urlencode($_pfTitle) ?>"
                class="px-3 py-1.5 rounded-full text-xs font-medium no-underline transition-all"
                style="<?= $_pfActive
                    ? "background: {$_pfBg}; color: {$_pfText}; box-shadow: 0 2px 8px color-mix(in srgb, {$_pfBg} 40%, transparent);"
                    : "background: color-mix(in srgb, {$_pfBg} 12%, transparent); color: {$_pfBg};" ?>"><?= $e($_pfTitle) ?></a>
        <?php endforeach; ?>
    </div>
<?php endif; ?>

<!-- Sort Tabs -->
<?php
$_sortItems = json_encode([
    ['key' => 'latest', 'icon' => 'fa-clock', 'label' => $p('forum_sort_latest') ?? 'Latest Reply'],
    ['key' => 'new', 'icon' => 'fa-star', 'label' => $p('forum_sort_new') ?? 'New Threads'],
    ['key' => 'popular', 'icon' => 'fa-fire', 'label' => $p('forum_sort_popular') ?? 'Popular'],
]);
?>
<?= $__callMacro('macros/layout/sort_tabs::sort_tabs', [
    'items' => $_sortItems,
    'current' => $sort ?? 'latest',
    'baseUrl' => '?sort=',
], '') ?>
<rax:hook name="forum_view_sort_after" />

<!-- Thread List -->
<rax:if is="isset($threads) && count($threads) > 0">
    <div class="rounded-xl overflow-hidden rbs7-b2d3daea">
        <rax:foreach loop="$threads as $thread">
            <?= $__callMacro('macros/thread/thread_row::thread_row', [
                'thread' => $thread,
                'forumType' => !empty($isArticleForum) ? 'article' : (!empty($isQuestionForum) ? 'question' : 'discussion'),
                'isModerator' => $isModerator ?? '',
                'showRating' => '1',
                'showLastPost' => '1',
                'options' => $options ?? [],
            ], '') ?>
        </rax:foreach>
    </div>

    <!-- Pagination -->
    <?= $__callMacro('macros/layout/pagination::pagination', [
        'page' => $page ?? 1,
        'totalPages' => $totalPages ?? 1,
        'baseUrl' => '?page=',
        'extraParams' => '&sort=' . ($e($sort ?? 'latest')),
    ], '') ?>

    <rax:else />
    <?= $__callMacro('macros/layout/empty_state::empty_state', [
        'icon' => 'fa-comments',
        'title' => $p('forum_no_threads') ?? 'No threads in this forum yet',
        'description' => $p('forum_no_threads_desc') ?? 'Be the first to start a thread!',
    ], '') ?>
    <rax:if is="isset($currentUser) && $currentUser && !empty($perms['canPostThread'])">
        <a href="/forums/<?= $e($forum['slug'] ?? '') ?>.<?= $e($forum['id'] ?? '') ?>/create-thread"
            class="btn btn-primary mt-3">
            <i class="fas fa-plus mr-1"></i> <?= $p('forum_start_thread') ?? 'Start New Thread' ?>
        </a>
    </rax:if>
    </div>
</rax:if>

<rax:hook name="forum_view_below_thread_list" />
<!-- Inline Moderation Bar (shared component) -->
<rax:if is="!empty($isModerator)">
    <rax:include template="partials/inline_mod_bar" />
</rax:if>
</div>

<?php if (!empty($widgetHtml)): ?>
    <!-- Sidebar (Widgets) -->
    <aside class="space-y-6 shrink-0 hidden lg:block rbs7-82de4d83">
        <?= $widgetHtml ?>
    </aside>
<?php endif; ?>
</div>