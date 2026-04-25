<?php
/**
 * Macro: prefix_badge
 * Renders a thread prefix badge with configurable styling.
 *
 * Usage:
 *   <?= $__callMacro('partials/thread_prefix_badge::prefix_badge', [
 *       'prefix' => $thread['prefix'],
 *       'bgColor' => $thread['prefix_bg_color'] ?? '',
 *       'textColor' => $thread['prefix_text_color'] ?? '',
 *       'designStyle' => 'flat',
 *       'iconClass' => '',
 *       'fontSize' => '0.75rem',
 *       'padding' => '3px 10px',
 *       'borderRadius' => '4px',
 *       'fontWeight' => '700',
 *       'letterSpacing' => '0.02em',
 *   ], '') ?>
 */
?>

<rax:macro name="prefix_badge" arg-prefix="!" arg-bgColor="" arg-textColor="" arg-designStyle="flat" arg-iconClass=""
    arg-fontSize="0.75rem" arg-padding="3px 10px" arg-borderRadius="4px" arg-fontWeight="700"
    arg-letterSpacing="0.02em">
    <?php
    if (empty($prefix))
        return;
    $_bg = $bgColor ?: 'var(--primary)';
    $_fg = $textColor ?: '#ffffff';
    $_style = "background: {$_bg}; color: {$_fg}; font-size: {$fontSize}; padding: {$padding}; border-radius: {$borderRadius}; font-weight: {$fontWeight}; letter-spacing: {$letterSpacing};";

    if ($designStyle === 'outline') {
        $_style = "background: transparent; color: {$_bg}; border: 1.5px solid {$_bg}; font-size: {$fontSize}; padding: {$padding}; border-radius: {$borderRadius}; font-weight: {$fontWeight}; letter-spacing: {$letterSpacing};";
    } elseif ($designStyle === 'glass') {
        $_style = "background: color-mix(in srgb, {$_bg} 15%, transparent); color: {$_bg}; font-size: {$fontSize}; padding: {$padding}; border-radius: {$borderRadius}; font-weight: {$fontWeight}; letter-spacing: {$letterSpacing};";
    }
    ?>
    <span class="inline-flex items-center gap-1 shrink-0 whitespace-nowrap" style="<?= $_style ?>">
        <?php if (!empty($iconClass)): ?>
            <i class="<?= $e($iconClass) ?> rbs7-9b11abc3"></i>
        <?php endif; ?>
        <?= $e($prefix) ?>
    </span>
</rax:macro>