<?php
/**
 * Forum Card Skeleton Loader
 *
 * Usage: <rax:include template="partials/skeleton_forum_list" />
 *
 * Parameters:
 *   $skeletonCount — Number of forum card skeletons (default: 4)
 */
$__skCount = $skeletonCount ?? 4;
?>
<div class="skeleton-forum-list" role="status" aria-label="Loading forums...">
    <?php for ($__i = 0; $__i < $__skCount; $__i++): ?>
        <div class="skeleton-forum-card">
            <div class="skeleton skeleton--circle skeleton-forum-card__icon"></div>
            <div class="skeleton-forum-card__body">
                <div class="skeleton skeleton--text-lg skeleton-forum-card__title"></div>
                <div class="skeleton skeleton--text skeleton-forum-card__desc"></div>
            </div>
            <div class="skeleton-forum-card__stats">
                <div class="skeleton skeleton--block skeleton-forum-card__stat"></div>
                <div class="skeleton skeleton--block skeleton-forum-card__stat"></div>
            </div>
        </div>
    <?php endfor; ?>
    <span class="sr-only">Loading...</span>
</div>