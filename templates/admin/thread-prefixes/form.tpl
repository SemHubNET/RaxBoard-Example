<rax:extends template="admin/layout" />

<rax:php>
$pageTitle = $prefix ? ($p('admin_prefix_edit') ?? 'Edit Prefix') : ($p('admin_prefix_add') ?? 'Add Prefix');
$adminPage = 'thread-prefixes';
$currentDesign = $old['design_style'] ?? $prefix->designStyle ?? 'flat';
$currentIcon = $old['icon_class'] ?? $prefix->iconClass ?? '';
$currentFontSize = $old['font_size'] ?? $prefix->fontSize ?? '0.75rem';
$currentPadding = $old['padding'] ?? $prefix->padding ?? '3px 10px';
$currentBorderRadius = $old['border_radius'] ?? $prefix->borderRadius ?? '4px';
$currentFontWeight = $old['font_weight'] ?? $prefix->fontWeight ?? '700';
$currentLetterSpacing = $old['letter_spacing'] ?? $prefix->letterSpacing ?? '0.02em';
</rax:php>

<div class="flex items-center mb-4">
    <a href="/admin/thread-prefixes" class="btn btn-ghost btn-sm mr-3"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_back') ?? 'Back' ?></a>
    <h2 class="text-lg font-semibold"><?= htmlspecialchars($pageTitle) ?></h2>
</div>

<rax:if is="!empty($errors)">
<div class="alert alert-danger mb-4">
    <i class="fas fa-exclamation-circle mr-1"></i>
    <ul class="list-disc ml-4">
        <?php foreach ($errors as $err): ?>
            <li><?= htmlspecialchars($err) ?></li>
        <?php endforeach; ?>
    </ul>
</div>
</rax:if>

<form method="POST" action="<?= htmlspecialchars($formAction) ?>">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

    <!-- Basic Info -->
    <div class="card">
        <div class="px-5 py-3 border-b border-[var(--color-border-dark)]">
            <h3 class="text-sm font-semibold">
                <i class="fas fa-tag mr-1 text-[var(--color-primary-400)]"></i>
                <?= $p('admin_prefix_name') ?>
            </h3>
        </div>
        <div class="p-5 space-y-4">
            <!-- Title -->
            <div>
                <label for="prefix_title" class="block text-sm font-medium mb-1"><?= $p('admin_prefix_name') ?> <span class="text-red-400">*</span></label>
                <input type="text" id="prefix_title" name="title" required maxlength="100"
                    class="form-control w-full"
                    value="<?= htmlspecialchars($old['title'] ?? $prefix->title ?? '') ?>"
                    placeholder="e.g. Solved, Bug, Discussion">
            </div>

            <!-- Colors -->
            <div class="grid grid-cols-2 gap-4">
                <div>
                    <label class="block text-sm font-medium mb-1"><?= $p('admin_prefix_bg_color') ?></label>
                    <div class="flex items-center gap-3">
                        <input type="color" name="bg_color"
                            class="w-10 h-10 rounded-lg cursor-pointer rbs7-72f92504"
                           
                            value="<?= htmlspecialchars($old['bg_color'] ?? $prefix->bgColor ?? '#6366f1') ?>"
                            id="bgColorPicker">
                        <input type="text" readonly
                            class="form-control w-28 font-mono text-sm"
                            id="bgColorText"
                            value="<?= htmlspecialchars($old['bg_color'] ?? $prefix->bgColor ?? '#6366f1') ?>">
                    </div>
                </div>
                <div>
                    <label class="block text-sm font-medium mb-1"><?= $p('admin_prefix_text_color') ?></label>
                    <div class="flex items-center gap-3">
                        <input type="color" name="text_color"
                            class="w-10 h-10 rounded-lg cursor-pointer rbs7-72f92504"
                           
                            value="<?= htmlspecialchars($old['text_color'] ?? $prefix->textColor ?? '#ffffff') ?>"
                            id="textColorPicker">
                        <input type="text" readonly
                            class="form-control w-28 font-mono text-sm"
                            id="textColorText"
                            value="<?= htmlspecialchars($old['text_color'] ?? $prefix->textColor ?? '#ffffff') ?>">
                    </div>
                </div>
            </div>

            <!-- Icon Class -->
            <div>
                <label class="block text-sm font-medium mb-2">
                    <i class="fas fa-icons mr-1 text-[var(--color-primary-400)]"></i>
                    <?= $p('admin_prefix_icon') ?? 'Icon (FontAwesome)' ?>
                </label>
                <input type="text" id="pfx-icon-search" class="form-control w-full mb-2 text-sm" placeholder="<?= $p('admin_search_icons') ?>" oninput="filterPfxIcons(this.value)">
                <div class="flex items-center gap-2 mb-3">
                    <input type="text" id="icon_class" name="icon_class" class="form-control flex-1 text-sm font-mono"
                        placeholder="fas fa-star" value="<?= htmlspecialchars($currentIcon) ?>"
                        oninput="manualPfxIcon(this.value)">
                    <span id="iconPreviewBox" class="w-9 h-9 rounded-lg border border-[var(--color-border-dark)] flex items-center justify-center">
                        <?php if ($currentIcon): ?>
                            <i class="<?= htmlspecialchars($currentIcon) ?> text-sm"></i>
                        <?php else: ?>
                            <i class="fas fa-icons text-sm text-dim"></i>
                        <?php endif; ?>
                    </span>
                </div>
                <div class="rbs7-f40d592f" id="pfx-icon-grid">
                    <?php
                    $pfxIcons = [
                        'fa-star','fa-check-circle','fa-bug','fa-fire','fa-bolt','fa-shield-halved','fa-rocket','fa-heart',
                        'fa-gamepad','fa-code','fa-laptop-code','fa-camera','fa-music','fa-film','fa-palette','fa-book',
                        'fa-graduation-cap','fa-trophy','fa-medal','fa-gem','fa-crown','fa-lightbulb','fa-globe','fa-plane',
                        'fa-comments','fa-folder','fa-tags','fa-chart-line','fa-newspaper','fa-pen-nib','fa-scroll','fa-image',
                        'fa-users','fa-user-tie','fa-briefcase','fa-building','fa-store','fa-shopping-cart','fa-lock','fa-key',
                        'fa-wrench','fa-tools','fa-cog','fa-bell','fa-flag','fa-bookmark','fa-thumbtack','fa-circle-exclamation',
                        'fa-circle-check','fa-circle-xmark','fa-triangle-exclamation','fa-info-circle','fa-question-circle','fa-ban','fa-eye','fa-download',
                        'fa-upload','fa-link','fa-paperclip','fa-clock','fa-calendar','fa-map-marker-alt','fa-headphones','fa-microphone',
                    ];
                    foreach ($pfxIcons as $pIcon):
                        $fullIcon = 'fas ' . $pIcon;
                        $isActive = ($currentIcon === $fullIcon);
                    ?>
                    <button type="button" class="pfx-icon-btn" data-icon="<?= $fullIcon ?>"
                        style="display:flex;align-items:center;justify-content:center;width:36px;height:36px;border-radius:8px;border:1.5px solid var(--color-border-dark);transition:all .15s;cursor:pointer;background:transparent;<?= $isActive ? 'outline:2px solid var(--color-primary-500);outline-offset:1px;background:rgba(99,102,241,.1);' : '' ?>"
                        title="<?= $fullIcon ?>"
                        onclick="selectPfxIcon(this, '<?= $fullIcon ?>')"
                        onmouseover="if(!this.classList.contains('pfx-selected'))this.style.borderColor='var(--color-primary-500)'"
                        onmouseout="if(!this.classList.contains('pfx-selected'))this.style.borderColor='var(--color-border-dark)'">
                        <i class="<?= $fullIcon ?> text-sm"></i>
                    </button>
                    <?php endforeach; ?>
                </div>
                <?php if ($currentIcon): ?>
                <p class="text-xs text-dim mt-2">Selected: <i class="<?= htmlspecialchars($currentIcon) ?> ml-1"></i> <code class="text-[0.6rem]"><?= htmlspecialchars($currentIcon) ?></code></p>
                <?php endif; ?>
                <p class="text-[0.6rem] text-dim mt-1">Click an icon or type a custom FontAwesome class. Leave empty for no icon.</p>
            </div>

            <!-- Size & Typography Settings -->
            <div class="mt-4">
                <label class="block text-sm font-medium mb-2">
                    <i class="fas fa-text-height mr-1 text-[var(--color-primary-400)]"></i>
                    <?= $p('admin_prefix_size_settings') ?? 'Size & Typography' ?>
                </label>
                <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-3 p-4 rounded-lg rbs7-180a0f96">
                    <!-- Font Size -->
                    <div>
                        <label class="block text-[0.65rem] text-dim mb-1"><?= $p('admin_prefix_font_size') ?? 'Font Size' ?></label>
                        <select name="font_size" id="pfxFontSize" class="form-control w-full text-sm" onchange="renderAll()">
                            <?php foreach (['0.6rem','0.65rem','0.7rem','0.75rem','0.8rem','0.85rem','0.9rem','1rem'] as $fs): ?>
                            <option value="<?= $fs ?>" <?= $currentFontSize === $fs ? 'selected' : '' ?>><?= $fs ?></option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <!-- Padding -->
                    <div>
                        <label class="block text-[0.65rem] text-dim mb-1"><?= $p('admin_prefix_padding') ?? 'Padding' ?></label>
                        <input type="text" name="padding" id="pfxPadding" class="form-control w-full text-sm font-mono"
                            value="<?= htmlspecialchars($currentPadding) ?>" placeholder="3px 10px" oninput="renderAll()">
                    </div>
                    <!-- Border Radius -->
                    <div>
                        <label class="block text-[0.65rem] text-dim mb-1"><?= $p('admin_prefix_border_radius') ?? 'Border Radius' ?></label>
                        <div class="flex items-center gap-2">
                            <input class="rbs7-f3aaea03" type="range" name="border_radius_range" min="0" max="20" step="1"
                                value="<?= intval($currentBorderRadius) ?>" id="pfxRadiusRange"
                               
                                oninput="document.getElementById('pfxRadius').value=this.value+'px'; renderAll()">
                            <input type="text" name="border_radius" id="pfxRadius" class="form-control w-16 text-sm font-mono text-center"
                                value="<?= htmlspecialchars($currentBorderRadius) ?>"
                                oninput="renderAll()">
                        </div>
                    </div>
                    <!-- Font Weight -->
                    <div>
                        <label class="block text-[0.65rem] text-dim mb-1"><?= $p('admin_prefix_font_weight') ?? 'Font Weight' ?></label>
                        <select name="font_weight" id="pfxFontWeight" class="form-control w-full text-sm" onchange="renderAll()">
                            <?php foreach (['400' => 'Normal','500' => 'Medium','600' => 'Semi-Bold','700' => 'Bold','800' => 'Extra Bold'] as $fw => $fl): ?>
                            <option value="<?= $fw ?>" <?= $currentFontWeight === (string)$fw ? 'selected' : '' ?>><?= $fl ?> (<?= $fw ?>)</option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <!-- Letter Spacing -->
                    <div>
                        <label class="block text-[0.65rem] text-dim mb-1"><?= $p('admin_prefix_letter_spacing') ?? 'Letter Spacing' ?></label>
                        <select name="letter_spacing" id="pfxLetterSpacing" class="form-control w-full text-sm" onchange="renderAll()">
                            <?php foreach (['0' => 'None','0.01em','0.02em','0.03em','0.05em','0.08em','0.1em'] as $k => $ls): ?>
                            <?php $lsVal = is_int($k) ? $ls : $k; $lsLabel = is_int($k) ? $ls : $ls; ?>
                            <option value="<?= $lsVal ?>" <?= $currentLetterSpacing === $lsVal ? 'selected' : '' ?>><?= $lsLabel ?></option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Live Preview -->
            <div class="mt-4">
                <label class="block text-sm font-medium mb-1"><?= $p('admin_prefix_preview') ?></label>
                <div class="p-4 rounded-lg rbs7-180a0f96">
                    <span id="prefixPreview"></span>
                    <span class="text-sm ml-3 rbs7-17dcf9bb"><?= $p('admin_prefix_sample_thread') ?></span>
                </div>
            </div>

            <!-- CSS Class -->
            <div>
                <label for="css_class" class="block text-sm font-medium mb-1"><?= $p('admin_prefix_css_class') ?></label>
                <input type="text" id="css_class" name="css_class"
                    class="form-control w-full"
                    value="<?= htmlspecialchars($old['css_class'] ?? $prefix->cssClass ?? '') ?>"
                    placeholder="optional custom CSS class">
                <p class="text-[0.6rem] text-dim mt-1"><?= $p('admin_prefix_css_class_desc') ?></p>
            </div>

            <!-- Group -->
            <div>
                <label for="prefix_group" class="block text-sm font-medium mb-1"><?= $p('admin_prefix_group') ?></label>
                <select id="prefix_group" name="prefix_group_id" class="form-control w-full">
                    <option value="0"><?= $p('admin_prefix_no_group') ?></option>
                    <?php foreach ($groups ?? [] as $g): ?>
                        <option value="<?= $g->prefixGroupId ?>"
                            <?= ($old['prefix_group_id'] ?? $prefix->prefixGroupId ?? 0) == $g->prefixGroupId ? 'selected' : '' ?>>
                            <?= htmlspecialchars($g->title) ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </div>

            <!-- Display Order -->
            <div>
                <label for="display_order" class="block text-sm font-medium mb-1"><?= $p('admin_prefix_display_order') ?></label>
                <input type="number" id="display_order" name="display_order" min="0"
                    class="form-control w-32"
                    value="<?= htmlspecialchars((string) ($old['display_order'] ?? $prefix->displayOrder ?? 0)) ?>">
            </div>
        </div>
    </div>

    <!-- Design Style Picker -->
    <div class="card mt-4">
        <div class="px-5 py-3 border-b border-[var(--color-border-dark)]">
            <h3 class="text-sm font-semibold">
                <i class="fas fa-palette mr-1 text-[var(--color-primary-400)]"></i>
                <?= $p('admin_prefix_design_style') ?? 'Badge Design Style' ?>
            </h3>
        </div>
        <div class="p-5">
            <p class="text-xs text-dim mb-4"><?= $p('admin_prefix_design_style_desc') ?? 'Choose a visual style for this prefix badge.' ?></p>
            <input type="hidden" name="design_style" id="designStyleInput" value="<?= htmlspecialchars($currentDesign) ?>">
            <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-3" id="designGrid">
                <?php
                $designs = [
                    'flat'        => ['label' => 'Flat',         'desc' => 'Solid background'],
                    'gradient'    => ['label' => 'Gradient',     'desc' => 'Color gradient effect'],
                    'outline'     => ['label' => 'Outline',      'desc' => 'Border only, transparent bg'],
                    'glass'       => ['label' => 'Glass',        'desc' => 'Frosted glass effect'],
                    'glow'        => ['label' => 'Glow',         'desc' => 'Neon glow shadow'],
                    'pill'        => ['label' => 'Pill',         'desc' => 'Full rounded corners'],
                    'shadow'      => ['label' => 'Shadow',       'desc' => 'Elevated with shadow'],
                    'duotone'     => ['label' => 'Duotone',      'desc' => 'Two-tone color split'],
                    'neon'        => ['label' => 'Neon',         'desc' => 'Bright neon border + glow'],
                    'ribbon'      => ['label' => 'Ribbon',       'desc' => 'Ribbon-style shape'],
                    'minimal'     => ['label' => 'Minimal',      'desc' => 'Subtle muted background'],
                    'rounded-icon'=> ['label' => 'Icon Badge',   'desc' => 'Circle icon + text'],
                    'striped'     => ['label' => 'Striped',      'desc' => 'Diagonal stripes overlay'],
                ];
                foreach ($designs as $dKey => $dInfo):
                    $isSelected = ($currentDesign === $dKey);
                ?>
                <label class="design-option cursor-pointer rounded-xl p-3 transition-all"
                    style="border: 2px solid <?= $isSelected ? 'var(--color-primary-500)' : 'var(--color-border-dark)' ?>; background: <?= $isSelected ? 'rgba(99,102,241,0.08)' : 'var(--color-dark-surface)' ?>;"
                    data-design="<?= $dKey ?>"
                    onclick="selectDesign('<?= $dKey ?>')">
                    <input type="radio" name="design_style_radio" value="<?= $dKey ?>" class="hidden" <?= $isSelected ? 'checked' : '' ?>>
                    <div class="flex flex-col items-center gap-2">
                        <div class="h-8 flex items-center justify-center w-full">
                            <span class="prefix-sample" data-design="<?= $dKey ?>"></span>
                        </div>
                        <div class="text-center">
                            <div class="text-xs font-semibold"><?= $dInfo['label'] ?></div>
                            <div class="text-[0.55rem] text-dim"><?= $dInfo['desc'] ?></div>
                        </div>
                    </div>
                </label>
                <?php endforeach; ?>
            </div>
        </div>
    </div>

    <!-- Description & Usage Help -->
    <div class="card mt-4">
        <div class="px-5 py-3 border-b border-[var(--color-border-dark)]">
            <h3 class="text-sm font-semibold">
                <i class="fas fa-info-circle mr-1 text-[var(--color-primary-400)]"></i>
                <?= $p('admin_prefix_description') ?> &amp; <?= $p('admin_prefix_usage_help') ?>
            </h3>
        </div>
        <div class="p-5 space-y-4">
            <div>
                <label for="description" class="block text-sm font-medium mb-1"><?= $p('admin_prefix_description') ?></label>
                <textarea id="description" name="description" rows="3" class="form-control w-full"
                    placeholder="<?= $p('admin_prefix_desc_placeholder') ?>"><?= htmlspecialchars($old['description'] ?? $prefix->description ?? '') ?></textarea>
            </div>
            <div>
                <label for="usage_help" class="block text-sm font-medium mb-1"><?= $p('admin_prefix_usage_help') ?></label>
                <textarea id="usage_help" name="usage_help" rows="2" class="form-control w-full"
                    placeholder="<?= $p('admin_prefix_usage_placeholder') ?>"><?= htmlspecialchars($old['usage_help'] ?? $prefix->usageHelp ?? '') ?></textarea>
            </div>
        </div>
    </div>

    <!-- Permissions: User Groups & Forums -->
    <div class="card mt-4">
        <div class="px-5 py-3 border-b border-[var(--color-border-dark)]">
            <h3 class="text-sm font-semibold">
                <i class="fas fa-shield-alt mr-1 text-[var(--color-primary-400)]"></i>
                <?= $p('admin_prefix_allowed_user_groups') ?> &amp; <?= $p('admin_prefix_allowed_forums') ?>
            </h3>
        </div>
        <div class="p-5 space-y-4">
            <?php
            $currentAllowed = $prefix->allowedUserGroupIds ?? '-1';
            $isAllGroups = ($currentAllowed === '-1');
            $allowedIds = $isAllGroups ? [] : array_map('intval', explode(',', $currentAllowed));
            ?>
            <div>
                <div class="flex items-center gap-3 mb-2">
                    <label class="toggle">
                        <input type="checkbox" name="all_user_groups" value="1"
                            <?= $isAllGroups ? 'checked' : '' ?>
                            onchange="document.getElementById('userGroupList').classList.toggle('hidden', this.checked)">
                        <span class="toggle-slider"></span>
                    </label>
                    <span class="text-sm font-medium"><?= $p('admin_prefix_all_user_groups') ?></span>
                </div>
                <div id="userGroupList" class="<?= $isAllGroups ? 'hidden' : '' ?> ml-4 mt-2">
                    <?php if (!empty($userGroups)): ?>
                    <div class="grid grid-cols-2 gap-1 max-h-48 overflow-y-auto p-3 rounded-lg rbs7-180a0f96"
                        >
                        <?php foreach ($userGroups as $ug):
                            $ugId = (int)($ug->id ?? 0);
                            $ugTitle = htmlspecialchars($ug->title ?? '');
                        ?>
                        <label class="flex items-center gap-2 px-2 py-1.5 rounded transition-colors cursor-pointer hover:bg-[rgba(99,102,241,0.08)]">
                            <input type="checkbox" name="allowed_user_group_ids[]" value="<?= $ugId ?>"
                                <?= in_array($ugId, $allowedIds) ? 'checked' : '' ?>
                                class="rounded border-[var(--color-border-dark)]">
                            <span class="text-sm"><?= $ugTitle ?></span>
                        </label>
                        <?php endforeach; ?>
                    </div>
                    <?php else: ?>
                    <p class="text-xs text-dim p-3 rounded-lg rbs7-180a0f96">
                        <i class="fas fa-info-circle mr-1"></i>
                        <?= $p('admin_prefix_no_user_groups') ?>
                    </p>
                    <?php endif; ?>
                </div>
            </div>

            <div>
                <label class="block text-sm font-medium mb-2"><?= $p('admin_prefix_allowed_forums') ?></label>
                <p class="text-xs text-dim mb-2"><?= $p('admin_prefix_forum_restriction_note') ?></p>
                <div class="grid grid-cols-2 gap-1 max-h-48 overflow-y-auto p-3 rounded-lg rbs7-180a0f96"
                    >
                    <?php
                    $hasForums = false;
                    foreach ($forums ?? [] as $forum):
                        if (method_exists($forum, 'isForum') && $forum->isForum()):
                            $hasForums = true;
                    ?>
                    <label class="flex items-center gap-2 px-2 py-1.5 rounded transition-colors cursor-pointer hover:bg-[rgba(99,102,241,0.08)]">
                        <input type="checkbox" name="forum_ids[]" value="<?= $forum->id ?>"
                            <?= in_array($forum->id, $selectedForumIds ?? []) ? 'checked' : '' ?>
                            class="rounded border-[var(--color-border-dark)]">
                        <span class="text-sm"><?= htmlspecialchars($forum->title) ?></span>
                    </label>
                    <?php
                        endif;
                    endforeach;
                    if (!$hasForums): ?>
                        <p class="text-xs text-dim col-span-2 text-center py-2"><?= $p('admin_prefix_no_forums') ?></p>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </div>

    <!-- Save Bar -->
    <div class="sticky bottom-0 card p-4 mt-4 flex items-center gap-3 border-t-2 border-[var(--color-primary-500)] rbs7-6c4d507a"
        >
        <button type="submit" class="btn btn-primary">
            <i class="fas fa-save mr-1"></i> <?= $p('admin_save') ?? 'Save' ?>
        </button>
        <a href="/admin/thread-prefixes" class="btn btn-ghost"><?= $p('admin_cancel') ?? 'Cancel' ?></a>
    </div>
</form>

<script>
document.addEventListener('DOMContentLoaded', () => {
    const bgPicker = document.getElementById('bgColorPicker');
    const textPicker = document.getElementById('textColorPicker');
    const bgText = document.getElementById('bgColorText');
    const textText = document.getElementById('textColorText');
    const preview = document.getElementById('prefixPreview');
    const titleInput = document.getElementById('prefix_title');
    const iconInput = document.getElementById('icon_class');
    const iconPreview = document.getElementById('iconPreviewBox');
    const designInput = document.getElementById('designStyleInput');

    let currentDesign = designInput.value || 'flat';

    function getTitle() { return titleInput.value || 'Preview'; }
    function getBg() { return bgPicker.value; }
    function getText() { return textPicker.value; }
    function getIcon() { return iconInput.value.trim(); }

    function buildBadgeStyle(design, bg, text) {
        const fs = document.getElementById('pfxFontSize').value;
        const pd = document.getElementById('pfxPadding').value || '3px 10px';
        const br = document.getElementById('pfxRadius').value || '4px';
        const fw = document.getElementById('pfxFontWeight').value || '700';
        const ls = document.getElementById('pfxLetterSpacing').value || '0.02em';
        const base = 'font-size:'+fs+';font-weight:'+fw+';letter-spacing:'+ls+';display:inline-flex;align-items:center;gap:4px;';
        switch(design) {
            case 'flat':
                return base + 'background:'+bg+';color:'+text+';padding:'+pd+';border-radius:'+br+';';
            case 'gradient':
                return base + 'background:linear-gradient(135deg,'+bg+','+adjustColor(bg,30)+');color:'+text+';padding:'+pd+';border-radius:'+br+';';
            case 'outline':
                return base + 'background:transparent;color:'+bg+';padding:'+pd+';border-radius:'+br+';border:2px solid '+bg+';';
            case 'glass':
                return base + 'background:'+hexToRgba(bg,0.25)+';color:'+text+';padding:'+pd+';border-radius:'+br+';backdrop-filter:blur(8px);border:1px solid '+hexToRgba(bg,0.3)+';';
            case 'glow':
                return base + 'background:'+bg+';color:'+text+';padding:'+pd+';border-radius:'+br+';box-shadow:0 0 12px '+hexToRgba(bg,0.6)+',0 0 4px '+hexToRgba(bg,0.3)+';';
            case 'pill':
                return base + 'background:'+bg+';color:'+text+';padding:'+pd+';border-radius:999px;';
            case 'shadow':
                return base + 'background:'+bg+';color:'+text+';padding:'+pd+';border-radius:'+br+';box-shadow:0 3px 8px '+hexToRgba(bg,0.4)+';';
            case 'duotone':
                return base + 'background:linear-gradient(90deg,'+bg+' 50%,'+adjustColor(bg,40)+' 50%);color:'+text+';padding:'+pd+';border-radius:'+br+';';
            case 'neon':
                return base + 'background:transparent;color:'+bg+';padding:'+pd+';border-radius:'+br+';border:1.5px solid '+bg+';box-shadow:0 0 8px '+hexToRgba(bg,0.5)+',inset 0 0 8px '+hexToRgba(bg,0.1)+';';
            case 'ribbon':
                return base + 'background:'+bg+';color:'+text+';padding:'+pd+';border-radius:0 '+br+' '+br+' 0;border-left:3px solid '+adjustColor(bg,-40)+';';
            case 'minimal':
                return base + 'background:'+hexToRgba(bg,0.15)+';color:'+bg+';padding:'+pd+';border-radius:'+br+';';
            case 'rounded-icon':
                return base + 'background:'+bg+';color:'+text+';padding:'+pd+';border-radius:999px;';
            case 'striped':
                return base + 'background:repeating-linear-gradient(45deg,'+bg+','+bg+' 4px,'+adjustColor(bg,15)+' 4px,'+adjustColor(bg,15)+' 8px);color:'+text+';padding:'+pd+';border-radius:'+br+';';
            default:
                return base + 'background:'+bg+';color:'+text+';padding:'+pd+';border-radius:'+br+';';
        }
    }

    function adjustColor(hex, amt) {
        hex = hex.replace('#','');
        if(hex.length===3) hex = hex[0]+hex[0]+hex[1]+hex[1]+hex[2]+hex[2];
        let r = Math.min(255, Math.max(0, parseInt(hex.substring(0,2),16) + amt));
        let g = Math.min(255, Math.max(0, parseInt(hex.substring(2,4),16) + amt));
        let b = Math.min(255, Math.max(0, parseInt(hex.substring(4,6),16) + amt));
        return '#' + [r,g,b].map(c => c.toString(16).padStart(2,'0')).join('');
    }

    function hexToRgba(hex, alpha) {
        hex = hex.replace('#','');
        if(hex.length===3) hex = hex[0]+hex[0]+hex[1]+hex[1]+hex[2]+hex[2];
        const r = parseInt(hex.substring(0,2),16);
        const g = parseInt(hex.substring(2,4),16);
        const b = parseInt(hex.substring(4,6),16);
        return 'rgba('+r+','+g+','+b+','+alpha+')';
    }

    function renderPreview() {
        const icon = getIcon();
        const iconHtml = icon ? '<i class="'+icon+' rbs7-c42e15bb"></i> ' : '';
        preview.innerHTML = iconHtml + getTitle();
        preview.setAttribute('style', buildBadgeStyle(currentDesign, getBg(), getText()));
        bgText.value = bgPicker.value;
        textText.value = textPicker.value;
    }

    function renderDesignSamples() {
        document.querySelectorAll('.prefix-sample').forEach(el => {
            const d = el.dataset.design;
            const icon = getIcon();
            const iconHtml = icon ? '<i class="'+icon+' rbs7-1a645ee4"></i> ' : '';
            el.innerHTML = iconHtml + getTitle();
            el.setAttribute('style', buildBadgeStyle(d, getBg(), getText()) + 'font-size:0.7rem;');
        });
    }

    function renderAll() { renderPreview(); renderDesignSamples(); }
    window.renderAll = renderAll;

    iconInput.addEventListener('input', () => {
        const v = iconInput.value.trim();
        iconPreview.innerHTML = v ? '<i class="'+v+' text-sm"></i>' : '<i class="fas fa-icons text-sm text-dim"></i>';
        // Sync grid selection
        document.querySelectorAll('.pfx-icon-btn').forEach(b => {
            const match = b.dataset.icon === v;
            b.classList.toggle('pfx-selected', match);
            b.style.outline = match ? '2px solid var(--color-primary-500)' : 'none';
            b.style.outlineOffset = match ? '1px' : '';
            b.style.background = match ? 'rgba(99,102,241,.1)' : 'transparent';
        });
        renderAll();
    });

    bgPicker.addEventListener('input', renderAll);
    textPicker.addEventListener('input', renderAll);
    titleInput.addEventListener('input', renderAll);

    renderAll();

    window.selectDesign = function(key) {
        currentDesign = key;
        designInput.value = key;
        document.querySelectorAll('.design-option').forEach(el => {
            const isThis = el.dataset.design === key;
            el.style.borderColor = isThis ? 'var(--color-primary-500)' : 'var(--color-border-dark)';
            el.style.background = isThis ? 'rgba(99,102,241,0.08)' : 'var(--color-dark-surface)';
        });
        renderPreview();
    };

    // Icon grid functions
    window.selectPfxIcon = function(btn, icon) {
        document.querySelectorAll('.pfx-icon-btn').forEach(b => {
            b.classList.remove('pfx-selected');
            b.style.outline = 'none';
            b.style.background = 'transparent';
            b.style.borderColor = 'var(--color-border-dark)';
        });
        btn.classList.add('pfx-selected');
        btn.style.outline = '2px solid var(--color-primary-500)';
        btn.style.outlineOffset = '1px';
        btn.style.background = 'rgba(99,102,241,.1)';
        iconInput.value = icon;
        iconPreview.innerHTML = '<i class="'+icon+' text-sm"></i>';
        renderAll();
    };

    window.manualPfxIcon = function(val) {
        val = val.trim();
        iconPreview.innerHTML = val ? '<i class="'+val+' text-sm"></i>' : '<i class="fas fa-icons text-sm text-dim"></i>';
        document.querySelectorAll('.pfx-icon-btn').forEach(b => {
            const match = b.dataset.icon === val;
            b.classList.toggle('pfx-selected', match);
            b.style.outline = match ? '2px solid var(--color-primary-500)' : 'none';
            b.style.outlineOffset = match ? '1px' : '';
            b.style.background = match ? 'rgba(99,102,241,.1)' : 'transparent';
        });
        renderAll();
    };

    window.filterPfxIcons = function(q) {
        q = q.toLowerCase();
        document.querySelectorAll('.pfx-icon-btn').forEach(b => {
            b.style.display = b.dataset.icon.includes(q) ? '' : 'none';
        });
    };
});
</script>
