<rax:extends template="layouts/main" />

<rax:php> $pageTitle = $p('help_pages'); </rax:php>

<!-- Breadcrumb -->
<nav class="breadcrumb">
    <a href="/"><i class="fas fa-house"></i></a>
    <i class="fas fa-chevron-right text-[0.5rem]"></i>
    <span class="font-semibold">
        <?= $p('help_pages') ?>
    </span>
</nav>

<!-- Page Header -->
<div class="mb-5">
    <h1 class="text-xl font-bold flex items-center gap-2">
        <i class="fas fa-circle-question text-[var(--color-primary-500)]"></i>
        <?= $p('help_pages') ?>
    </h1>
</div>

<!-- Help Pages Grid -->
<?php if (empty($pages)): ?>
    <div class="card p-8 text-center text-dim">
        <i class="fas fa-book-open text-3xl mb-3 opacity-30"></i>
        <p><?= $p('help_no_pages') ?></p>
    </div>
<?php else: ?>
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-3">
        <?php foreach ($pages as $page): ?>
            <a href="/help/<?= $e($page['page_name']) ?>"
                class="card p-5 hover:border-[var(--color-primary-500)]/30 transition-all group">
                <div class="flex items-start gap-3">
                    <div
                        class="w-10 h-10 rounded-lg bg-[var(--color-primary-500)]/10 flex items-center justify-center shrink-0">
                        <i class="fas fa-file-lines text-[var(--color-primary-500)]"></i>
                    </div>
                    <div class="flex-1 min-w-0">
                        <h3 class="font-semibold text-sm group-hover:text-[var(--color-primary-500)] transition-colors">
                            <?= $e($page['title']) ?>
                        </h3>
                    </div>
                </div>
            </a>
        <?php endforeach; ?>
    </div>
<?php endif; ?>