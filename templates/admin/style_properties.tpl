<rax:extends template="admin/layout" />

<rax:php>
$styleId = (int) ($style['id'] ?? 0);
$pageTitle = $p('admin_style_properties') . ': ' . htmlspecialchars($style['title'] ?? '');
$adminPage = 'styles';
</rax:php>

<rax:if is="isset($saved) && $saved">
<div class="alert alert-success mb-4 rbs7-40babefa">
    <i class="fas fa-check-circle mr-1"></i> <?= $p('admin.prop_saved') ?>
</div>
<style>@keyframes fadeOut { to { opacity:0; height:0; margin:0; padding:0; overflow:hidden; } }</style>
<script>history.replaceState(null, '', location.pathname);</script>
</rax:if>
<rax:if is="isset($error) && $error">
<div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i> <?= htmlspecialchars($error) ?></div>
</rax:if>

<rax:php>
$total = 0;
foreach ($groups ?? [] as $g) $total += count($g['properties'] ?? []);
$groupNames = array_keys($groups ?? []);
$firstGroup = $groupNames[0] ?? '';
$icons = [
    'basic'=>'fa-cog','logo'=>'fa-image','palette'=>'fa-palette','color'=>'fa-droplet',
    'typography'=>'fa-font','spacing'=>'fa-ruler-combined','surface'=>'fa-layer-group',
    'text'=>'fa-align-left','header'=>'fa-window-maximize','footer'=>'fa-window-minimize',
    'button'=>'fa-square','form'=>'fa-keyboard','card'=>'fa-clone','badge'=>'fa-certificate',
    'message'=>'fa-message','animation'=>'fa-wand-magic-sparkles','widget'=>'fa-puzzle-piece',
    'auth'=>'fa-lock','breadcrumb'=>'fa-route','content'=>'fa-file-lines',
    'forum_node'=>'fa-comments','profile'=>'fa-user-circle','sub_bar'=>'fa-grip-lines',
    'thread_list'=>'fa-list-ul',
];
$colors = [
    'palette'=>'#8b5cf6','surface'=>'#3b82f6','text'=>'#f59e0b','typography'=>'#ec4899',
    'spacing'=>'#14b8a6','header'=>'#6366f1','footer'=>'#64748b','button'=>'#22c55e',
    'form'=>'#0ea5e9','card'=>'#f97316','badge'=>'#a855f7','message'=>'#06b6d4',
    'logo'=>'#e11d48','basic'=>'#6b7280','color'=>'#ef4444','animation'=>'#d946ef',
    'widget'=>'#10b981','auth'=>'#f43f5e','breadcrumb'=>'#78716c','content'=>'#0891b2',
    'forum_node'=>'#2563eb','profile'=>'#7c3aed','sub_bar'=>'#475569','thread_list'=>'#059669',
];
$groupTitles = [
    'basic'=>'General Settings','logo'=>'Logo','palette'=>'Color Palette','color'=>'Status Colors',
    'typography'=>'Typography','spacing'=>'Spacing & Layout','surface'=>'Surfaces',
    'text'=>'Text Colors','header'=>'Header & Navigation','footer'=>'Footer',
    'button'=>'Buttons','form'=>'Forms & Inputs','card'=>'Cards','badge'=>'Badges',
    'message'=>'Messages & Content','animation'=>'Animations','widget'=>'Widgets & Sidebar',
    'auth'=>'Authentication Pages','breadcrumb'=>'Breadcrumbs','content'=>'Content Area',
    'forum_node'=>'Forum Nodes','profile'=>'Profile Page','sub_bar'=>'Sub Navigation Bar',
    'thread_list'=>'Thread List',
];
</rax:php>

<rax:if is="empty($groups)">
<div class="card p-8 text-center text-sm text-dim">
    <i class="fas fa-sliders text-2xl mb-2 block"></i>
    <?= $p('admin_no_properties') ?>
</div>
<rax:else />
<form method="POST" action="/admin/styles/<?= $styleId ?>/properties/save" id="propForm" enctype="multipart/form-data">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

<rax:php>
$__uploadableProps = ['logoUrl','logoDarkUrl','faviconUrl','emailLogoUrl','touchIconUrl'];
</rax:php>

    <div class="rbs7-c798dcf6">
        <!-- LEFT: Sidebar -->
        <div class="card rbs7-46410c3d">
            <div class="rbs7-118cacf9">
                <div class="rbs7-fb4d8202">
                    <span class="rbs7-5f31465a"><?= $p('admin.prop_groups') ?></span>
                    <span class="badge badge-sm rbs7-a3420541"><?= $total ?> <?= $p('admin.prop_count_suffix') ?></span>
                </div>
            </div>
            <nav class="rbs7-c1570872" id="groupNav">
                <rax:foreach loop="$groups as $groupName => $groupData">
                <a href="#" class="prop-nav-link rbs7-aaa710ec"
                   data-group="<?= htmlspecialchars($groupName) ?>"
                   onclick="switchGroup('<?= htmlspecialchars($groupName) ?>'); return false;"
                  >
                    <i class="fas <?= $icons[$groupName] ?? 'fa-sliders' ?>" style="width:16px; text-align:center; font-size:0.65rem; color:<?= $colors[$groupName] ?? '#6b7280' ?>;"></i>
                    <span class="rbs7-da5cd676"><?= htmlspecialchars($groupTitles[$groupName] ?? $groupData['group']['title'] ?: $groupName) ?></span>
                    <span class="rbs7-da80162d"><?= count($groupData['properties'] ?? []) ?></span>
                </a>
                </rax:foreach>
            </nav>
        </div>

        <!-- RIGHT: Property Panels -->
        <div>
            <rax:foreach loop="$groups as $groupName => $groupData">
            <div class="prop-panel" id="panel_<?= htmlspecialchars($groupName) ?>"
                 style="display:<?= $groupName === $firstGroup ? 'block' : 'none' ?>;">
                <!-- Group Header -->
                <div class="card rbs7-327aabd2">
                    <div style="padding:0.75rem 1.25rem; border-bottom:1px solid var(--color-border-dark); background:linear-gradient(135deg, <?= $colors[$groupName] ?? '#6b7280' ?>08, transparent);">
                        <div class="rbs7-149d7433">
                            <div style="width:28px; height:28px; border-radius:6px; background:<?= $colors[$groupName] ?? '#6b7280' ?>15; display:flex; align-items:center; justify-content:center;">
                                <i class="fas <?= $icons[$groupName] ?? 'fa-sliders' ?>" style="font-size:0.7rem; color:<?= $colors[$groupName] ?? '#6b7280' ?>;"></i>
                            </div>
                            <div>
                                <h3 class="rbs7-9a78173a"><?= htmlspecialchars($groupTitles[$groupName] ?? $groupData['group']['title'] ?: $groupName) ?></h3>
                                <rax:if is="!empty($groupData['group']['description'])">
                                <p class="rbs7-308e13d0"><?= htmlspecialchars($groupData['group']['description']) ?></p>
                                </rax:if>
                            </div>
                            <span class="rbs7-3154a76d"><?= count($groupData['properties'] ?? []) ?> <?= $p('admin.prop_properties') ?></span>
                        </div>
                    </div>

                    <!-- Properties List -->
                    <div>
                        <rax:php>
                        // ── Light→Dark property pair mapping ──
                        $lightToDark = [
                            'lightBackground' => 'darkBg',
                            'surfaceBg' => 'darkBg',
                            'surfaceRaised' => 'darkSurface',
                            'surfaceOverlay' => 'darkElevated',
                            'textPrimary' => 'textDarkPrimary',
                            'textSecondary' => 'textDarkSecondary',
                            'cardBg' => 'cardDarkBg',
                            'cardBorder' => 'cardDarkBorder',
                            'inputBg' => 'inputDarkBg',
                            'inputBorder' => 'inputDarkBorder',
                            'borderColor' => 'borderColorDark',
                        ];
                        $darkToLight = array_flip($lightToDark);
                        $propValuesByName = [];
                        foreach ($groupData['properties'] as $_pp) {
                            $propValuesByName[$_pp['property_name']] = $_pp;
                        }
                        </rax:php>
                        <rax:foreach loop="$groupData['properties'] as $idx => $prop">
                        <rax:php>
                            $propName = $prop['property_name'];

                            // Skip dark pair props shown inline with light partner
                            if (isset($darkToLight[$propName]) && isset($propValuesByName[$darkToLight[$propName]])) {
                                $__skipProp = true;
                            } else {
                                $__skipProp = false;
                            }

                            if (!$__skipProp) {
                                $fieldName = 'properties[' . htmlspecialchars($propName) . ']';
                                $darkFieldName = 'dark_properties[' . htmlspecialchars($propName) . ']';
                                $rawVal = $prop['property_value'] ?? '';
                                $vType = $prop['value_type'] ?? 'string';
                                $meta = is_string($rawVal) ? json_decode($rawVal, true) : null;
                                if ($meta && isset($meta['value'])) {
                                    $title = $meta['title'] ?? $propName;
                                    $desc = $meta['description'] ?? '';
                                    $value = $meta['value'];
                                    $darkValue = $meta['dark_value'] ?? '';
                                } else {
                                    $title = $propName;
                                    $desc = '';
                                    $value = is_string($rawVal) ? trim($rawVal, '"') : (string)$rawVal;
                                    $darkValue = '';
                                }
                                if (is_array($value)) $value = json_encode($value);

                                $cleanTitle = preg_replace('/^Light:\s*/i', '', $title);

                                $pairedDarkName = $lightToDark[$propName] ?? null;
                                $pairedDarkValue = '';
                                if ($pairedDarkName && isset($propValuesByName[$pairedDarkName])) {
                                    $darkProp = $propValuesByName[$pairedDarkName];
                                    $darkRaw = $darkProp['property_value'] ?? '';
                                    $darkMeta = is_string($darkRaw) ? json_decode($darkRaw, true) : null;
                                    if ($darkMeta && isset($darkMeta['value'])) {
                                        $pairedDarkValue = is_array($darkMeta['value']) ? json_encode($darkMeta['value']) : (string)$darkMeta['value'];
                                    } else {
                                        $pairedDarkValue = is_string($darkRaw) ? trim($darkRaw, '"') : (string)$darkRaw;
                                    }
                                }

                                if ($meta && !empty($meta['type'])) {
                                    $vType = $meta['type'];
                                }
                                $selectOpts = ($meta['options'] ?? []);
                                $radioOpts = [];
                                if ($vType === 'radio' && !empty($prop['value_parameters'])) {
                                    foreach (explode('|', $prop['value_parameters']) as $opt) {
                                        $parts = explode('=', $opt, 2);
                                        if (count($parts) === 2) $radioOpts[trim($parts[0])] = trim($parts[1]);
                                    }
                                }
                                $isColor = $vType === 'color';
                                $zebra = $idx % 2 === 0 ? '' : 'background:rgba(255,255,255,0.01);';
                            }
                        </rax:php>
                        <rax:if is="!$__skipProp">
                        <div style="display:flex; align-items:flex-start; gap:0.75rem; padding:0.65rem 1.25rem; border-bottom:1px solid rgba(255,255,255,0.04); <?= $zebra ?> transition:background 0.1s;" onmouseenter="this.style.background='rgba(99,102,241,0.03)'" onmouseleave="this.style.background='<?= $zebra ?>'">
                            <!-- Label -->
                            <div class="rbs7-bc2d464d">
                                <label class="rbs7-2454ab2b" for="prop_<?= htmlspecialchars($propName) ?>">
                                    <?= htmlspecialchars($pairedDarkName ? $cleanTitle : $title) ?>
                                </label>
                                <rax:if is="$desc">
                                <p class="rbs7-69a9a450"><?= htmlspecialchars($desc) ?></p>
                                </rax:if>
                                <code class="rbs7-fc8b4539"><?= htmlspecialchars($propName) ?><?= $pairedDarkName ? ' + ' . htmlspecialchars($pairedDarkName) : '' ?></code>
                            </div>

                            <!-- Input -->
                            <div class="rbs7-1df3f058">

                                <rax:if is="$isColor && $pairedDarkName && $pairedDarkValue !== ''">
                                <!-- COLOR: Paired Light + Dark dual picker -->
                                <div class="rbs7-e84186d6">
                                    <!-- Light value -->
                                    <div class="rbs7-149d7433">
                                        <i class="fas fa-sun rbs7-da3f966c" title="<?= $p('admin.prop_light_mode') ?>"></i>
                                        <div class="rbs7-e020d368">
                                            <input class="rbs7-e1eafdbc" type="color" id="cpick_<?= htmlspecialchars($propName) ?>"
                                                   value="<?= htmlspecialchars(preg_match('/^#[0-9a-fA-F]{3,8}$/', $value) ? $value : '#000000') ?>"
                                                  
                                                   oninput="document.getElementById('prop_<?= htmlspecialchars($propName) ?>').value=this.value; document.getElementById('prev_<?= htmlspecialchars($propName) ?>').style.background=this.value">
                                        </div>
                                        <input type="text" id="prop_<?= htmlspecialchars($propName) ?>"
                                               name="<?= $fieldName ?>" value="<?= htmlspecialchars($value) ?>"
                                               class="form-control rbs7-82b9b5d8"
                                               oninput="try{document.getElementById('cpick_<?= htmlspecialchars($propName) ?>').value=this.value; document.getElementById('prev_<?= htmlspecialchars($propName) ?>').style.background=this.value}catch(e){}">
                                        <div id="prev_<?= htmlspecialchars($propName) ?>" style="width:20px; height:20px; border-radius:4px; border:1px solid var(--color-border-dark); flex-shrink:0; background:<?= htmlspecialchars($value) ?>;" title="<?= $p('admin.prop_light_preview') ?>"></div>
                                    </div>
                                    <!-- Dark value -->
                                    <div class="rbs7-149d7433">
                                        <i class="fas fa-moon rbs7-d10c5440" title="<?= $p('admin.prop_dark_mode') ?>"></i>
                                        <div class="rbs7-e020d368">
                                            <input class="rbs7-da43df79" type="color" id="dcpick_<?= htmlspecialchars($propName) ?>"
                                                   value="<?= htmlspecialchars(preg_match('/^#[0-9a-fA-F]{3,8}$/', $pairedDarkValue) ? $pairedDarkValue : '#000000') ?>"
                                                  
                                                   oninput="document.getElementById('dprop_<?= htmlspecialchars($propName) ?>').value=this.value; document.getElementById('dprev_<?= htmlspecialchars($propName) ?>').style.background=this.value">
                                        </div>
                                        <input type="text" id="dprop_<?= htmlspecialchars($propName) ?>"
                                               name="properties[<?= htmlspecialchars($pairedDarkName) ?>]" value="<?= htmlspecialchars($pairedDarkValue) ?>"
                                               class="form-control rbs7-8d863793"
                                               oninput="try{document.getElementById('dcpick_<?= htmlspecialchars($propName) ?>').value=this.value; document.getElementById('dprev_<?= htmlspecialchars($propName) ?>').style.background=this.value}catch(e){}">
                                        <div id="dprev_<?= htmlspecialchars($propName) ?>" style="width:20px; height:20px; border-radius:4px; border:1px solid rgba(129,140,248,0.3); flex-shrink:0; background:<?= htmlspecialchars($pairedDarkValue) ?>;" title="<?= $p('admin.prop_dark_preview') ?>"></div>
                                    </div>
                                </div>

                                <rax:elseif is="$isColor" />
                                <!-- COLOR: No paired dark prop -->
                                <div class="rbs7-e84186d6">
                                    <div class="rbs7-149d7433">
                                        <i class="fas fa-sun rbs7-da3f966c" title="<?= $p('admin.prop_light_mode') ?>"></i>
                                        <div class="rbs7-e020d368">
                                            <input class="rbs7-e1eafdbc" type="color" id="cpick_<?= htmlspecialchars($propName) ?>"
                                                   value="<?= htmlspecialchars(preg_match('/^#[0-9a-fA-F]{3,8}$/', $value) ? $value : '#000000') ?>"
                                                  
                                                   oninput="document.getElementById('prop_<?= htmlspecialchars($propName) ?>').value=this.value; document.getElementById('prev_<?= htmlspecialchars($propName) ?>').style.background=this.value">
                                        </div>
                                        <input type="text" id="prop_<?= htmlspecialchars($propName) ?>"
                                               name="<?= $fieldName ?>" value="<?= htmlspecialchars($value) ?>"
                                               class="form-control rbs7-82b9b5d8"
                                               oninput="try{document.getElementById('cpick_<?= htmlspecialchars($propName) ?>').value=this.value; document.getElementById('prev_<?= htmlspecialchars($propName) ?>').style.background=this.value}catch(e){}">
                                        <div id="prev_<?= htmlspecialchars($propName) ?>" style="width:20px; height:20px; border-radius:4px; border:1px solid var(--color-border-dark); flex-shrink:0; background:<?= htmlspecialchars($value) ?>;" title="<?= $p('admin.prop_light_preview') ?>"></div>
                                    </div>
                                    <div class="rbs7-149d7433">
                                        <i class="fas fa-moon rbs7-d10c5440" title="<?= $p('admin.prop_dark_mode') ?>"></i>
                                        <div class="rbs7-e020d368">
                                            <input class="rbs7-da43df79" type="color" id="dcpick_<?= htmlspecialchars($propName) ?>"
                                                   value="<?= htmlspecialchars(preg_match('/^#[0-9a-fA-F]{3,8}$/', (string)$darkValue) ? $darkValue : ($value ?: '#000000')) ?>"
                                                  
                                                   oninput="document.getElementById('dprop_<?= htmlspecialchars($propName) ?>').value=this.value; document.getElementById('dprev_<?= htmlspecialchars($propName) ?>').style.background=this.value">
                                        </div>
                                        <input type="text" id="dprop_<?= htmlspecialchars($propName) ?>"
                                               name="<?= $darkFieldName ?>" value="<?= htmlspecialchars((string)$darkValue) ?>"
                                               class="form-control rbs7-8d863793"
                                               placeholder="<?= $p('admin.prop_inherit') ?>"
                                               oninput="try{document.getElementById('dcpick_<?= htmlspecialchars($propName) ?>').value=this.value||'#000000'; document.getElementById('dprev_<?= htmlspecialchars($propName) ?>').style.background=this.value||'transparent'}catch(e){}">
                                        <div id="dprev_<?= htmlspecialchars($propName) ?>" style="width:20px; height:20px; border-radius:4px; border:1px solid rgba(129,140,248,0.3); flex-shrink:0; background:<?= htmlspecialchars($darkValue ?: 'transparent') ?>;" title="<?= $p('admin.prop_dark_preview') ?>"></div>
                                    </div>
                                </div>

                                <rax:elseif is="$vType === 'boolean'" />
                                <!-- BOOLEAN SELECT -->
                                <select class="rbs7-b26ea9a4" name="<?= $fieldName ?>" id="prop_<?= htmlspecialchars($propName) ?>"
                                       >
                                    <option value="1" <?= $value ? 'selected' : '' ?>><?= $p('admin.prop_on') ?></option>
                                    <option value="0" <?= !$value ? 'selected' : '' ?>><?= $p('admin.prop_off') ?></option>
                                </select>

                                <rax:elseif is="$vType === 'select' && !empty($selectOpts)" />
                                <!-- SELECT -->
                                <select class="rbs7-e4b58c68" name="<?= $fieldName ?>" id="prop_<?= htmlspecialchars($propName) ?>"
                                       >
                                    <rax:foreach loop="$selectOpts as $optKey => $optLabel">
                                    <option value="<?= htmlspecialchars((string)$optKey) ?>" <?= (string)$value === (string)$optKey ? 'selected' : '' ?>><?= htmlspecialchars((string)$optLabel) ?></option>
                                    </rax:foreach>
                                </select>

                                <rax:elseif is="$vType === 'radio' && !empty($radioOpts)" />
                                <!-- RADIO -->
                                <div class="rbs7-d6193468">
                                    <rax:foreach loop="$radioOpts as $k => $label">
                                    <label style="display:flex; align-items:center; gap:0.35rem; padding:0.3rem 0.6rem; border-radius:4px; font-size:0.65rem; cursor:pointer; border:1px solid var(--color-border-dark); transition:all 0.15s; <?= $value === $k ? 'background:var(--color-primary-500); color:white; border-color:var(--color-primary-500);' : '' ?>">
                                        <input class="rbs7-cb458930" type="radio" name="<?= $fieldName ?>" value="<?= htmlspecialchars($k) ?>"
                                               <?= $value === $k ? 'checked' : '' ?>
                                              
                                               onchange="this.closest('div').querySelectorAll('label').forEach(l=>{l.style.background='';l.style.color='';l.style.borderColor='var(--color-border-dark)'}); this.parentElement.style.background='var(--color-primary-500)'; this.parentElement.style.color='white'; this.parentElement.style.borderColor='var(--color-primary-500)'">
                                        <span><?= htmlspecialchars($label) ?></span>
                                    </label>
                                    </rax:foreach>
                                </div>

                                <rax:elseif is="$vType === 'text'" />
                                <!-- TEXTAREA -->
                                <textarea id="prop_<?= htmlspecialchars($propName) ?>"
                                          name="<?= $fieldName ?>" class="form-control rbs7-327a76a8" rows="3"
                                         
                                          placeholder="<?= htmlspecialchars($title) ?>"><?= htmlspecialchars($value) ?></textarea>

                                <rax:elseif is="$vType === 'number'" />
                                <!-- NUMBER -->
                                <input type="number" id="prop_<?= htmlspecialchars($propName) ?>"
                                       name="<?= $fieldName ?>" value="<?= htmlspecialchars($value) ?>"
                                       step="any" class="form-control rbs7-ffdbc807"
                                      >

                                <rax:elseif is="$vType === 'unit'" />
                                <!-- UNIT -->
                                <div class="rbs7-5d08c609">
                                    <input type="text" id="prop_<?= htmlspecialchars($propName) ?>"
                                           name="<?= $fieldName ?>" value="<?= htmlspecialchars($value) ?>"
                                           class="form-control rbs7-e99f7979"
                                          
                                           placeholder="16px">
                                    <span class="rbs7-0f751537"><?= $p('admin.prop_unit_hint') ?></span>
                                </div>

                                <rax:else />
                                <!-- STRING -->
                                <input type="text" id="prop_<?= htmlspecialchars($propName) ?>"
                                       name="<?= $fieldName ?>" value="<?= htmlspecialchars($value) ?>"
                                       class="form-control rbs7-4a5f0402"
                                       placeholder="<?= htmlspecialchars($title) ?>">
                                </rax:if>

                                <!-- File Upload Widget for logo properties -->
                                <rax:if is="in_array($propName, $__uploadableProps)">
                                <div class="rbs7-84e8dff3">
                                    <!-- Current preview -->
                                    <rax:if is="$value !== '' && $value !== '0'">
                                    <div class="rbs7-3b97dda2">
                                        <img class="rbs7-b0e7beeb" src="<?= htmlspecialchars($value) ?>"
                                             alt="<?= htmlspecialchars($title) ?>"
                                            
                                             onerror="this.parentElement.innerHTML='<i class=\'fas fa-image\' style=\'font-size:0.7rem; color:var(--color-text-dim); position:absolute; top:50%; left:50%; transform:translate(-50%,-50%)\'></i>'">
                                    </div>
                                    </rax:if>
                                    <!-- Upload input -->
                                    <label class="rbs7-e4f48089"
                                           onmouseenter="this.style.borderColor='var(--color-primary-400)';this.style.color='var(--color-primary-400)'"
                                           onmouseleave="this.style.borderColor='var(--color-border-dark)';this.style.color='var(--color-text-dim)'"
                                           id="uploadLabel_<?= htmlspecialchars($propName) ?>">
                                        <i class="fas fa-cloud-arrow-up rbs7-7c189427"></i>
                                        <span><?= $p('admin.prop_upload_file') ?></span>
                                        <input class="rbs7-cb458930" type="file" name="upload_<?= htmlspecialchars($propName) ?>"
                                               accept=".png,.jpg,.jpeg,.gif,.svg,.ico,.webp"
                                              
                                               onchange="var lbl=document.getElementById('uploadLabel_<?= htmlspecialchars($propName) ?>'); var fn=this.files[0]?this.files[0].name:''; lbl.querySelector('span').textContent=fn||'<?= addslashes($p('admin.prop_upload_file')) ?>'; if(fn)lbl.style.borderColor='var(--color-success)';lbl.style.color=fn?'var(--color-success)':'var(--color-text-dim)'">
                                    </label>
                                    <span class="rbs7-0f751537">PNG, JPG, SVG, ICO, WebP · max 2MB</span>
                                </div>
                                </rax:if>

                            </div>
                        </div>
                        </rax:if>
                        </rax:foreach>
                    </div>
                </div>
            </div>
            </rax:foreach>

            <!-- Extra CSS Panel -->
            <div class="card rbs7-f8ffc32f">
                <div class="rbs7-dff379c1">
                    <div class="rbs7-149d7433">
                        <div class="rbs7-c3ffd60b">
                            <i class="fas fa-code rbs7-c7e99a27"></i>
                        </div>
                        <div>
                            <h3 class="rbs7-9a78173a"><?= $p('admin_style_extra_css') ?></h3>
                            <p class="rbs7-308e13d0"><?= $p('admin_style_extra_css_desc') ?></p>
                        </div>
                    </div>
                </div>
                <div class="rbs7-1a9d540d">
                    <textarea name="extra_css" rows="10"
                              class="form-control w-full rbs7-81fed4e5"
                             
                              placeholder="/* Custom CSS for this style */&#10;.my-class { color: var(--primary); }"
                              spellcheck="false"><?= htmlspecialchars($extraCss ?? '') ?></textarea>
                </div>
            </div>

            <!-- Sticky Save Bar -->
            <div class="card rbs7-52494d1b">
                <button type="submit" class="btn btn-primary rbs7-4dc05622">
                    <i class="fas fa-save mr-1"></i> <?= $p('admin_save_properties') ?>
                </button>
                <a href="/admin/styles" class="btn btn-ghost rbs7-4dc05622"><?= $p('admin_cancel') ?></a>
                <span class="rbs7-7fc7b6aa">
                    <?= count($groups ?? []) ?> <?= $p('admin.prop_groups') ?> · <?= $total ?> <?= $p('admin.prop_properties') ?>
                </span>
            </div>
        </div>
    </div>
</form>
</rax:if>

<script>
function switchGroup(name) {
    document.querySelectorAll('.prop-panel').forEach(function(p) { p.style.display = 'none'; });
    var target = document.getElementById('panel_' + name);
    if (target) target.style.display = 'block';
    document.querySelectorAll('.prop-nav-link').forEach(function(a) {
        if (a.dataset.group === name) {
            a.style.borderLeftColor = 'var(--color-primary-500)';
            a.style.background = 'rgba(99,102,241,0.06)';
            a.style.fontWeight = '600';
            a.style.color = 'var(--color-primary-400)';
        } else {
            a.style.borderLeftColor = 'transparent';
            a.style.background = '';
            a.style.fontWeight = '';
            a.style.color = '';
        }
    });
    // Persist in URL hash
    if (history.replaceState) {
        history.replaceState(null, '', '#' + name);
    } else {
        location.hash = name;
    }
}
document.addEventListener('DOMContentLoaded', function() {
    // Restore from hash or use first group
    var hash = location.hash.replace('#', '');
    var target = hash && document.getElementById('panel_' + hash) ? hash : '<?= htmlspecialchars($firstGroup) ?>';
    switchGroup(target);
});
</script>
