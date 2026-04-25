<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_user_edit_title'); $adminPage = 'users'; </rax:php>

<?php
$isNew = $isNew ?? false;
$tab = $tab ?? 'essentials';
$profile = $profile ?? [];
$saved = isset($_GET['saved']);
$passwordReset = isset($_GET['password_reset']);
$tfaDisabled = isset($_GET['tfa_disabled']);
$avatarRemoved = isset($_GET['avatar_removed']);
?>

<!-- Header -->
<div class="flex items-center justify-between mb-6">
    <div>
        <h2 class="text-lg font-bold">
            <?php if ($isNew): ?>
                <?= $p('admin_user_create') ?>
            <?php else: ?>
                <?= $p('admin_user_edit') ?>: <?= $e($user->username ?? '') ?>
            <?php endif; ?>
        </h2>
        <?php if (!$isNew && $user): ?>
        <p class="text-dim text-xs mt-1">ID: <?= $user->id ?> · <?= $p('admin_user_registered') ?>: <?= date('d.m.Y', strtotime($user->registerDate)) ?></p>
        <?php endif; ?>
    </div>
    <a href="/admin/users" class="btn btn-outline btn-sm"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_back') ?></a>
</div>

<!-- Success Messages -->
<?php if ($saved): ?>
<div class="alert alert-success mb-4"><i class="fas fa-check-circle mr-2"></i> <?= $p('admin_user_saved') ?></div>
<?php endif; ?>
<?php if ($passwordReset): ?>
<div class="alert alert-success mb-4"><i class="fas fa-key mr-2"></i> <?= $p('admin_user_password_reset_ok') ?></div>
<?php endif; ?>
<?php if ($tfaDisabled): ?>
<div class="alert alert-warning mb-4"><i class="fas fa-shield-halved mr-2"></i> <?= $p('admin_user_tfa_disabled') ?></div>
<?php endif; ?>

<!-- Errors -->
<?php if (!empty($errors)): ?>
<div class="alert alert-danger mb-4">
    <i class="fas fa-exclamation-triangle mr-2"></i>
    <?php foreach ($errors as $field => $msg): ?>
    <div><?= $e($msg) ?></div>
    <?php endforeach; ?>
</div>
<?php endif; ?>

<!-- Tabs -->
<div class="flex gap-1 mb-6 border-b border-[var(--color-border-dark)]">
    <?php
    $tabs = [
        'essentials' => ['icon' => 'fa-user', 'label' => $p('admin_user_tab_essentials')],
        'profile' => ['icon' => 'fa-id-card', 'label' => $p('admin_user_tab_profile')],
        'groups' => ['icon' => 'fa-users', 'label' => $p('admin_user_tab_groups')],
        'security' => ['icon' => 'fa-shield-halved', 'label' => $p('admin_user_tab_security')],
    ];
    foreach ($tabs as $key => $t): ?>
    <a href="?tab=<?= $key ?>"
       class="px-4 py-2.5 text-xs font-medium transition-colors border-b-2 -mb-px
              <?= $tab === $key ? 'border-indigo-500 text-indigo-400' : 'border-transparent text-dim hover:text-[var(--color-text-primary)]' ?>">
        <i class="fas <?= $t['icon'] ?> mr-1"></i> <?= $t['label'] ?>
    </a>
    <?php endforeach; ?>
</div>

<form action="/admin/users/<?= $isNew ? 'store' : ($user->id . '/save') ?>" method="POST" autocomplete="off" class="space-y-6">
    <input type="hidden" name="_csrf_token" value="<?= $csrf_token ?? '' ?>">
    <input type="hidden" name="_tab" value="<?= $e($tab ?? 'essentials') ?>">

    <!-- Essentials Tab -->
    <?php if ($tab === 'essentials'): ?>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-6 space-y-4">
        <h3 class="text-sm font-bold text-indigo-400 mb-4"><i class="fas fa-user mr-2"></i><?= $p('admin_user_tab_essentials') ?></h3>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
                <label class="form-label"><?= $p('admin_user_username') ?></label>
                <input type="text" name="username" class="form-control" value="<?= $e($user->username ?? '') ?>" required>
            </div>
            <div>
                <label class="form-label"><?= $p('admin_user_email') ?></label>
                <input type="email" name="email" class="form-control" value="<?= $e($user->email ?? '') ?>" required>
            </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
                <label class="form-label"><?= $p('admin_user_password') ?> <?= $isNew ? '' : '(' . $p('admin_user_password_hint') . ')' ?></label>
                <div class="relative" x-data="{ show: false }">
                    <input :type="show ? 'text' : 'password'" name="password" class="form-control pr-10"
                        autocomplete="off" placeholder="<?= $isNew ? '' : '••••••••' ?>" <?= $isNew ? 'required' : '' ?>>
                    <button type="button" @click="show = !show"
                        class="absolute right-2 top-1/2 -translate-y-1/2 text-dim hover:text-white text-xs">
                        <i class="fas" :class="show ? 'fa-eye-slash' : 'fa-eye'"></i>
                    </button>
                </div>
            </div>
            <div>
                <label class="form-label"><?= $p('admin_user_state') ?></label>
                <select name="user_state" class="form-control">
                    <rax:foreach loop="['valid', 'email_confirm', 'moderated', 'rejected', 'disabled'] as $state">
                    <option value="<?= $state ?>" <?= ($user->userState ?? '') === $state ? 'selected' : '' ?>><?= $p('admin_user_state_' . $state) ?></option>
                    </rax:foreach>
                </select>
            </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
                <label class="form-label"><?= $p('admin_user_custom_title') ?></label>
                <input type="text" name="custom_title" class="form-control" value="<?= $e($user->customTitle ?? '') ?>">
            </div>
            <div>
                <label class="form-label"><?= $p('admin_user_timezone') ?></label>
                <select name="timezone" class="form-control">
                    <?php $currentTz = $user->timezone ?? 'Europe/Istanbul'; ?>
                    <?php foreach (timezone_identifiers_list() as $tz): ?>
                        <option value="<?= $e($tz) ?>" <?= $tz === $currentTz ? 'selected' : '' ?>><?= $e($tz) ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
        </div>

        <div class="flex items-center gap-6 pt-2">
            <label class="flex items-center gap-2 text-sm">
                <input type="hidden" name="is_staff" value="0">
                <input type="checkbox" name="is_staff" value="1" <?= ($user->isStaffFlag ?? false) ? 'checked' : '' ?> class="form-checkbox">
                <?= $p('admin_user_is_staff') ?>
            </label>
            <label class="flex items-center gap-2 text-sm">
                <input type="hidden" name="is_banned" value="0">
                <input type="checkbox" name="is_banned" value="1" <?= ($user->isBanned ?? false) ? 'checked' : '' ?> class="form-checkbox">
                <?= $p('admin_user_is_banned') ?>
            </label>
        </div>

        <?php if (!$isNew && $user): ?>
        <!-- Admin Actions -->
        <div class="border-t border-[var(--color-border-dark)] pt-4 mt-4 space-y-3">
            <h4 class="text-xs font-bold text-dim uppercase tracking-wider"><?= $p('admin_user_admin_actions') ?></h4>
            <div class="flex flex-wrap gap-2">
                <a href="/admin/users/<?= $user->id ?>/ip" class="btn btn-outline btn-sm"><i class="fas fa-network-wired mr-1"></i> <?= $p('admin_user_ip_log') ?></a>
                <a href="/admin/users/<?= $user->id ?>/changelog" class="btn btn-outline btn-sm"><i class="fas fa-history mr-1"></i> <?= $p('admin_user_changelog') ?></a>
                <a href="/admin/users/<?= $user->id ?>/delete" class="btn btn-outline btn-sm text-red-400 border-red-400/20 hover:bg-red-500/10"><i class="fas fa-trash mr-1"></i> <?= $p('admin_user_delete') ?></a>
            </div>
        </div>
        <?php endif; ?>
    </div>
    <?php endif; ?>

    <!-- Profile Tab -->
    <?php if ($tab === 'profile'): ?>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-6 space-y-4">
        <h3 class="text-sm font-bold text-indigo-400 mb-4"><i class="fas fa-id-card mr-2"></i><?= $p('admin_user_tab_profile') ?></h3>

        <!-- Avatar -->
        <?php if (!$isNew && $user): ?>
        <?php
        $avatarUploaded = isset($_GET['avatar_uploaded']);
        $avatarError = isset($_GET['avatar_error']);
        ?>
        <?php if ($avatarUploaded): ?>
        <div class="alert alert-success mb-3"><i class="fas fa-check-circle mr-2"></i><?= $p('avatar_uploaded') ?></div>
        <?php endif; ?>
        <?php if ($avatarError): ?>
        <div class="alert alert-danger mb-3"><i class="fas fa-exclamation-triangle mr-2"></i><?= $p('avatar_upload_hint') ?></div>
        <?php endif; ?>

        <div class="flex items-start gap-4 pb-4 border-b border-[var(--color-border-dark)]">
            <div class="w-20 h-20 rounded-xl bg-[var(--color-surface)] flex items-center justify-center text-3xl font-bold text-indigo-400 overflow-hidden shrink-0">
                <?php if ($user->hasAvatar()): ?>
                <img src="<?= $user->avatarUrl ?>" class="w-20 h-20 rounded-xl object-cover" alt="Avatar">
                <?php else: ?>
                <?= strtoupper(substr($user->username, 0, 1)) ?>
                <?php endif; ?>
            </div>
            <div class="space-y-2 flex-1">
                <p class="text-sm font-medium"><?= $p('admin_user_avatar') ?></p>

                <!-- Upload Form -->
                <form action="/admin/users/<?= $user->id ?>/avatar/upload" method="POST" enctype="multipart/form-data" class="flex items-center gap-2">
                    <input type="hidden" name="_csrf_token" value="<?= $csrf_token ?? '' ?>">
                    <input type="file" name="avatar" accept="image/jpeg,image/png,image/gif,image/webp"
                           class="text-xs file:mr-2 file:py-1 file:px-3 file:rounded-lg file:border-0 file:text-xs file:font-medium file:bg-indigo-500/10 file:text-indigo-400 hover:file:bg-indigo-500/20">
                    <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-upload mr-1"></i><?= $p('avatar_upload') ?></button>
                </form>
                <p class="text-xs text-dim"><?= $p('avatar_upload_hint') ?></p>

                <!-- Remove -->
                <?php if ($user->hasAvatar()): ?>
                <form action="/admin/users/<?= $user->id ?>/avatar/remove" method="POST" class="inline">
                    <input type="hidden" name="_csrf_token" value="<?= $csrf_token ?? '' ?>">
                    <button type="submit" class="text-xs text-red-400 hover:underline"><i class="fas fa-trash mr-1"></i><?= $p('avatar_remove') ?></button>
                </form>
                <?php endif; ?>
            </div>
        </div>
        <?php endif; ?>

        <?php
        $dobValue = '';
        if (!empty($profile['dob_year']) && !empty($profile['dob_month']) && !empty($profile['dob_day'])) {
            $dobValue = sprintf('%04d-%02d-%02d', $profile['dob_year'], $profile['dob_month'], $profile['dob_day']);
        }
        ?>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
                <label class="form-label"><?= $p('admin_user_location') ?></label>
                <input type="text" name="location" class="form-control" value="<?= $e($profile['location'] ?? '') ?>">
            </div>
            <div>
                <label class="form-label"><?= $p('admin_user_website') ?></label>
                <input type="url" name="website" class="form-control" value="<?= $e($profile['website'] ?? '') ?>">
            </div>
        </div>

        <div>
            <label class="form-label"><?= $p('admin_user_about') ?></label>
            <textarea name="about" class="form-control" rows="4"><?= $e($profile['about'] ?? '') ?></textarea>
        </div>

        <div>
            <label class="form-label"><?= $p('admin_user_signature') ?></label>
            <textarea name="signature" class="form-control" rows="3"><?= $e($profile['signature'] ?? '') ?></textarea>
        </div>

        <div>
            <label class="form-label"><?= $p('admin_user_dob') ?></label>
            <input type="date" name="dob" class="form-control w-48" value="<?= $e($dobValue) ?>">
        </div>
    </div>
    <?php endif; ?>

    <!-- Groups Tab -->
    <?php if ($tab === 'groups'): ?>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-6 space-y-4">
        <h3 class="text-sm font-bold text-indigo-400 mb-4"><i class="fas fa-users mr-2"></i><?= $p('admin_user_tab_groups') ?></h3>

        <div>
            <label class="form-label"><?= $p('admin_user_primary_group') ?></label>
            <select name="primary_group_id" class="form-control">
                <?php foreach ($groups as $g): ?>
                <option value="<?= $g->id ?>" <?= ($user->primaryGroupId ?? 2) === $g->id ? 'selected' : '' ?>><?= $e($g->title) ?></option>
                <?php endforeach; ?>
            </select>
        </div>

        <div>
            <label class="form-label"><?= $p('admin_user_secondary_groups') ?></label>
            <input type="hidden" name="secondary_group_ids[]" value="">
            <div class="space-y-1 max-h-48 overflow-y-auto bg-[var(--color-dark-elevated,rgba(255,255,255,0.04))] rounded-lg p-3 border border-[var(--color-border-dark)]">
                <?php
                $secondaryIds = $user->secondaryGroupIds ?? [];
                foreach ($groups as $g): ?>
                <label class="flex items-center gap-2 text-sm py-1 hover:bg-[rgba(99,102,241,0.05)] px-2 rounded">
                    <input type="checkbox" name="secondary_group_ids[]" value="<?= $g->id ?>"
                           <?= in_array($g->id, $secondaryIds) ? 'checked' : '' ?> class="form-checkbox">
                    <?= $e($g->title) ?>
                </label>
                <?php endforeach; ?>
            </div>
        </div>
    </div>
    <?php endif; ?>

    <!-- Security Tab -->
    <?php if ($tab === 'security'): ?>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-6 space-y-4">
        <h3 class="text-sm font-bold text-indigo-400 mb-4"><i class="fas fa-shield-halved mr-2"></i><?= $p('admin_user_tab_security') ?></h3>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
                <label class="form-label"><?= $p('admin_user_security_lock') ?></label>
                <select name="security_lock" class="form-control">
                    <option value="" <?= ($user->securityLock ?? '') === '' ? 'selected' : '' ?>><?= $p('admin_user_lock_none') ?></option>
                    <option value="change" <?= ($user->securityLock ?? '') === 'change' ? 'selected' : '' ?>><?= $p('admin_user_lock_change') ?></option>
                    <option value="reset" <?= ($user->securityLock ?? '') === 'reset' ? 'selected' : '' ?>><?= $p('admin_user_lock_reset') ?></option>
                </select>
            </div>
            <div class="flex items-end">
                <label class="flex items-center gap-2 text-sm mb-2">
                    <input type="hidden" name="is_discouraged" value="0">
                    <input type="checkbox" name="is_discouraged" value="1" <?= ($user->isDiscouraged ?? false) ? 'checked' : '' ?> class="form-checkbox">
                    <?= $p('admin_user_is_discouraged') ?>
                </label>
            </div>
        </div>

        <?php if (!$isNew && $user): ?>
        <!-- 2FA Status -->
        <div class="border-t border-[var(--color-border-dark)] pt-4">
            <h4 class="text-xs font-bold text-dim uppercase tracking-wider mb-3"><?= $p('admin_user_2fa_status') ?></h4>
            <div class="flex items-center gap-3">
                <span class="badge <?= ($user->securityLock ?? '') !== '' ? 'badge-warning' : 'badge-success' ?> text-xs">
                    <i class="fas fa-<?= ($user->securityLock ?? '') !== '' ? 'lock' : 'lock-open' ?> mr-1"></i>
                    <?= ($user->securityLock ?? '') !== '' ? $p('admin_user_locked') : $p('admin_user_unlocked') ?>
                </span>
                <form action="/admin/users/<?= $user->id ?>/disable-tfa" method="POST" class="inline">
                    <input type="hidden" name="_csrf_token" value="<?= $csrf_token ?? '' ?>">
                    <button type="submit" class="btn btn-outline btn-sm text-orange-400 border-orange-400/20"
                            onclick="event.preventDefault();raxConfirm('<?= $p('admin_user_tfa_confirm') ?>').then(function(ok){if(ok)this.closest('form').submit()}.bind(this))">
                        <i class="fas fa-shield mr-1"></i> <?= $p('admin_user_disable_2fa') ?>
                    </button>
                </form>
            </div>
        </div>
        <?php endif; ?>
    </div>
    <?php endif; ?>

    <!-- Submit -->
    <div class="flex justify-end gap-3">
        <a href="/admin/users" class="btn btn-outline"><?= $p('admin_cancel') ?></a>
        <button type="submit" class="btn btn-primary"><i class="fas fa-save mr-1"></i> <?= $p('admin_save') ?></button>
    </div>
</form>


