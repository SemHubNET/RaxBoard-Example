<?php
/**
 * Notices Partial — renders active system notices
 *
 * Global: $activeNotices — array of notice rows, pre-filtered by page and user group
 * Each notice: id, title, message, notice_type (info|warning|success|danger|custom),
 *              bg_color, text_color, is_dismissible, icon_class
 */
if (empty($activeNotices))
    return;
?>

<div class="notices-wrapper rbs7-6d33f92b">
    <?php foreach ($activeNotices as $__notice): ?>
        <?php
        $__type = $__notice['notice_type'] ?? 'info';
        $__bgMap = [
            'info' => 'color-mix(in srgb, var(--primary) 10%, transparent)',
            'warning' => 'color-mix(in srgb, var(--warning) 10%, transparent)',
            'success' => 'color-mix(in srgb, var(--success) 10%, transparent)',
            'danger' => 'color-mix(in srgb, var(--destructive) 10%, transparent)',
        ];
        $__borderMap = [
            'info' => 'color-mix(in srgb, var(--primary) 30%, transparent)',
            'warning' => 'color-mix(in srgb, var(--warning) 30%, transparent)',
            'success' => 'color-mix(in srgb, var(--success) 30%, transparent)',
            'danger' => 'color-mix(in srgb, var(--destructive) 30%, transparent)',
        ];
        $__iconMap = [
            'info' => 'fa-info-circle',
            'warning' => 'fa-exclamation-triangle',
            'success' => 'fa-check-circle',
            'danger' => 'fa-exclamation-circle',
        ];
        $__colorMap = [
            'info' => 'var(--primary)',
            'warning' => 'var(--warning)',
            'success' => 'var(--success)',
            'danger' => 'var(--destructive)',
        ];

        // Custom colors override
        $__bg = !empty($__notice['bg_color']) ? $__notice['bg_color'] : ($__bgMap[$__type] ?? $__bgMap['info']);
        $__border = $__borderMap[$__type] ?? $__borderMap['info'];
        $__icon = !empty($__notice['icon_class']) ? $__notice['icon_class'] : ('fas ' . ($__iconMap[$__type] ?? $__iconMap['info']));
        $__textColor = !empty($__notice['text_color']) ? $__notice['text_color'] : ($__colorMap[$__type] ?? 'var(--foreground)');
        $__isDismissible = !empty($__notice['is_dismissible']);
        $__noticeId = (int) ($__notice['id'] ?? 0);
        ?>
        <div class="notice-item" <?php if ($__isDismissible): ?>
                x-data="{ dismissed: false }" x-show="!dismissed"
                x-transition:leave="transition ease-in duration-200"
                x-transition:leave-start="opacity-100" x-transition:leave-end="opacity-0"
            <?php endif; ?>
            style="display: flex; align-items: flex-start; gap: 10px; padding: 10px 14px;
        background:
        <?= $__bg ?>; border: 1px solid
        <?= $__border ?>;
        border-radius: 8px; font-size: 0.85rem; line-height: 1.5;">
            <i class="<?= htmlspecialchars($__icon) ?>"
                style="color: <?= $__textColor ?>; margin-top: 2px; flex-shrink: 0;"></i>
            <div class="rbs7-5a1618b4">
                <?php if (!empty($__notice['title'])): ?>
                    <div class="rbs7-189e0193">
                        <?= $__notice['title'] ?>
                    </div>
                <?php endif; ?>
                <div>
                    <?= $__notice['message'] ?? '' ?>
                </div>
            </div>
            <?php if ($__isDismissible): ?>
                <button class="rbs7-0111e860" type="button"
                    @click="dismissed = true; fetch('/notices/<?= $__noticeId ?>/dismiss', { method: 'POST', headers: {'X-CSRF-TOKEN': document.querySelector('meta[name=csrf-token]')?.content || ''} })"
                   
                    title="<?= $p('system_dismiss') ?>">
                    <i class="fas fa-times"></i>
                </button>
            <?php endif; ?>
        </div>
    <?php endforeach; ?>
</div>