<?php
/**
 * Widget Sidebar Skeleton Loader
 *
 * Usage: <rax:include template="partials/skeleton_widget_sidebar" />
 *
 * Parameters:
 *   $skeletonWidgetCount — Number of widget skeletons (default: 2)
 *   $skeletonItemCount — Items per widget (default: 4)
 */
$__wCount = $skeletonWidgetCount ?? 2;
$__iCount = $skeletonItemCount ?? 4;
?>
<div class="skeleton-sidebar" role="status" aria-label="Loading widgets...">
    <?php for ($__w = 0; $__w < $__wCount; $__w++): ?>
        <div class="skeleton-widget">
            <div class="skeleton skeleton--text-lg skeleton-widget__title"></div>
            <?php for ($__j = 0; $__j < $__iCount; $__j++): ?>
                <div class="skeleton-widget__item">
                    <div class="skeleton skeleton--circle skeleton-widget__item-avatar"></div>
                    <div class="skeleton-widget__item-text">
                        <div class="skeleton skeleton--text skeleton-widget__item-line1"></div>
                        <div class="skeleton skeleton--text-sm skeleton-widget__item-line2"></div>
                    </div>
                </div>
            <?php endfor; ?>
        </div>
    <?php endfor; ?>
    <span class="sr-only">Loading...</span>
</div>