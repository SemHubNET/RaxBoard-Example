<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('notification_preferences_title'); $activePage = 'notifications'; </rax:php>

<?php
$flashSaved = $saved ?? false;
$typeLabels = [
    'post_reply' => ['label' => $p('notif_post_reply'), 'desc' => $p('notif_post_reply_desc'), 'icon' => 'fas fa-reply'],
    'post_quote' => ['label' => $p('notif_post_quote'), 'desc' => $p('notif_post_quote_desc'), 'icon' => 'fas fa-quote-right'],
    'mention' => ['label' => $p('notif_mention'), 'desc' => $p('notif_mention_desc'), 'icon' => 'fas fa-at'],
    'reaction' => ['label' => $p('notif_reaction'), 'desc' => $p('notif_reaction_desc'), 'icon' => 'fas fa-heart'],
    'follow' => ['label' => $p('notif_follow'), 'desc' => $p('notif_follow_desc'), 'icon' => 'fas fa-user-plus'],
    'conversation' => ['label' => $p('notif_conversation'), 'desc' => $p('notif_conversation_desc'), 'icon' => 'fas fa-envelope'],
    'conversation_reply' => ['label' => $p('notif_conversation_reply'), 'desc' => $p('notif_conversation_reply_desc'), 'icon' => 'fas fa-comments'],
    'trophy' => ['label' => $p('notif_trophy'), 'desc' => $p('notif_trophy_desc'), 'icon' => 'fas fa-trophy'],
    'warning' => ['label' => $p('notif_warning'), 'desc' => $p('notif_warning_desc'), 'icon' => 'fas fa-exclamation-triangle'],
    'report' => ['label' => $p('notif_report'), 'desc' => $p('notif_report_desc'), 'icon' => 'fas fa-flag'],
];
?>

<style>
    .rax-check {
        width: 20px;
        height: 20px;
        accent-color: var(--primary);
        cursor: pointer;
        border-radius: 4px;
    }

    .notif-row {
        transition: background 0.15s;
    }

    .notif-row:hover {
        background: var(--muted) !important;
    }
</style>

<div class="flex gap-8 rbs7-b1d9891f">
    <?php $activePage = 'notifications'; ?>
    <rax:include template="partials/account_sidebar" />

    <div class="flex-1 min-w-0">
        <div class="mb-6">
            <h1 class="text-2xl font-semibold mb-1 rbs7-7bb0102d">
                <?= $p('notification_preferences_title') ?>
            </h1>
            <p class="text-sm rbs7-8c2f1735"><?= $p('notification_preferences_desc') ?></p>
        </div>

        <!-- Saved -->
        <?php if ($flashSaved): ?>
            <div class="rounded-xl p-4 mb-6 flex items-center gap-3 rbs7-9ac95e07"
               >
                <div class="w-8 h-8 rounded-full flex items-center justify-center shrink-0 rbs7-18767fcb"
                   ><i class="fas fa-check text-white rbs7-2115502d"></i>
                </div>
                <p class="text-sm font-medium rbs7-6e17958f"><?= $p('notification_preferences_saved') ?>
                </p>
            </div>
        <?php endif; ?>

        <form action="/account/notification-preferences" method="post">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

            <div class="rounded-xl overflow-hidden rbs7-b2d3daea"
               >
                <!-- Table Header -->
                <div class="grid gap-4 px-6 py-3 rbs7-6b93fee9"
                   >
                    <span class="text-xs font-semibold uppercase tracking-wider rbs7-8c2f1735"
                       ><?= $p('notification_event') ?></span>
                    <span class="text-xs font-semibold uppercase tracking-wider text-center rbs7-8c2f1735"
                       ><?= $p('notification_alert') ?></span>
                    <span class="text-xs font-semibold uppercase tracking-wider text-center rbs7-8c2f1735"
                       ><?= $p('notification_email_label') ?></span>
                    <span class="text-xs font-semibold uppercase tracking-wider text-center rbs7-8c2f1735"
                       ><?= $p('notification_push') ?></span>
                </div>

                <!-- Notification Rows -->
                <?php foreach (($preferences ?? []) as $type => $channels):
                    $info = $typeLabels[$type] ?? ['label' => ucfirst(str_replace('_', ' ', $type)), 'desc' => '', 'icon' => 'fas fa-bell'];
                    ?>
                    <div class="notif-row grid gap-4 px-6 py-4 items-center rbs7-a370f7f8"
                       >
                        <div class="flex items-center gap-3">
                            <div class="w-8 h-8 rounded-lg flex items-center justify-center shrink-0 rbs7-9d8bb9e0"
                               >
                                <i class="<?= $info['icon'] ?> rbs7-98d9620e"></i>
                            </div>
                            <div>
                                <div class="font-medium text-sm rbs7-7bb0102d"><?= $info['label'] ?>
                                </div>
                                <?php if (!empty($info['desc'])): ?>
                                    <div class="text-xs mt-0.5 rbs7-8c2f1735"><?= $info['desc'] ?>
                                    </div>
                                <?php endif; ?>
                            </div>
                        </div>
                        <div class="text-center">
                            <input type="checkbox" name="pref_<?= htmlspecialchars($type) ?>_alert" value="1"
                                <?= ($channels['alert'] ?? false) ? 'checked' : '' ?> class="rax-check">
                        </div>
                        <div class="text-center">
                            <input type="checkbox" name="pref_<?= htmlspecialchars($type) ?>_email" value="1"
                                <?= ($channels['email'] ?? false) ? 'checked' : '' ?> class="rax-check">
                        </div>
                        <div class="text-center">
                            <input type="checkbox" name="pref_<?= htmlspecialchars($type) ?>_push" value="1"
                                <?= ($channels['push'] ?? false) ? 'checked' : '' ?> class="rax-check">
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>

            <div class="flex justify-end mt-6">
                <button type="submit" class="btn btn-primary px-6">
                    <i class="fas fa-save mr-1.5"></i> <?= $p('settings_save') ?>
                </button>
            </div>
        </form>
    </div>
</div>