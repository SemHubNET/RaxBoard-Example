<rax:extends template="admin/layout" />

<rax:php>
$pageTitle = ($isEdit ? $p('admin_notice_edit') : $p('admin_notice_add'));
$adminPage = 'notices';
</rax:php>

<?php if (!empty($error)): ?>
<div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i> <?= htmlspecialchars($error) ?></div>
<?php endif; ?>

<div class="flex items-center gap-3 mb-5">
    <a href="/admin/notices" class="w-8 h-8 rounded-lg bg-white/5 hover:bg-white/10 flex items-center justify-center text-dim hover:text-white transition-all">
        <i class="fas fa-arrow-left text-xs"></i>
    </a>
    <div>
        <h2 class="text-base font-bold text-white flex items-center gap-2">
            <i class="fas fa-bullhorn text-indigo-400 text-sm"></i>
            <?= $isEdit ? $p('admin_notice_edit') : $p('admin_notice_add') ?>
        </h2>
        <?php if ($isEdit && isset($notice)): ?>
        <p class="text-[0.65rem] text-dim">#<?= (int) $notice['id'] ?> — <?= htmlspecialchars($notice['title'] ?? '') ?></p>
        <?php endif; ?>
    </div>
</div>

<form method="POST" action="/admin/notices/save">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
    <?php if ($isEdit): ?>
        <input type="hidden" name="id" value="<?= (int) $notice['id'] ?>">
    <?php endif; ?>

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-5">
        <!-- Left: Main Content -->
        <div class="lg:col-span-2 space-y-5">
            <!-- Title & Message -->
            <div class="card p-5">
                <h3 class="text-sm font-bold mb-4"><i class="fas fa-edit text-[var(--color-primary-400)] mr-1"></i> <?= $p('admin_notice_section_content') ?></h3>
                <div class="space-y-4">
                    <div>
                        <label class="form-label"><?= $p('admin_notice_field_title') ?> <span class="text-red-400">*</span></label>
                        <input type="text" name="title" class="form-control" required maxlength="200"
                            value="<?= htmlspecialchars($notice['title'] ?? '') ?>" placeholder="e.g. Scheduled Maintenance">
                    </div>
                    <div>
                        <label class="form-label"><?= $p('admin_notice_field_message') ?> <span class="text-red-400">*</span></label>
                        <textarea name="message" rows="6" class="form-control" required
                            placeholder="<?= $p('admin_notice_content_placeholder') ?? 'Notice content — HTML allowed' ?>"><?= htmlspecialchars($notice['message'] ?? '') ?></textarea>
                        <p class="text-[0.6rem] text-dim mt-1"><?= $p('admin_notice_field_message_help') ?></p>
                    </div>
                </div>
            </div>

            <!-- Notice Preview -->
            <div class="card p-5">
                <h3 class="text-sm font-bold mb-3"><i class="fas fa-eye text-amber-400 mr-1"></i> <?= $p('admin_notice_preview') ?></h3>
                <div id="noticePreviewArea" class="rounded-lg p-4 text-sm rbs7-9844345b">
                    <div class="flex items-start gap-2">
                        <i class="fas fa-bullhorn text-[var(--color-primary-400)] mt-0.5"></i>
                        <div>
                            <strong id="previewTitle" class="text-sm"><?= htmlspecialchars($notice['title'] ?? 'Notice Title') ?></strong>
                            <div id="previewMessage" class="text-xs mt-1 opacity-80"><?= htmlspecialchars(strip_tags($notice['message'] ?? 'Your notice message will appear here...')) ?></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right: Settings -->
        <div class="space-y-5">
            <!-- Type & Style -->
            <div class="card p-5">
                <h3 class="text-sm font-bold mb-4"><i class="fas fa-palette text-purple-400 mr-1"></i> <?= $p('admin_notice_section_style') ?></h3>
                <div class="space-y-4">
                    <div>
                        <label class="form-label"><?= $p('admin_notice_field_type') ?></label>
                        <div class="grid grid-cols-2 gap-2" id="typeSelector">
                            <?php
                            $types = [
                                'block' => ['icon' => 'fa-square', 'color' => 'indigo'],
                                'scrolling' => ['icon' => 'fa-bars-staggered', 'color' => 'cyan'],
                                'floating' => ['icon' => 'fa-window-restore', 'color' => 'amber'],
                            ];
                            $selectedType = $notice['notice_type'] ?? 'block';
                            foreach ($types as $tKey => $tMeta):
                            ?>
                        <label class="flex items-center gap-2 px-3 py-2 rounded-lg cursor-pointer border transition-all
                                <?= $selectedType === $tKey ? 'border-' . $tMeta['color'] . '-400/50 bg-' . $tMeta['color'] . '-500/10' : 'border-[var(--color-border-dark)] hover:border-white/20' ?>"
                                data-color="<?= $tMeta['color'] ?>">
                                <input type="radio" name="notice_type" value="<?= $tKey ?>" <?= $selectedType === $tKey ? 'checked' : '' ?> class="hidden">
                                <i class="fas <?= $tMeta['icon'] ?> text-<?= $tMeta['color'] ?>-400 text-xs"></i>
                                <span class="text-xs font-medium"><?= $p("admin_notice_type_{$tKey}") ?></span>
                            </label>
                            <?php endforeach; ?>
                        </div>
                    </div>
                    <div>
                        <label class="form-label"><?= $p('admin_notice_field_css') ?></label>
                        <input type="text" name="css_class" class="form-control text-xs"
                            value="<?= htmlspecialchars($notice['css_class'] ?? '') ?>" placeholder="e.g. notice-warning">
                    </div>
                    <div>
                        <label class="form-label"><?= $p('admin_notice_field_color') ?></label>
                        <p class="text-[0.6rem] text-dim mb-2"><?= $p('admin_notice_field_color_help') ?></p>
                        <?php
                        $colors = [
                            '' => ['hex' => '#6366f1', 'label' => 'admin_notice_color_default'],
                            'blue' => ['hex' => '#3b82f6', 'label' => 'admin_notice_color_blue'],
                            'green' => ['hex' => '#22c55e', 'label' => 'admin_notice_color_green'],
                            'amber' => ['hex' => '#f59e0b', 'label' => 'admin_notice_color_amber'],
                            'red' => ['hex' => '#ef4444', 'label' => 'admin_notice_color_red'],
                            'purple' => ['hex' => '#a855f7', 'label' => 'admin_notice_color_purple'],
                            'cyan' => ['hex' => '#06b6d4', 'label' => 'admin_notice_color_cyan'],
                        ];
                        $selectedColor = $notice['notice_color'] ?? '';
                        $isCustom = ($selectedColor !== '' && !array_key_exists($selectedColor, $colors));
                        ?>
                        <!-- Hidden input that stores the actual value -->
                        <input type="hidden" name="notice_color" id="noticeColorValue" value="<?= htmlspecialchars($selectedColor) ?>">
                        <div class="flex flex-wrap gap-2 items-center" id="colorSelector">
                            <?php foreach ($colors as $cKey => $cMeta): ?>
                            <button type="button" data-color-key="<?= htmlspecialchars($cKey) ?>"
                                class="color-swatch flex items-center gap-1.5 px-2 py-1.5 rounded-lg cursor-pointer transition-all text-xs"
                                style="border: 1px solid <?= (!$isCustom && $selectedColor === $cKey) ? 'rgba(255,255,255,0.3)' : 'var(--color-border-dark)' ?>; background: <?= (!$isCustom && $selectedColor === $cKey) ? 'rgba(255,255,255,0.1)' : 'transparent' ?>;">
                                <span class="w-3.5 h-3.5 rounded-full inline-block" style="background: <?= $cMeta['hex'] ?>; box-shadow: 0 0 0 1px rgba(255,255,255,0.1);"></span>
                                <span class="font-medium"><?= $p($cMeta['label']) ?></span>
                            </button>
                            <?php endforeach; ?>
                            <!-- Custom color picker -->
                            <div class="color-swatch flex items-center gap-1.5 px-2 py-1.5 rounded-lg transition-all text-xs cursor-pointer"
                                id="customColorWrap"
                                style="border: 1px solid <?= $isCustom ? 'rgba(255,255,255,0.3)' : 'var(--color-border-dark)' ?>; background: <?= $isCustom ? 'rgba(255,255,255,0.1)' : 'transparent' ?>;"
                                onclick="document.getElementById('customColorPicker').click();">
                                <input class="rbs7-d7175599" type="color" id="customColorPicker"
                                    value="<?= $isCustom ? htmlspecialchars($selectedColor) : '#6366f1' ?>"
                                   >
                                <span class="font-medium"><?= $p('admin_notice_color_custom') ?? 'Custom' ?></span>
                            </div>
                        </div>
                    </div>

                    <!-- Icon Selector -->
                    <div>
                        <label class="form-label"><?= $p('admin_notice_field_icon') ?></label>
                        <p class="text-[0.6rem] text-dim mb-2"><?= $p('admin_notice_field_icon_help') ?></p>
                        <?php
                        $icons = [
                            'fa-bullhorn', 'fa-info-circle', 'fa-exclamation-triangle', 'fa-check-circle',
                            'fa-bell', 'fa-gift', 'fa-star', 'fa-shield-halved',
                            'fa-fire', 'fa-bolt', 'fa-heart', 'fa-calendar',
                            'fa-comment-dots', 'fa-wand-magic-sparkles', 'fa-rocket', 'fa-trophy',
                        ];
                        $selectedIcon = $notice['notice_icon'] ?? 'fa-bullhorn';
                        ?>
                        <input type="hidden" name="notice_icon" id="noticeIconValue" value="<?= htmlspecialchars($selectedIcon) ?>">
                        <div class="flex flex-wrap gap-1.5" id="iconSelector">
                            <?php foreach ($icons as $ic): ?>
                            <button type="button" data-icon="<?= $ic ?>"
                                class="icon-swatch flex items-center justify-center w-8 h-8 rounded-lg cursor-pointer transition-all text-sm"
                                style="border: 1px solid <?= $selectedIcon === $ic ? 'rgba(255,255,255,0.3)' : 'var(--color-border-dark)' ?>; background: <?= $selectedIcon === $ic ? 'rgba(255,255,255,0.1)' : 'transparent' ?>;"
                                title="<?= $ic ?>">
                                <i class="fas <?= $ic ?>"></i>
                            </button>
                            <?php endforeach; ?>
                        </div>
                    </div>

                    <div>
                        <label class="form-label"><?= $p('admin_notice_field_order') ?></label>
                        <input type="number" name="display_order" class="form-control" min="0" max="9999"
                            value="<?= (int) ($notice['display_order'] ?? 10) ?>">
                    </div>
                </div>
            </div>

            <!-- Options -->
            <div class="card p-5">
                <h3 class="text-sm font-bold mb-4"><i class="fas fa-cog text-dim mr-1"></i> <?= $p('admin_notice_section_options') ?></h3>
                <div class="space-y-3">
                    <label class="flex items-center gap-3 cursor-pointer group">
                        <input type="checkbox" name="dismissible" value="1" <?= ($notice['dismissible'] ?? true) ? 'checked' : '' ?>
                            class="w-4 h-4 rounded border-[var(--color-border-dark)]">
                        <div>
                            <span class="text-sm font-medium"><?= $p('admin_notice_field_dismissible') ?></span>
                            <p class="text-[0.6rem] text-dim"><?= $p('admin_notice_field_dismissible_help') ?></p>
                        </div>
                    </label>
                    <label class="flex items-center gap-3 cursor-pointer group">
                        <input type="checkbox" name="auto_dismiss" value="1" <?= ($notice['auto_dismiss'] ?? false) ? 'checked' : '' ?>
                            class="w-4 h-4 rounded border-[var(--color-border-dark)]">
                        <div>
                            <span class="text-sm font-medium"><?= $p('admin_notice_field_auto_dismiss') ?></span>
                            <p class="text-[0.6rem] text-dim"><?= $p('admin_notice_field_auto_dismiss_help') ?></p>
                        </div>
                    </label>
                    <label class="flex items-center gap-3 cursor-pointer group">
                        <input type="checkbox" name="active" value="1" <?= ($notice['active'] ?? true) ? 'checked' : '' ?>
                            class="w-4 h-4 rounded border-[var(--color-border-dark)]">
                        <div>
                            <span class="text-sm font-medium"><?= $p('admin_notice_field_active') ?></span>
                        </div>
                    </label>
                </div>
            </div>

            <!-- Schedule -->
            <div class="card p-5">
                <h3 class="text-sm font-bold mb-4"><i class="fas fa-clock text-amber-400 mr-1"></i> <?= $p('admin_notice_section_schedule') ?></h3>
                <div class="space-y-3">
                    <div>
                        <label class="form-label"><?= $p('admin_notice_field_start_date') ?></label>
                        <input type="datetime-local" name="start_date" class="form-control text-xs"
                            value="<?= !empty($notice['start_date']) ? date('Y-m-d\TH:i', (int) $notice['start_date']) : '' ?>">
                    </div>
                    <div>
                        <label class="form-label"><?= $p('admin_notice_field_end_date') ?></label>
                        <input type="datetime-local" name="end_date" class="form-control text-xs"
                            value="<?= !empty($notice['end_date']) ? date('Y-m-d\TH:i', (int) $notice['end_date']) : '' ?>">
                        <p class="text-[0.6rem] text-dim mt-1"><?= $p('admin_notice_field_end_date_help') ?></p>
                    </div>
                </div>
            </div>

            <!-- Targeting -->
            <div class="card p-5">
                <h3 class="text-sm font-bold mb-4"><i class="fas fa-crosshairs text-green-400 mr-1"></i> <?= $p('admin_notice_section_targeting') ?></h3>
                <div class="space-y-4">
                    <!-- User Group Targeting -->
                    <div>
                        <label class="form-label"><?= $p('admin_notice_field_user_groups') ?></label>
                        <p class="text-[0.6rem] text-dim mb-2"><?= $p('admin_notice_field_user_groups_help') ?></p>
                        <?php
                        $existingCriteria = $notice['user_criteria'] ?? null;
                        $selectedGroups = [];
                        if ($existingCriteria) {
                            $decoded = is_string($existingCriteria) ? json_decode($existingCriteria, true) : $existingCriteria;
                            $selectedGroups = $decoded['user_groups'] ?? [];
                        }
                        ?>
                        <div class="space-y-1.5">
                            <?php foreach ($userGroups ?? [] as $ug):
                                $ugId = is_object($ug) ? $ug->id : ($ug['id'] ?? 0);
                                $ugTitle = is_object($ug) ? $ug->title : ($ug['title'] ?? '');
                                $isChecked = empty($selectedGroups) || in_array($ugId, $selectedGroups);
                            ?>
                            <label class="flex items-center gap-2 cursor-pointer text-xs">
                                <input type="checkbox" name="target_user_groups[]" value="<?= $ugId ?>"
                                    <?= $isChecked ? 'checked' : '' ?>
                                    class="w-3.5 h-3.5 rounded border-[var(--color-border-dark)]">
                                <span><?= htmlspecialchars($ugTitle) ?></span>
                            </label>
                            <?php endforeach; ?>
                        </div>
                    </div>

                    <!-- Page Targeting -->
                    <div>
                        <label class="form-label"><?= $p('admin_notice_field_pages') ?></label>
                        <p class="text-[0.6rem] text-dim mb-2"><?= $p('admin_notice_field_pages_help') ?></p>
                        <?php
                        $existingPages = $notice['page_criteria'] ?? null;
                        $selectedPages = [];
                        if ($existingPages) {
                            $decoded = is_string($existingPages) ? json_decode($existingPages, true) : $existingPages;
                            $selectedPages = $decoded['pages'] ?? [];
                        }
                        $pages = [
                            'all' => 'admin_notice_page_all',
                            'home' => 'admin_notice_page_home',
                            'forum' => 'admin_notice_page_forum',
                            'thread' => 'admin_notice_page_thread',
                            'members' => 'admin_notice_page_members',
                            'profile' => 'admin_notice_page_profile',
                        ];
                        ?>
                        <div class="space-y-1.5">
                            <?php foreach ($pages as $pgKey => $pgPhrase):
                                $pgChecked = empty($selectedPages) || in_array($pgKey, $selectedPages);
                            ?>
                            <label class="flex items-center gap-2 cursor-pointer text-xs">
                                <input type="checkbox" name="target_pages[]" value="<?= $pgKey ?>"
                                    <?= $pgChecked ? 'checked' : '' ?>
                                    class="w-3.5 h-3.5 rounded border-[var(--color-border-dark)]">
                                <span><?= $p($pgPhrase) ?></span>
                            </label>
                            <?php endforeach; ?>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Actions -->
    <div class="flex items-center justify-between mt-5 pt-4 border-t border-[var(--color-border-dark)]">
        <a href="/admin/notices" class="btn btn-ghost btn-sm"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_notice_title') ?></a>
        <button type="submit" class="btn btn-primary btn-sm" onclick="this.disabled=true;this.form.submit();"><i class="fas fa-save mr-1"></i> <?= $p('admin_notice_saved') ?></button>
    </div>
</form>

<script>
(function(){
    // Live preview
    var titleInput = document.querySelector('input[name="title"]');
    var msgInput = document.querySelector('textarea[name="message"]');
    var previewTitle = document.getElementById('previewTitle');
    var previewMsg = document.getElementById('previewMessage');
    if (titleInput && previewTitle) {
        titleInput.addEventListener('input', function(){ previewTitle.textContent = this.value || 'Notice Title'; });
    }
    if (msgInput && previewMsg) {
        msgInput.addEventListener('input', function(){
            var tmp = document.createElement('div'); tmp.innerHTML = this.value;
            previewMsg.textContent = tmp.textContent || 'Your notice message will appear here...';
        });
    }

    // Type selector radio visual toggle
    var colorMap = {indigo:['border-indigo-400/50','bg-indigo-500/10'], cyan:['border-cyan-400/50','bg-cyan-500/10'], amber:['border-amber-400/50','bg-amber-500/10'], slate:['border-slate-400/50','bg-slate-500/10']};
    var labels = document.querySelectorAll('#typeSelector label');
    var radios = document.querySelectorAll('#typeSelector input[type="radio"]');

    function updateTypeSelector() {
        labels.forEach(function(label) {
            var c = label.getAttribute('data-color');
            var radio = label.querySelector('input[type="radio"]');
            Object.values(colorMap).forEach(function(cls) {
                label.classList.remove(cls[0], cls[1]);
            });
            label.classList.remove('border-[var(--color-border-dark)]', 'hover:border-white/20');
            if (radio && radio.checked && colorMap[c]) {
                label.classList.add(colorMap[c][0], colorMap[c][1]);
            } else {
                label.classList.add('border-[var(--color-border-dark)]', 'hover:border-white/20');
            }
        });
    }
    radios.forEach(function(r) {
        r.addEventListener('change', updateTypeSelector);
    });

    // Color selector
    var colorHidden = document.getElementById('noticeColorValue');
    var colorBtns = document.querySelectorAll('#colorSelector button[data-color-key]');
    var customWrap = document.getElementById('customColorWrap');
    var customPicker = document.getElementById('customColorPicker');
    var previewArea = document.getElementById('noticePreviewArea');
    var previewIcon = previewArea ? previewArea.querySelector('.fas.fa-bullhorn') : null;

    var ACTIVE_BORDER = 'rgba(255,255,255,0.3)';
    var ACTIVE_BG = 'rgba(255,255,255,0.1)';
    var INACTIVE_BORDER = 'var(--color-border-dark)';
    var INACTIVE_BG = 'transparent';

    // Preset color hex map for preview
    var previewColorMap = {
        '': '#6366f1',
        'blue': '#3b82f6',
        'green': '#22c55e',
        'amber': '#f59e0b',
        'red': '#ef4444',
        'purple': '#a855f7',
        'cyan': '#06b6d4'
    };

    function updatePreviewColor(hexColor) {
        if (!previewArea) return;
        previewArea.style.background = hexColor + '1a'; // ~10% opacity via hex alpha
        previewArea.style.borderColor = hexColor + '40'; // ~25% opacity
        if (previewIcon) {
            previewIcon.style.color = hexColor;
        }
    }

    function highlightColor(activeEl) {
        // Reset all swatches
        document.querySelectorAll('#colorSelector .color-swatch').forEach(function(el) {
            el.style.borderColor = INACTIVE_BORDER;
            el.style.background = INACTIVE_BG;
        });
        // Activate the target
        if (activeEl) {
            activeEl.style.borderColor = ACTIVE_BORDER;
            activeEl.style.background = ACTIVE_BG;
        }
    }

    // Preset color clicks
    colorBtns.forEach(function(btn) {
        btn.addEventListener('click', function(e) {
            e.preventDefault();
            var key = this.getAttribute('data-color-key');
            colorHidden.value = key;
            highlightColor(this);
            updatePreviewColor(previewColorMap[key] || '#6366f1');
        });
    });

    // Custom color picker
    if (customPicker) {
        customPicker.addEventListener('input', function() {
            colorHidden.value = this.value;
            highlightColor(customWrap);
            updatePreviewColor(this.value);
        });
        customPicker.addEventListener('click', function(e) {
            e.stopPropagation();
        });
    }

    // Icon selector
    var iconHidden = document.getElementById('noticeIconValue');
    var iconBtns = document.querySelectorAll('#iconSelector button[data-icon]');

    iconBtns.forEach(function(btn) {
        btn.addEventListener('click', function(e) {
            e.preventDefault();
            var icon = this.getAttribute('data-icon');
            iconHidden.value = icon;
            // Reset all icons
            iconBtns.forEach(function(b) {
                b.style.borderColor = INACTIVE_BORDER;
                b.style.background = INACTIVE_BG;
            });
            // Activate clicked
            this.style.borderColor = ACTIVE_BORDER;
            this.style.background = ACTIVE_BG;
            // Update preview icon
            if (previewIcon) {
                previewIcon.className = 'fas ' + icon;
            }
        });
    });
})();
</script>