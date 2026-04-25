<?php
/**
 * Thread List Skeleton Loader
 *
 * Usage: <?php include __DIR__ . '/skeleton_thread_list.php'; ?>
 *        or via <rax:include template="partials/skeleton_thread_list" />
 *
 * Parameters:
 *   $skeletonCount — Number of skeleton items (default: 5)
 */
$__skCount = $skeletonCount ?? 5;
?>
<div class="skeleton-thread-list" role="status" aria-label="Loading threads...">
    <?php for ($__i = 0; $__i < $__skCount; $__i++): ?>
        <div class="skeleton-thread-item">
            <div class="skeleton skeleton--circle skeleton-thread-item__avatar"></div>
            <div class="skeleton-thread-item__content">
                <div class="skeleton skeleton--text-lg skeleton-thread-item__title"></div>
                <div class="skeleton-thread-item__meta">
                    <div class="skeleton skeleton--text-sm skeleton-thread-item__meta-item"></div>
                    <div class="skeleton skeleton--text-sm skeleton-thread-item__meta-item rbs7-b3f48b6c"></div>
                    <div class="skeleton skeleton--text-sm skeleton-thread-item__meta-item rbs7-c04d504d"></div>
                </div>
            </div>
            <div class="skeleton-thread-item__stats">
                <div class="skeleton skeleton-thread-item__stat"></div>
                <div class="skeleton skeleton-thread-item__stat rbs7-59e8013a"></div>
            </div>
        </div>
    <?php endfor; ?>
    <span class="sr-only">Loading...</span>
</div>