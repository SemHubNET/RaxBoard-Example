<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('settings_preferences'); $activePage = 'settings'; </rax:php>

<?php
$flashError = $flashError ?? '';
$flashSuccess = $flashSuccess ?? '';
?>

<style>
    /* Toggle Switch */
    .rax-toggle {
        position: relative;
        width: 44px;
        height: 24px;
        cursor: pointer;
    }

    .rax-toggle input {
        opacity: 0;
        width: 0;
        height: 0;
    }

    .rax-toggle .slider {
        position: absolute;
        inset: 0;
        border-radius: 12px;
        background: var(--muted);
        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    }

    .rax-toggle .slider::before {
        content: '';
        position: absolute;
        height: 18px;
        width: 18px;
        left: 3px;
        top: 3px;
        border-radius: 50%;
        background: #fff;
        transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        box-shadow: 0 1px 3px rgba(0, 0, 0, 0.15);
    }

    .rax-toggle input:checked+.slider {
        background: var(--primary);
    }

    .rax-toggle input:checked+.slider::before {
        transform: translateX(20px);
    }
</style>

<div class="flex gap-8 rbs7-b1d9891f">
    <?php $activePage = 'settings'; ?>
    <rax:include template="partials/account_sidebar" />

    <div class="flex-1 min-w-0">
        <div class="mb-6">
            <h1 class="text-2xl font-semibold mb-1 rbs7-7bb0102d"><?= $p('settings_preferences') ?>
            </h1>
            <p class="text-sm rbs7-8c2f1735"><?= $p('settings_preferences_desc') ?></p>
        </div>

        <!-- Alerts -->
        <?php if (!empty($success) || $flashSuccess): ?>
            <div class="rounded-xl p-4 mb-6 flex items-center gap-3 rbs7-9ac95e07"
               >
                <div class="w-8 h-8 rounded-full flex items-center justify-center shrink-0 rbs7-18767fcb"
                   ><i class="fas fa-check text-white rbs7-2115502d"></i>
                </div>
                <p class="text-sm font-medium rbs7-6e17958f"><?= $p('settings_saved') ?></p>
            </div>
        <?php endif; ?>
        <?php if (!empty($errors) || $flashError): ?>
            <div class="rounded-xl p-4 mb-6 flex items-center gap-3 rbs7-2a4aad68"
               >
                <div class="w-8 h-8 rounded-full flex items-center justify-center shrink-0 rbs7-8a7f54c4"
                   ><i class="fas fa-times text-white rbs7-2115502d"></i>
                </div>
                <p class="text-sm font-medium rbs7-a7ceb264">
                    <?= htmlspecialchars(is_array($errors ?? null) ? implode(', ', $errors) : ($flashError ?: '')) ?>
                </p>
            </div>
        <?php endif; ?>

        <form action="/account/settings" method="post" class="space-y-6">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

            <!-- Display Preferences -->
            <div class="rounded-xl overflow-hidden rbs7-b2d3daea"
               >
                <div class="px-6 py-4 flex items-center gap-2 rbs7-fedef8fa">
                    <i class="fas fa-desktop rbs7-287993c1"></i>
                    <h3 class="font-semibold text-sm rbs7-7bb0102d"><?= $p('settings_display') ?>
                    </h3>
                </div>

                <!-- Show Birth Year -->
                <div class="px-6 py-6 flex items-center justify-between rbs7-fedef8fa"
                   >
                    <div class="flex-1 mr-4">
                        <div class="font-medium text-sm mb-0.5 rbs7-7bb0102d">
                            <?= $p('settings_show_dob_year') ?>
                        </div>
                        <div class="text-xs rbs7-8c2f1735">
                            <?= $p('settings_show_dob_year_desc') ?>
                        </div>
                    </div>
                    <label class="rax-toggle">
                        <input type="hidden" name="show_dob_year" value="0">
                        <input type="checkbox" name="show_dob_year" value="1" <?= ($options['show_dob_year'] ?? 1) ? 'checked' : '' ?>>
                        <span class="slider"></span>
                    </label>
                </div>

                <!-- Show Signatures -->
                <div class="px-6 py-6 flex items-center justify-between rbs7-fedef8fa"
                   >
                    <div class="flex-1 mr-4">
                        <div class="font-medium text-sm mb-0.5 rbs7-7bb0102d">
                            <?= $p('settings_show_signatures') ?>
                        </div>
                        <div class="text-xs rbs7-8c2f1735">
                            <?= $p('settings_show_signatures_desc') ?>
                        </div>
                    </div>
                    <label class="rax-toggle">
                        <input type="hidden" name="content_show_signature" value="0">
                        <input type="checkbox" name="content_show_signature" value="1"
                            <?= ($options['content_show_signature'] ?? 1) ? 'checked' : '' ?>>
                        <span class="slider"></span>
                    </label>
                </div>

                <!-- Email on Conversation -->
                <div class="px-6 py-6 flex items-center justify-between">
                    <div class="flex-1 mr-4">
                        <div class="font-medium text-sm mb-0.5 rbs7-7bb0102d">
                            <?= $p('settings_email_conversation') ?>
                        </div>
                        <div class="text-xs rbs7-8c2f1735">
                            <?= $p('settings_email_conversation_desc') ?>
                        </div>
                    </div>
                    <label class="rax-toggle">
                        <input type="hidden" name="email_on_conversation" value="0">
                        <input type="checkbox" name="email_on_conversation" value="1"
                            <?= ($options['email_on_conversation'] ?? 1) ? 'checked' : '' ?>>
                        <span class="slider"></span>
                    </label>
                </div>

                <!-- Forum Layout Preference -->
                <div class="px-6 py-6 flex items-center justify-between">
                    <div class="flex-1 mr-4">
                        <div class="font-medium text-sm mb-0.5 rbs7-7bb0102d">
                            <?= $p('account_forum_layout') ?>
                        </div>
                        <div class="text-xs rbs7-8c2f1735">
                            <?= $p('account_forum_layout_desc') ?>
                        </div>
                    </div>
                    <select name="forum_layout_preference"
                        class="rounded-lg px-3 h-9 text-sm outline-none transition-all rbs7-bdd48445"
                       
                        onfocus="this.style.borderColor='var(--primary)'"
                        onblur="this.style.borderColor='var(--border)'">
                        <?php $flp = $options['forum_layout_preference'] ?? 'default'; ?>
                        <option value="default" <?= $flp === 'default' ? 'selected' : '' ?>>
                            <?= $p('account_layout_default') ?> — <?= $p('account_layout_default_desc') ?></option>
                        <option value="classic" <?= $flp === 'classic' ? 'selected' : '' ?>>
                            <?= $p('account_layout_classic') ?> — <?= $p('account_layout_classic_desc') ?></option>
                        <option value="discuss" <?= $flp === 'discuss' ? 'selected' : '' ?>>
                            <?= $p('account_layout_discuss') ?> — <?= $p('account_layout_discuss_desc') ?></option>
                    </select>
                </div>
            </div>

            <!-- Privacy Settings -->
            <div class="rounded-xl overflow-hidden rbs7-b2d3daea"
               >
                <div class="px-6 py-4 flex items-center gap-2 rbs7-fedef8fa">
                    <i class="fas fa-user-shield rbs7-287993c1"></i>
                    <h3 class="font-semibold text-sm rbs7-7bb0102d">
                        <?= $p('settings_privacy_section') ?>
                    </h3>
                </div>

                <!-- Profile Visibility -->
                <div class="px-6 py-6 flex items-center justify-between rbs7-fedef8fa"
                   >
                    <div class="flex-1 mr-4">
                        <div class="font-medium text-sm mb-0.5 rbs7-7bb0102d">
                            <?= $p('settings_view_profile') ?>
                        </div>
                        <div class="text-xs rbs7-8c2f1735">
                            <?= $p('settings_view_profile_desc') ?>
                        </div>
                    </div>
                    <select name="allow_view_profile" class="rounded-lg px-3 h-9 text-sm outline-none transition-all rbs7-bdd48445"
                       
                        onfocus="this.style.borderColor='var(--primary)'"
                        onblur="this.style.borderColor='var(--border)'">
                        <?php $vp = $privacy['allow_view_profile'] ?? 'everyone'; ?>
                        <option value="everyone" <?= $vp === 'everyone' ? 'selected' : '' ?>><?= $p('settings_everyone') ?>
                        </option>
                        <option value="members" <?= $vp === 'members' ? 'selected' : '' ?>>
                            <?= $p('settings_members_only') ?>
                        </option>
                        <option value="followed" <?= $vp === 'followed' ? 'selected' : '' ?>>
                            <?= $p('settings_followed_only') ?>
                        </option>
                        <option value="none" <?= $vp === 'none' ? 'selected' : '' ?>><?= $p('settings_nobody') ?></option>
                    </select>
                </div>

                <!-- Who Can PM -->
                <div class="px-6 py-6 flex items-center justify-between">
                    <div class="flex-1 mr-4">
                        <div class="font-medium text-sm mb-0.5 rbs7-7bb0102d">
                            <?= $p('settings_allow_pm') ?>
                        </div>
                        <div class="text-xs rbs7-8c2f1735"><?= $p('settings_allow_pm_desc') ?>
                        </div>
                    </div>
                    <select name="allow_send_pm" class="rounded-lg px-3 h-9 text-sm outline-none transition-all rbs7-bdd48445"
                       
                        onfocus="this.style.borderColor='var(--primary)'"
                        onblur="this.style.borderColor='var(--border)'">
                        <?php $pm = $privacy['allow_send_pm'] ?? 'members'; ?>
                        <option value="members" <?= $pm === 'members' ? 'selected' : '' ?>><?= $p('settings_members') ?>
                        </option>
                        <option value="followed" <?= $pm === 'followed' ? 'selected' : '' ?>>
                            <?= $p('settings_followed_only') ?>
                        </option>
                        <option value="none" <?= $pm === 'none' ? 'selected' : '' ?>><?= $p('settings_nobody') ?></option>
                    </select>
                </div>
            </div>

            <!-- Save Button -->
            <div class="flex justify-end">
                <button type="submit" class="btn btn-primary px-6">
                    <i class="fas fa-save mr-1.5"></i> <?= $p('settings_save') ?>
                </button>
            </div>
        </form>
    </div>
</div>