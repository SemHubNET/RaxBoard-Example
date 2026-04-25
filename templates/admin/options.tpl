<rax:extends template="admin/layout" />

<rax:php>
$pageTitle = $p('admin_options_title');
$adminPage = 'options';
$groupNames = array_keys($grouped ?? []);
$firstGroup = $groupNames[0] ?? '';
$groupIcons = [
    'general' => 'fa-gear',
    'user' => 'fa-users',
    'content' => 'fa-file-lines',
    'moderation' => 'fa-gavel',
    'security' => 'fa-shield-halved',
    'email' => 'fa-envelope',
    'performance' => 'fa-gauge-high',
    'seo' => 'fa-magnifying-glass',
    'system' => 'fa-server',
    'appearance' => 'fa-palette',
    'editor' => 'fa-pen',
];
$total = 0;
foreach ($grouped ?? [] as $_g => $_opts) $total += count($_opts);
</rax:php>

<!-- Flash Messages -->
<rax:if is="!empty($flashSuccess)">
<div class="alert alert-success mb-4 rbs7-40babefa">
    <i class="fas fa-circle-check mr-1"></i>
    <?php
        $cnt = $changedCount ?? 0;
        echo $cnt > 0 ? sprintf($p('admin_options_changed_count'), $cnt) : $p('admin_options_saved');
    ?>
</div>
<style>@keyframes fadeOut { to { opacity:0; height:0; margin:0; padding:0; overflow:hidden; } }</style>
<script>history.replaceState(null, '', location.pathname);</script>
</rax:if>

<rax:if is="!empty($flashNoChanges)">
<div class="alert alert-info mb-4 rbs7-40babefa">
    <i class="fas fa-circle-info mr-1"></i> <?= $p('admin_options_no_changes') ?>
</div>
<style>@keyframes fadeOut { to { opacity:0; height:0; margin:0; padding:0; overflow:hidden; } }</style>
<script>history.replaceState(null, '', location.pathname);</script>
</rax:if>

<rax:if is="!empty($flashError)">
<div class="alert alert-danger mb-4">
    <i class="fas fa-triangle-exclamation mr-1"></i>
    <?= htmlspecialchars($flashError ?? '') ?>
</div>
<script>history.replaceState(null, '', location.pathname);</script>
</rax:if>

<!-- Stats Cards -->
<div class="grid grid-cols-2 sm:grid-cols-4 gap-3 mb-5">
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg flex items-center justify-center rbs7-9c01f49e">
                <i class="fas fa-sliders text-sm rbs7-6fb3ea64"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $total ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_options_stat_total') ?></div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-purple-500/15 flex items-center justify-center">
                <i class="fas fa-layer-group text-purple-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= count($groupNames) ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_options_stat_groups') ?></div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-green-500/15 flex items-center justify-center">
                <i class="fas fa-toggle-on text-green-400 text-sm"></i>
            </div>
            <div>
                <?php $onoffCount = 0; foreach ($grouped ?? [] as $_opts) foreach ($_opts as $_o) if (($_o['edit_format'] ?? '') === 'onoff') $onoffCount++; ?>
                <div class="text-xl font-bold text-white"><?= $onoffCount ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_options_stat_toggles') ?></div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-amber-500/15 flex items-center justify-center">
                <i class="fas fa-database text-amber-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $p('admin_options_stat_cached') ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_options_stat_status') ?></div>
            </div>
        </div>
    </div>
</div>

<!-- Search Bar -->
<div class="flex items-center gap-3 mb-4">
    <div class="relative flex-1 max-w-sm">
        <i class="fas fa-search absolute left-3 top-1/2 -translate-y-1/2 text-dim text-xs"></i>
        <input type="text" id="optSearch" placeholder="<?= $p('admin_options_search') ?>" oninput="filterOptions(this.value)"
            class="form-control pl-9 text-xs rbs7-f858a887">
    </div>
    <span class="text-[0.6rem] text-dim"><?= $total ?> <?= $p('admin_options_stat_total') ?></span>
</div>

<rax:if is="!isset($grouped) || empty($grouped)">
<div class="card py-8 text-center text-dim">
    <i class="fas fa-cog text-2xl mb-2 block"></i>
    <p class="text-sm"><?= $p('admin_options_no_options') ?></p>
</div>
<rax:else />
<form method="POST" action="/admin/options" id="optForm">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

    <div class="rbs7-6881542a">
        <!-- LEFT: Sidebar -->
        <div class="card rbs7-4b2519ee">
            <div class="rbs7-5c850b1d">
                <h3 class="rbs7-5f31465a">
                    <i class="fas fa-layer-group mr-1"></i> <?= $p('admin_options_groups') ?>
                </h3>
            </div>
            <?php foreach ($groupNames as $_gi => $gName): ?>
                <a href="javascript:void(0)" onclick="switchOptGroup('<?= htmlspecialchars($gName) ?>')"
                    id="tab_<?= htmlspecialchars($gName) ?>"
                    class="opt-tab-link"
                    style="display:flex; align-items:center; gap:0.5rem; padding:0.5rem 1rem; font-size:0.7rem; cursor:pointer; transition:all 0.15s; border-left:3px solid transparent; text-decoration:none; color:inherit; <?= $_gi === 0 ? 'background:rgba(255,87,34,0.06); border-left-color:var(--color-primary-500); color:var(--color-primary-400);' : '' ?>"
                    onmouseenter="if(!this.classList.contains('active-tab'))this.style.background='rgba(255,255,255,0.03)'"
                    onmouseleave="if(!this.classList.contains('active-tab'))this.style.background='transparent'">
                    <i class="fas <?= $groupIcons[$gName] ?? 'fa-folder' ?> rbs7-bba91aec"></i>
                    <span><?= $p('admin_options_group_' . $gName) ?></span>
                    <span class="rbs7-3fcb0d13"><?= count($grouped[$gName]) ?></span>
                </a>
            <?php endforeach; ?>
        </div>

        <!-- RIGHT: Content -->
        <div>
            <?php foreach ($grouped as $groupName => $options): ?>
                <div class="opt-panel" id="panel_<?= htmlspecialchars($groupName) ?>"
                    style="display:<?= $groupName === $firstGroup ? 'block' : 'none' ?>;">
                    <div class="card rbs7-3e3b3e71">
                        <!-- Group Header -->
                        <div class="rbs7-2d817e61">
                            <h3 class="rbs7-64dec120">
                                <i class="fas <?= $groupIcons[$groupName] ?? 'fa-folder' ?> mr-1 rbs7-6fb3ea64"></i>
                                <?= $p('admin_options_group_' . $groupName) ?>
                            </h3>
                            <span class="text-[0.55rem] text-dim"><?= count($options) ?> <?= $p('admin_options_items') ?></span>
                        </div>

                        <!-- Options -->
                        <?php foreach ($options as $idx => $opt):
                            $optId = $opt['option_id'] ?? '';
                            // Skip internal-only options
                            if ($optId === 'copyright_removal') continue;
                            $optVal = $opt['option_value'] ?? '';
                            $format = $opt['edit_format'] ?? 'textbox';
                            $subOpts = $opt['sub_options'] ?? '';
                            $rawDesc = $opt['description'] ?? '';
                            $dataType = $opt['data_type'] ?? 'string';
                            $defaultVal = $opt['default_value'] ?? null;
                            $valRules = $opt['validation_rules'] ?? '';
                            $warningRules = $opt['warning_rules'] ?? '';
                            $dependsOn = $opt['depends_on'] ?? '';
                            // Use phrase for label; fallback to humanized key
                            $label = $p('option_' . $optId);
                            if ($label === 'option_' . $optId) $label = ucwords(str_replace('_', ' ', $optId));
                            // Use English description from DB
                            $desc = $rawDesc;
                            $fieldName = 'opt_' . htmlspecialchars($optId);
                            $zebra = $idx % 2 === 0 ? '' : 'background:rgba(255,255,255,0.015);';

                            // Parse validation rules for hints
                            $minVal = null; $maxVal = null;
                            if ($valRules) {
                                foreach (explode('|', $valRules) as $rule) {
                                    if (str_starts_with($rule, 'min:')) $minVal = substr($rule, 4);
                                    if (str_starts_with($rule, 'max:')) $maxVal = substr($rule, 4);
                                }
                            }

                            // Parse warning rules
                            $activeWarning = null;
                            if ($warningRules) {
                                $wRules = json_decode($warningRules, true) ?: [];
                                foreach ($wRules as $wr) {
                                    $cond = $wr['condition'] ?? '';
                                    $wVal = $wr['value'] ?? '';
                                    $match = false;
                                    if ($cond === 'eq' && $optVal === $wVal) $match = true;
                                    if ($cond === 'lt' && is_numeric($optVal) && (int)$optVal < (int)$wVal) $match = true;
                                    if ($cond === 'gt' && is_numeric($optVal) && (int)$optVal > (int)$wVal) $match = true;
                                    if ($match) { $activeWarning = $wr; break; }
                                }
                            }

                            // Parse dependency
                            $depData = $dependsOn ? json_decode($dependsOn, true) : null;
                        ?>
                            <div class="opt-item" data-option-id="<?= htmlspecialchars($optId) ?>" data-label="<?= htmlspecialchars(strtolower($label . ' ' . $optId . ' ' . $desc)) ?>"
                                <?php if ($depData): ?>
                                    data-depends-on="<?= htmlspecialchars($depData['option_id'] ?? '') ?>"
                                    data-depends-value="<?= htmlspecialchars($depData['value'] ?? '') ?>"
                                    data-depends-condition="<?= htmlspecialchars($depData['condition'] ?? 'eq') ?>"
                                <?php endif; ?>
                                style="display:flex; align-items:flex-start; gap:0.75rem; padding:0.65rem 1.25rem; border-bottom:1px solid rgba(255,255,255,0.04); <?= $zebra ?> transition:background 0.1s;"
                                onmouseenter="this.style.background='rgba(255,87,34,0.025)'"
                                onmouseleave="this.style.background='<?= $zebra ?>'">
                                <!-- Label -->
                                <div class="rbs7-dec4f5e6">
                                    <label class="rbs7-2454ab2b" for="opt_<?= htmlspecialchars($optId) ?>"
                                       >
                                        <?= htmlspecialchars($label) ?>
                                    </label>
                                    <?php if ($desc): ?>
                                        <p class="rbs7-69a9a450">
                                            <?= htmlspecialchars($desc) ?></p>
                                    <?php endif; ?>
                                    <?php if ($minVal !== null && $maxVal !== null): ?>
                                        <p class="rbs7-8ef8d707">
                                            <i class="fas fa-ruler-horizontal rbs7-a2376a69"></i>
                                            <?= sprintf($p('admin_options_validation_hint'), $minVal, $maxVal) ?>
                                        </p>
                                    <?php endif; ?>
                                    <code class="rbs7-14ddb0a2"><?= htmlspecialchars($optId) ?></code>
                                    <?php if ($activeWarning): ?>
                                        <div class="opt-warning opt-warning-<?= $activeWarning['level'] ?? 'warning' ?>" style="margin-top:0.25rem; padding:0.3rem 0.5rem; border-radius:6px; font-size:0.55rem; line-height:1.3; display:flex; align-items:flex-start; gap:0.35rem;
                                            <?php if (($activeWarning['level'] ?? '') === 'danger'): ?>background:rgba(239,68,68,0.12); border:1px solid rgba(239,68,68,0.3); color:#fca5a5;
                                            <?php elseif (($activeWarning['level'] ?? '') === 'info'): ?>background:rgba(59,130,246,0.1); border:1px solid rgba(59,130,246,0.25); color:#93c5fd;
                                            <?php else: ?>background:rgba(245,158,11,0.12); border:1px solid rgba(245,158,11,0.3); color:#fcd34d;
                                            <?php endif; ?>">
                                            <i class="fas <?= ($activeWarning['level'] ?? '') === 'danger' ? 'fa-triangle-exclamation' : (($activeWarning['level'] ?? '') === 'info' ? 'fa-circle-info' : 'fa-circle-exclamation') ?> rbs7-d954ac9a"></i>
                                            <span><?= htmlspecialchars($activeWarning['message'] ?? '') ?></span>
                                        </div>
                                    <?php endif; ?>
                                </div>

                                <!-- Input -->
                                <div class="rbs7-350bf4f6">
                                    <?php if ($format === 'onoff'): ?>
                                        <!-- Toggle Switch -->
                                        <label class="rbs7-c4667a84">
                                            <input type="hidden" name="<?= $fieldName ?>" value="0">
                                            <input type="checkbox" name="<?= $fieldName ?>" id="opt_<?= htmlspecialchars($optId) ?>"
                                                value="1" <?= $optVal === '1' ? 'checked' : '' ?> class="rb-toggle" onchange="markDirty(); this.nextElementSibling.textContent=this.checked?'On':'Off'">
                                            <span class="rbs7-4dc05622"><?= $optVal === '1' ? 'On' : 'Off' ?></span>
                                        </label>

                                    <?php elseif ($format === 'textarea'): ?>
                                        <textarea name="<?= $fieldName ?>" id="opt_<?= htmlspecialchars($optId) ?>"
                                            class="form-control rbs7-327a76a8" rows="3" oninput="markDirty()"
                                           
                                            placeholder="<?= htmlspecialchars($defaultVal ?? $label) ?>"><?= htmlspecialchars($optVal) ?></textarea>

                                    <?php elseif ($format === 'spinbox'): ?>
                                        <input type="number" name="<?= $fieldName ?>" id="opt_<?= htmlspecialchars($optId) ?>"
                                            value="<?= htmlspecialchars($optVal) ?>" step="1" class="form-control rbs7-f3917f63" oninput="markDirty()"
                                            <?= $minVal !== null ? 'min="' . htmlspecialchars($minVal) . '"' : '' ?>
                                            <?= $maxVal !== null ? 'max="' . htmlspecialchars($maxVal) . '"' : '' ?>
                                           
                                            placeholder="<?= htmlspecialchars($defaultVal ?? '') ?>">

                                    <?php elseif ($format === 'select'): ?>
                                        <?php
                                        $selectOpts = [];
                                        if ($subOpts) {
                                            $decoded = json_decode($subOpts, true);
                                            if (is_array($decoded)) {
                                                // JSON array: ["val1","val2"] or {"key":"label"}
                                                if (array_is_list($decoded)) {
                                                    foreach ($decoded as $sv) $selectOpts[$sv] = $sv;
                                                } else {
                                                    $selectOpts = $decoded;
                                                }
                                            }
                                        }
                                        ?>
                                        <select name="<?= $fieldName ?>" id="opt_<?= htmlspecialchars($optId) ?>"
                                            class="form-control rbs7-2411033e" onchange="markDirty()">
                                            <?php foreach ($selectOpts as $sVal => $sLabel): ?>
                                                <option value="<?= htmlspecialchars((string)$sVal) ?>" <?= $optVal === (string)$sVal ? 'selected' : '' ?>><?= htmlspecialchars($sLabel) ?></option>
                                            <?php endforeach; ?>
                                        </select>

                                    <?php elseif ($format === 'dropdown'): ?>
                                        <?php
                                        $dropOpts = [];
                                        if ($subOpts === 'TIMEZONE_DYNAMIC') {
                                            foreach (($dynamicData['timezones'] ?? []) as $tz) {
                                                $dropOpts[$tz['id']] = $tz['title'];
                                            }
                                        } elseif (str_starts_with($subOpts, 'ENTITY_DYNAMIC:')) {
                                            $entityType = substr($subOpts, strlen('ENTITY_DYNAMIC:'));
                                            foreach (($dynamicData[$entityType] ?? []) as $row) {
                                                $dropOpts[(string)$row['id']] = $row['title'];
                                            }
                                        } elseif ($subOpts && str_contains($subOpts, '|')) {
                                            foreach (explode('|', $subOpts) as $dOpt) {
                                                $parts = explode(':', $dOpt, 2);
                                                $dropOpts[trim($parts[0])] = trim($parts[1] ?? $parts[0]);
                                            }
                                        }
                                        ?>
                                        <select name="<?= $fieldName ?>" id="opt_<?= htmlspecialchars($optId) ?>" class="form-control rbs7-4d14681b"
                                            class="form-control text-xs" onchange="markDirty()">
                                            <?php foreach ($dropOpts as $dVal => $dLabel): ?>
                                                <option value="<?= htmlspecialchars((string)$dVal) ?>" <?= $optVal === (string)$dVal ? 'selected' : '' ?>><?= htmlspecialchars($dLabel) ?></option>
                                            <?php endforeach; ?>
                                        </select>

                                    <?php elseif ($format === 'color'): ?>
                                        <div class="flex items-center gap-2">
                                            <input class="rbs7-97937d56" type="color" name="<?= $fieldName ?>" id="opt_<?= htmlspecialchars($optId) ?>"
                                                value="<?= htmlspecialchars($optVal ?: '#ff5722') ?>" onchange="markDirty(); document.getElementById('color_val_<?= htmlspecialchars($optId) ?>').textContent=this.value"
                                               >
                                            <code id="color_val_<?= htmlspecialchars($optId) ?>" class="text-[0.6rem] text-dim"><?= htmlspecialchars($optVal ?: '#ff5722') ?></code>
                                        </div>

                                    <?php elseif ($format === 'url'): ?>
                                        <div class="rbs7-c451fdb0">
                                            <i class="fas fa-link rbs7-d164c530"></i>
                                            <input type="url" name="<?= $fieldName ?>" id="opt_<?= htmlspecialchars($optId) ?>"
                                                value="<?= htmlspecialchars($optVal) ?>" class="form-control rbs7-cc002efa" oninput="markDirty()"
                                                placeholder="https://...">
                                        </div>

                                    <?php elseif ($format === 'email'): ?>
                                        <div class="rbs7-c451fdb0">
                                            <i class="fas fa-envelope rbs7-d164c530"></i>
                                            <input type="email" name="<?= $fieldName ?>" id="opt_<?= htmlspecialchars($optId) ?>"
                                                value="<?= htmlspecialchars($optVal) ?>" class="form-control rbs7-cc002efa" oninput="markDirty()"
                                                placeholder="admin@example.com">
                                        </div>

                                    <?php elseif ($format === 'password'): ?>
                                        <div class="rbs7-c451fdb0">
                                            <i class="fas fa-lock rbs7-d164c530"></i>
                                            <input type="password" name="<?= $fieldName ?>" id="opt_<?= htmlspecialchars($optId) ?>"
                                                value="<?= htmlspecialchars($optVal) ?>" class="form-control rbs7-cc002efa" oninput="markDirty()"
                                                placeholder="••••••••"
                                                autocomplete="off">
                                            <button class="rbs7-1e4189f0" type="button" onclick="togglePasswordVis(this)">
                                                <i class="fas fa-eye"></i>
                                            </button>
                                        </div>

                                    <?php else: /* textbox default */ ?>
                                        <input type="text" name="<?= $fieldName ?>" id="opt_<?= htmlspecialchars($optId) ?>"
                                            value="<?= htmlspecialchars($optVal) ?>" class="form-control rbs7-4a5f0402" oninput="markDirty()"
                                           
                                            placeholder="<?= htmlspecialchars($defaultVal ?? $label) ?>">
                                    <?php endif; ?>

                                    <?php if ($defaultVal !== null && $defaultVal !== '' && $optVal !== $defaultVal): ?>
                                        <button type="button" onclick="resetToDefault('<?= htmlspecialchars($optId) ?>', '<?= htmlspecialchars(addslashes($defaultVal)) ?>')"
                                            class="text-[0.5rem] text-dim hover:text-[var(--color-primary-400)] mt-1 transition-colors rbs7-d088caea">
                                            <i class="fas fa-undo rbs7-a2376a69"></i>
                                            <?= $p('admin_options_reset_default') ?>
                                            <span class="rbs7-8bf9f212">(<?= htmlspecialchars($defaultVal) ?>)</span>
                                        </button>
                                    <?php endif; ?>


                                </div>
                            </div>
                        <?php endforeach; ?>
                    </div>
                </div>
            <?php endforeach; ?>

            <!-- Sticky Save Bar -->
            <div class="card rbs7-52494d1b" id="saveBar"
               >
                <button type="submit" class="btn btn-primary btn-sm">
                    <i class="fas fa-save mr-1"></i> <?= $p('admin_options_save') ?>
                </button>
                <a href="/admin/options" class="btn btn-ghost btn-sm"><?= $p('admin_options_cancel') ?></a>
                <span class="rbs7-08737bd8" id="dirtyBadge">
                    <i class="fas fa-circle-exclamation mr-1"></i> <?= $p('admin_options_unsaved') ?>
                </span>
                <span class="rbs7-3154a76d">
                    <?= count($groupNames) ?> <?= $p('admin_options_stat_groups') ?> · <?= $total ?> <?= $p('admin_options_items') ?>
                </span>
            </div>
        </div>
    </div>
</form>
</rax:if>

<style>
/* Toggle switch */
.rb-toggle {
    -webkit-appearance: none;
    appearance: none;
    width: 38px;
    height: 20px;
    background: rgba(255,255,255,0.12);
    border-radius: 999px;
    position: relative;
    cursor: pointer;
    transition: background 0.25s ease;
    flex-shrink: 0;
    border: none;
    box-shadow: inset 0 0 0 1.5px rgba(255,255,255,0.25);
    outline: none;
}
.rb-toggle::after {
    content: '';
    position: absolute;
    top: 2px;
    left: 2px;
    width: 16px;
    height: 16px;
    background: #fff;
    border-radius: 50%;
    box-shadow: 0 1px 3px rgba(0,0,0,0.3);
    transition: transform 0.25s ease;
}
.rb-toggle:checked {
    background: rgba(34,197,94,0.7);
    box-shadow: inset 0 0 0 1.5px rgba(34,197,94,0.5);
}
.rb-toggle:checked::after {
    transform: translateX(18px);
}
.rb-toggle:focus-visible {
    box-shadow: 0 0 0 2px rgba(255,87,34,0.4);
}
/* Search & filter */
.opt-item.opt-hidden { display:none !important; }
.opt-item.opt-highlight { background: rgba(255,87,34,0.06) !important; }
#optSearch:focus { border-color: var(--color-primary-500); box-shadow: 0 0 0 2px rgba(255,87,34,0.12); }
/* Alert info */
.alert-info { background: rgba(59,130,246,0.1); border: 1px solid rgba(59,130,246,0.3); color: #93c5fd; border-radius: 0.5rem; padding: 0.75rem 1rem; font-size: 0.8rem; }
/* Dependency hidden */
.opt-dep-hidden { opacity: 0.3; pointer-events: none; max-height: 0; overflow: hidden; padding: 0 !important; border: none !important; margin: 0; transition: all 0.3s ease; }
</style>

<script>
var isDirty = false;
function markDirty() {
    isDirty = true;
    var badge = document.getElementById('dirtyBadge');
    if (badge) badge.style.display = 'inline';
}

// Tab switching with URL hash persistence — attached to window for inline onclick access
window.switchOptGroup = function switchOptGroup(name, pushHash) {
    document.querySelectorAll('.opt-panel').forEach(function(p) { p.style.display = 'none'; });
    var panel = document.getElementById('panel_' + name);
    if (panel) panel.style.display = 'block';
    document.querySelectorAll('.opt-tab-link').forEach(function(t) {
        t.style.background = 'transparent';
        t.style.borderLeftColor = 'transparent';
        t.style.color = 'inherit';
        t.classList.remove('active-tab');
    });
    var tab = document.getElementById('tab_' + name);
    if (tab) {
        tab.style.background = 'rgba(255,87,34,0.06)';
        tab.style.borderLeftColor = 'var(--color-primary-500)';
        tab.style.color = 'var(--color-primary-400)';
        tab.classList.add('active-tab');
    }
    // Update URL hash (skip on initial load)
    if (pushHash !== false) {
        history.replaceState(null, '', '#' + name);
    }
}

// Search/filter
function filterOptions(q) {
    q = q.toLowerCase().trim();
    if (!q) {
        document.querySelectorAll('.opt-item').forEach(function(el) {
            el.classList.remove('opt-hidden', 'opt-highlight');
        });
        document.querySelectorAll('.opt-panel').forEach(function(p) { p.style.display = 'none'; });
        var first = document.querySelector('.opt-panel');
        if (first) first.style.display = 'block';
        document.querySelectorAll('.opt-tab-link').forEach(function(t, i) {
            t.style.display = 'flex';
            if (i === 0) {
                t.style.background = 'rgba(255,87,34,0.06)';
                t.style.borderLeftColor = 'var(--color-primary-500)';
                t.style.color = 'var(--color-primary-400)';
            }
        });
        return;
    }
    document.querySelectorAll('.opt-panel').forEach(function(p) { p.style.display = 'block'; });
    document.querySelectorAll('.opt-item').forEach(function(el) {
        var label = el.dataset.label || '';
        if (label.includes(q)) {
            el.classList.remove('opt-hidden');
            el.classList.add('opt-highlight');
        } else {
            el.classList.add('opt-hidden');
            el.classList.remove('opt-highlight');
        }
    });
};

// Unsaved changes warning
window.addEventListener('beforeunload', function(e) {
    if (isDirty) { e.preventDefault(); e.returnValue = ''; }
});
document.getElementById('optForm')?.addEventListener('submit', function() { isDirty = false; });

// Password toggle
function togglePasswordVis(btn) {
    var inp = btn.parentElement.querySelector('input');
    if (inp.type === 'password') { inp.type = 'text'; btn.innerHTML = '<i class="fas fa-eye-slash"></i>'; }
    else { inp.type = 'password'; btn.innerHTML = '<i class="fas fa-eye"></i>'; }
}

// Reset to default — client-side immediate update
function resetToDefault(optId, defaultVal) {
    var el = document.getElementById('opt_' + optId);
    if (!el) return;
    if (el.type === 'checkbox') {
        el.checked = defaultVal === '1';
        var span = el.nextElementSibling;
        if (span) span.textContent = el.checked ? 'On' : 'Off';
    } else {
        el.value = defaultVal;
    }
    markDirty();
    applyWarnings();
    applyDependencies();
}

// === DEPENDENCY SYSTEM ===
function applyDependencies() {
    document.querySelectorAll('.opt-item[data-depends-on]').forEach(function(el) {
        var parentId = el.dataset.dependsOn;
        var requiredValue = el.dataset.dependsValue;
        var condition = el.dataset.dependsCondition || 'eq';
        var parentEl = document.getElementById('opt_' + parentId);
        if (!parentEl) return;
        var parentVal = parentEl.type === 'checkbox' ? (parentEl.checked ? '1' : '0') : parentEl.value;
        var show = false;
        if (condition === 'eq') show = (parentVal === requiredValue);
        else if (condition === 'not_empty') show = (parentVal.trim() !== '');
        if (show) { el.classList.remove('opt-dep-hidden'); }
        else { el.classList.add('opt-dep-hidden'); }
    });
}

// Bind dependency triggers
function bindDependencyTriggers() {
    var parentIds = new Set();
    document.querySelectorAll('.opt-item[data-depends-on]').forEach(function(el) {
        parentIds.add(el.dataset.dependsOn);
    });
    parentIds.forEach(function(pid) {
        var parentEl = document.getElementById('opt_' + pid);
        if (parentEl) {
            parentEl.addEventListener('change', applyDependencies);
            parentEl.addEventListener('input', applyDependencies);
        }
    });
}

// === WARNING SYSTEM (CLIENT-SIDE LIVE) ===
function applyWarnings() {
    // Re-evaluate on value change for onoff toggles
    // Warning banners are server-rendered, but we can hide/show them dynamically
}



// Initialize on load — restore tab from URL hash
document.addEventListener('DOMContentLoaded', function() {
    var hash = location.hash.replace('#', '');
    if (hash && document.getElementById('panel_' + hash)) {
        switchOptGroup(hash, false);
    }
    applyDependencies();
    bindDependencyTriggers();
});

// Handle browser back/forward
window.addEventListener('hashchange', function() {
    var hash = location.hash.replace('#', '');
    if (hash && document.getElementById('panel_' + hash)) {
        switchOptGroup(hash, false);
    }
});
</script>