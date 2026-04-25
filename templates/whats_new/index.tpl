<rax:extends template="layouts/main" />

<rax:php> $pageTitle = $p('whats_new_title'); </rax:php>

<!-- Breadcrumb -->
<nav class="breadcrumb">
    <a href="/"><i class="fas fa-house"></i></a>
    <i class="fas fa-chevron-right text-[0.5rem]"></i>
    <span class="font-semibold">
        <?= $p('whats_new_title') ?>
    </span>
</nav>

<!-- Page Header -->
<div class="flex items-center justify-between mb-5">
    <div>
        <h1 class="text-xl font-bold flex items-center gap-2">
            <i class="fas fa-bolt text-[var(--color-primary-500)]"></i>
            <?= $p('whats_new_title') ?>
        </h1>
        <p class="text-sm text-dim mt-0.5">
            <?= $p('whats_new_subtitle') ?>
        </p>
    </div>
    <span class="text-xs text-dim">
        <?= number_format($total) ?>
        <?= $p('whats_new_threads_total') ?>
    </span>
</div>

<rax:hook name="whats_new_above_list" />
<!-- Thread List -->
<div class="card">
    <?php if (empty($threads)): ?>
        <div class="p-8 text-center text-dim">
            <i class="fas fa-inbox text-3xl mb-3 opacity-30"></i>
            <p>
                <?= $p('whats_new_empty') ?>
            </p>
        </div>
    <?php else: ?>
        <?php foreach ($threads as $i => $thread): ?>
            <?= $__callMacro('macros/thread/thread_row::thread_row', [
                'thread' => $thread,
                'forumType' => 'discussion',
                'isModerator' => $isModerator ?? '',
                'showLastPost' => '1',
            ], '') ?>
        <?php endforeach; ?>
    <?php endif; ?>
</div>

<!-- Pagination -->
<?= $__callMacro('macros/layout/pagination::pagination', [
    'page' => $page ?? 1,
    'totalPages' => $totalPages ?? 1,
    'baseUrl' => '/whats-new?page=',
], '') ?>

<!-- Inline Moderation Bar (shared component) -->
<rax:if is="!empty($isModerator)">
    <rax:include template="partials/inline_mod_bar" />
</rax:if>
<rax:hook name="whats_new_below_list" />