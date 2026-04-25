<?php
/**
 * User Identity Macros
 *
 * Reusable macros for rendering user avatars, usernames, and badges.
 * Uses global helpers: $avatar(), $bannedUsername(), $renderBadges(),
 * $getUsernameCss(), $isUserBanned()
 *
 * Macros:
 *   user_avatar — renders avatar with online indicator
 *   user_name   — renders username with css styling and ban state
 *   user_badges — renders user group banners/badges
 */
?>

<rax:macro name="user_avatar" arg-username="!" arg-userId="" arg-avatarUrl="" arg-size="md" arg-extraClass=""
    arg-isOnline="" arg-extraStyle="">
    <?php
    // Size → CSS class mapping
    $__sizeMap = [
        'xs' => 'w-6 h-6',
        'sm' => 'w-8 h-8',
        'md' => 'w-10 h-10',
        'lg' => 'w-14 h-14',
        'xl' => 'w-20 h-20',
        '2xl' => 'w-28 h-28',
    ];
    $__sizeClass = $__sizeMap[$size] ?? $__sizeMap['md'];
    $__class = trim($__sizeClass . ' ' . ($extraClass ?? ''));
    $__uid = (int) ($userId ?? 0);
    $__isBanned = is_callable($isUserBanned ?? null) ? $isUserBanned($__uid) : false;
    $__isOnlineBool = null;
    if ($isOnline === 'true' || $isOnline === true) {
        $__isOnlineBool = true;
    } elseif ($isOnline === 'false' || $isOnline === false) {
        $__isOnlineBool = false;
    }
    echo $avatar($username ?? '?', $avatarUrl ?? '', $__class, $__uid, '', $extraStyle ?? '', $__isBanned, $__isOnlineBool);
    ?>
</rax:macro>

<rax:macro name="user_name" arg-username="!" arg-userId="" arg-extraClass="">
    <?php
    $__uid = (int) ($userId ?? 0);
    $__isBanned = is_callable($isUserBanned ?? null) ? $isUserBanned($__uid) : false;
    $__css = is_callable($getUsernameCss ?? null) ? $getUsernameCss($__uid) : '';
    echo $bannedUsername($username ?? 'Unknown', $__isBanned, $extraClass ?? '', $__css);
    ?>
</rax:macro>

<rax:macro name="user_badges" arg-bannersJson="[]" arg-userId="" arg-layout="inline">
    <?php
    $__uid = (int) ($userId ?? 0);
    $__isBanned = is_callable($isUserBanned ?? null) ? $isUserBanned($__uid) : false;
    $__banners = is_string($bannersJson) ? json_decode($bannersJson, true) : (is_array($bannersJson) ? $bannersJson : []);
    if (!is_array($__banners)) {
        $__banners = [];
    }
    echo $renderBadges($__banners, $layout ?? 'inline', $__isBanned);
    ?>
</rax:macro>