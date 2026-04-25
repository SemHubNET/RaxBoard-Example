<rax:extends template="admin/layout" />

<rax:php>
$isEdit = isset($node) && $node !== null;
$pageTitle = $isEdit ? ($p('admin_node_edit') ?? 'Edit Node') : ($p('admin_node_add') ?? 'Add Node');
$adminPage = 'nodes';
</rax:php>

<rax:if is="isset($error) && $error">
<div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i> <?= htmlspecialchars($error) ?></div>
</rax:if>

<div class="flex items-center mb-4">
    <a href="/admin/nodes" class="btn btn-ghost btn-sm mr-3"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_back') ?? 'Back' ?></a>
    <h2 class="text-lg font-semibold"><?= htmlspecialchars($pageTitle) ?></h2>
</div>

<form method="POST" action="<?= htmlspecialchars($formAction) ?>" enctype="multipart/form-data">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

    <div class="card">
        <div class="px-5 py-3 border-b border-[var(--color-border-dark)]">
            <h3 class="text-sm font-semibold"><i class="fas fa-info-circle mr-1 text-[var(--color-primary-400)]"></i> <?= $p('admin_node_details') ?? 'Node Details' ?></h3>
        </div>

        <div class="p-5 space-y-4">
            <!-- Node Type -->
            <?php if (!$isEdit): ?>
            <div>
                <label class="block text-sm font-medium mb-1"><?= $p('admin_node_type') ?? 'Node Type' ?></label>
                <div class="flex gap-3">
                    <?php
                    $types = [
                        'category' => ['label' => $p('admin_node_type_category') ?? 'Category', 'icon' => 'fa-folder', 'desc' => $p('admin_node_type_category_desc') ?? 'Groups forums together'],
                        'forum' => ['label' => $p('admin_node_type_forum') ?? 'Forum', 'icon' => 'fa-comments', 'desc' => $p('admin_node_type_forum_desc') ?? 'Contains topics and posts'],
                    ];
                    foreach ($types as $typeKey => $type):
                    ?>
                    <label class="flex items-center gap-2 px-4 py-3 rounded-lg border border-[var(--color-border-dark)] cursor-pointer transition-all
                                  has-[:checked]:bg-[var(--color-primary-500)]/10 has-[:checked]:border-[var(--color-primary-500)]
                                  hover:border-[var(--color-primary-400)]">
                        <input type="radio" name="node_type_id" value="<?= $typeKey ?>"
                               <?= ($selectedType ?? 'category') === $typeKey ? 'checked' : '' ?>
                               class="sr-only">
                        <i class="fas <?= $type['icon'] ?> text-lg"></i>
                        <div>
                            <span class="text-sm font-medium"><?= $type['label'] ?></span>
                            <p class="text-[0.6rem] text-dim"><?= $type['desc'] ?></p>
                        </div>
                    </label>
                    <?php endforeach; ?>
                </div>
            </div>
            <?php else: ?>
            <input type="hidden" name="node_type_id" value="<?= htmlspecialchars($node->nodeTypeId) ?>">
            <?php endif; ?>

            <!-- Title -->
            <div>
                <label for="node_title" class="block text-sm font-medium mb-1"><?= $p('admin_node_title') ?? 'Title' ?> <span class="text-red-400">*</span></label>
                <input type="text" id="node_title" name="title" required
                       value="<?= htmlspecialchars($isEdit ? $node->title : '') ?>"
                       class="form-control w-full"
                       placeholder="<?= $p('admin_node_title_placeholder') ?? 'Enter node title' ?>">
            </div>

            <!-- Slug -->
            <div>
                <label for="node_slug" class="block text-sm font-medium mb-1"><?= $p('admin_node_slug') ?? 'URL Slug' ?></label>
                <div class="flex items-center gap-2">
                    <span class="text-sm text-dim">/</span>
                    <input type="text" id="node_slug" name="node_name"
                           value="<?= htmlspecialchars($isEdit ? ($node->nodeName ?? '') : '') ?>"
                           class="form-control w-64 font-mono text-sm"
                           placeholder="auto" pattern="[a-z0-9-]*">
                </div>
                <p class="text-[0.6rem] text-dim mt-1"><?= $p('admin_node_slug_help') ?? 'Lowercase letters, numbers and hyphens. Leave empty to auto-generate.' ?></p>
            </div>

            <!-- Description -->
            <div>
                <label for="node_desc" class="block text-sm font-medium mb-1"><?= $p('admin_node_description') ?? 'Description' ?></label>
                <textarea id="node_desc" name="description" rows="3" class="form-control w-full"
                          placeholder="<?= $p('admin_node_desc_placeholder') ?? 'Optional description' ?>"><?= htmlspecialchars($isEdit ? $node->description : '') ?></textarea>
            </div>

            <!-- Parent Node -->
            <div>
                <label for="node_parent" class="block text-sm font-medium mb-1"><?= $p('admin_node_parent') ?? 'Parent Node' ?></label>
                <select id="node_parent" name="parent_id" class="form-control w-full">
                    <option value="0">(<?= $p('admin_none') ?? 'None' ?> — root level)</option>
                    <?php foreach ($parentNodes ?? [] as $pn):
                        $indent = str_repeat('— ', $pn->depth);
                        $selected = ($selectedParentId ?? 0) === $pn->id;
                        $disabled = $isEdit && $pn->id === $node->id;
                    ?>
                    <option value="<?= $pn->id ?>" <?= $selected ? 'selected' : '' ?> <?= $disabled ? 'disabled' : '' ?>>
                        <?= $indent ?><?= htmlspecialchars($pn->title) ?> [<?= $pn->getTypeLabel() ?>]
                    </option>
                    <?php endforeach; ?>
                </select>
            </div>

            <!-- Display Order -->
            <div>
                <label for="node_order" class="block text-sm font-medium mb-1"><?= $p('admin_node_display_order') ?? 'Display Order' ?></label>
                <input type="number" id="node_order" name="display_order"
                       value="<?= $isEdit ? $node->displayOrder : 0 ?>"
                       class="form-control w-32" min="0">
            </div>

            <!-- Node Icon Picker -->
            <?php if ($isEdit): ?>
            <?php
                $__iconType = $node->iconType ?? 'default';
                $__iconValue = $node->iconValue ?? '';
            ?>
            <div>
                <label class="block text-sm font-medium mb-2">
                    <i class="fas fa-palette mr-1 rbs7-035cc887"></i>
                    <?= $p('admin_node_icon') ?? 'Node Icon' ?>
                </label>

                <div class="flex gap-3 mb-3">
                    <?php
                    $iconModes = [
                        'default' => ['label' => $p('admin_node_icon_default') ?? 'Default', 'icon' => 'fa-magic'],
                        'fa' => ['label' => $p('admin_node_icon_fa') ?? 'FontAwesome Icon', 'icon' => 'fa-font-awesome'],
                        'image' => ['label' => $p('admin_node_icon_image') ?? 'Upload Image', 'icon' => 'fa-image'],
                    ];
                    foreach ($iconModes as $modeKey => $mode):
                    ?>
                    <label class="flex items-center gap-2 px-4 py-2.5 rounded-lg border border-[var(--color-border-dark)] cursor-pointer transition-all
                                  has-[:checked]:bg-[var(--color-primary-500)]/10 has-[:checked]:border-[var(--color-primary-500)]
                                  hover:border-[var(--color-primary-400)]">
                        <input type="radio" name="icon_type" value="<?= $modeKey ?>"
                               <?= $__iconType === $modeKey ? 'checked' : '' ?>
                               class="sr-only" onchange="toggleIconSection(this.value)">
                        <i class="fas <?= $mode['icon'] ?> text-sm"></i>
                        <span class="text-xs font-medium"><?= $mode['label'] ?></span>
                    </label>
                    <?php endforeach; ?>
                </div>

                <!-- FA Icon Grid -->
                <div id="icon-section-fa" class="icon-section" style="display:<?= $__iconType === 'fa' ? 'block' : 'none' ?>;">
                    <input type="text" id="icon-search" class="form-control w-full mb-2 text-sm" placeholder="<?= $p('admin_node_icon_search') ?? 'Search icons...' ?>" oninput="filterIcons(this.value)">
                    <div class="flex items-center gap-2 mb-3">
                        <input type="text" id="icon-manual-input" class="form-control flex-1 text-sm font-mono"
                               placeholder="fa-rocket" value="<?= htmlspecialchars($__iconType === 'fa' ? $__iconValue : '') ?>"
                               oninput="manualFaIcon(this.value)">
                        <span id="icon-manual-preview" class="w-9 h-9 rounded-lg border border-[var(--color-border-dark)] flex items-center justify-center">
                            <?php if ($__iconType === 'fa' && $__iconValue): ?>
                                <i class="fas <?= htmlspecialchars($__iconValue) ?> text-sm"></i>
                            <?php else: ?>
                                <i class="fas fa-circle text-sm text-dim"></i>
                            <?php endif; ?>
                        </span>
                    </div>
                    <input type="hidden" name="icon_fa_class" id="icon_fa_class" value="<?= htmlspecialchars($__iconType === 'fa' ? $__iconValue : '') ?>">
                    <div class="rbs7-f40d592f" id="icon-grid">
                        <?php
                        $faIcons = [
                            'fa-comments','fa-folder','fa-rocket','fa-star','fa-heart','fa-fire','fa-bolt','fa-shield-halved',
                            'fa-gamepad','fa-code','fa-laptop-code','fa-bug','fa-camera','fa-music','fa-film','fa-palette',
                            'fa-book','fa-graduation-cap','fa-trophy','fa-medal','fa-gem','fa-crown','fa-wand-magic-sparkles','fa-lightbulb',
                            'fa-globe','fa-map-marker-alt','fa-plane','fa-car','fa-bicycle','fa-utensils','fa-coffee','fa-beer-mug-empty',
                            'fa-football','fa-basketball','fa-baseball','fa-chess','fa-dice','fa-puzzle-piece','fa-headphones','fa-microphone',
                            'fa-tv','fa-desktop','fa-mobile-screen','fa-tablet-screen-button','fa-database','fa-server','fa-cloud','fa-lock',
                            'fa-users','fa-user-tie','fa-briefcase','fa-building','fa-store','fa-shopping-cart','fa-tags','fa-chart-line',
                            'fa-newspaper','fa-pen-nib','fa-scroll','fa-photo-film','fa-video','fa-image','fa-icons','fa-face-smile',
                        ];
                        foreach ($faIcons as $fIcon):
                        ?>
                        <button type="button" class="icon-pick-btn" style="display:flex;align-items:center;justify-content:center;width:36px;height:36px;border-radius:8px;border:1.5px solid var(--color-border-dark);transition:all .15s;<?= ($__iconType === 'fa' && $__iconValue === $fIcon) ? 'outline:2px solid var(--color-primary-500);outline-offset:1px;background:rgba(99,102,241,.1);' : '' ?>"
                                data-icon="<?= $fIcon ?>" title="<?= $fIcon ?>"
                                onclick="selectFaIcon(this, '<?= $fIcon ?>')"
                                onmouseover="this.style.borderColor='var(--color-primary-500)'"
                                onmouseout="if(!this.classList.contains('selected'))this.style.borderColor='var(--color-border-dark)'">
                            <i class="fas <?= $fIcon ?> text-sm"></i>
                        </button>
                        <?php endforeach; ?>
                    </div>
                    <?php if ($__iconType === 'fa' && $__iconValue): ?>
                    <p class="text-xs text-dim mt-2"><?= $p('admin_node_icon_selected') ?? 'Selected' ?>: <i class="fas <?= htmlspecialchars($__iconValue) ?> ml-1"></i> <code class="text-[0.6rem]"><?= htmlspecialchars($__iconValue) ?></code></p>
                    <?php endif; ?>
                </div>

                <!-- Image Upload -->
                <div id="icon-section-image" class="icon-section" style="display:<?= $__iconType === 'image' ? 'block' : 'none' ?>;">
                    <?php if ($__iconType === 'image' && $__iconValue): ?>
                    <div class="mb-3 flex items-center gap-3">
                        <img src="/data/uploads/node_icons/<?= htmlspecialchars($__iconValue) ?>" class="w-12 h-12 rounded-lg object-cover border border-[var(--color-border-dark)]" alt="Current icon">
                        <span class="text-xs text-dim"><?= $p('admin_node_icon_current') ?? 'Current icon' ?></span>
                    </div>
                    <?php endif; ?>
                    <div class="flex items-center gap-3">
                        <label class="flex items-center gap-2 px-4 py-2.5 rounded-lg border border-dashed border-[var(--color-border-dark)] cursor-pointer hover:border-[var(--color-primary-500)] transition-all">
                            <i class="fas fa-cloud-upload-alt text-sm rbs7-035cc887"></i>
                            <span class="text-xs font-medium"><?= $p('admin_node_icon_upload') ?? 'Choose Image' ?></span>
                            <input type="file" name="icon_image" accept="image/jpeg,image/png,image/gif,image/webp" class="hidden" onchange="previewIconImage(this)">
                        </label>
                        <img id="icon-preview" src="" class="w-10 h-10 rounded-lg object-cover border border-[var(--color-border-dark)] hidden" alt="Preview">
                    </div>
                    <p class="text-[0.6rem] text-dim mt-1"><?= $p('admin_node_icon_upload_help') ?? 'Max 2MB. JPG, PNG, GIF, WebP, SVG.' ?></p>
                </div>

                <!-- Default info -->
                <div id="icon-section-default" class="icon-section" style="display:<?= $__iconType === 'default' ? 'block' : 'none' ?>;">
                    <p class="text-xs text-dim"><i class="fas <?= $node->getTypeIcon() ?> mr-1"></i> <?= $p('admin_node_icon_auto') ?? 'Uses automatic icon based on node type.' ?></p>
                </div>
            </div>
            <?php endif; ?>

<script>
function toggleIconSection(mode) {
    document.querySelectorAll('.icon-section').forEach(s => s.style.display = 'none');
    const el = document.getElementById('icon-section-' + mode);
    if (el) el.style.display = 'block';
}
function selectFaIcon(btn, icon) {
    document.querySelectorAll('.icon-pick-btn').forEach(b => {
        b.classList.remove('selected');
        b.style.outline = 'none';
        b.style.background = '';
        b.style.borderColor = 'var(--color-border-dark)';
    });
    btn.classList.add('selected');
    btn.style.outline = '2px solid var(--color-primary-500)';
    btn.style.outlineOffset = '1px';
    btn.style.background = 'rgba(99,102,241,.1)';
    document.getElementById('icon_fa_class').value = icon;
    document.getElementById('icon-manual-input').value = icon;
    document.getElementById('icon-manual-preview').innerHTML = '<i class="fas ' + icon + ' text-sm"></i>';
}
function manualFaIcon(val) {
    val = val.trim().toLowerCase();
    if (val && !val.startsWith('fa-')) val = 'fa-' + val;
    document.getElementById('icon_fa_class').value = val;
    document.getElementById('icon-manual-preview').innerHTML = '<i class="fas ' + val + ' text-sm"></i>';
    document.querySelectorAll('.icon-pick-btn').forEach(b => {
        const match = b.dataset.icon === val;
        b.classList.toggle('selected', match);
        b.style.outline = match ? '2px solid var(--color-primary-500)' : 'none';
        b.style.outlineOffset = match ? '1px' : '';
        b.style.background = match ? 'rgba(99,102,241,.1)' : '';
    });
}
function filterIcons(q) {
    q = q.toLowerCase();
    document.querySelectorAll('.icon-pick-btn').forEach(b => {
        b.style.display = b.dataset.icon.includes(q) ? '' : 'none';
    });
}
function previewIconImage(input) {
    const preview = document.getElementById('icon-preview');
    if (input.files && input.files[0]) {
        const reader = new FileReader();
        reader.onload = e => { preview.src = e.target.result; preview.classList.remove('hidden'); };
        reader.readAsDataURL(input.files[0]);
    }
}
</script>

<style>
.node-icon-img { width: 18px; height: 18px; object-fit: cover; border-radius: 4px; }
</style>

            <!-- Forum Type Selector (only for forum nodes) -->
            <?php
            $__nodeType = $isEdit ? ($node->nodeTypeId ?? 'category') : ($_GET['type'] ?? 'category');
            $__forumTypeId = $forumTypeId ?? 'discussion';
            ?>
            <?php if ($__nodeType === 'forum'): ?>
            <div>
                <label for="forum_type_id" class="block text-sm font-medium mb-1">
                    <i class="fas fa-layer-group mr-1 rbs7-035cc887"></i>
                    <?= $p('admin_node_forum_type') ?? 'Forum Type' ?>
                </label>
                <select id="forum_type_id" name="forum_type_id" class="form-control w-full">
                    <option value="discussion" <?= $__forumTypeId === 'discussion' ? 'selected' : '' ?>>
                        <?= $p('admin_node_type_discussion') ?? 'Discussion' ?>
                    </option>
                    <option value="question" <?= $__forumTypeId === 'question' ? 'selected' : '' ?>>
                        <?= $p('admin_node_type_question') ?? 'Question & Answer' ?>
                    </option>
                    <option value="article" <?= $__forumTypeId === 'article' ? 'selected' : '' ?>>
                        <?= $p('admin_node_type_article') ?? 'Article / Blog' ?>
                    </option>
                    <option value="poll" <?= $__forumTypeId === 'poll' ? 'selected' : '' ?>>
                        <?= $p('admin_node_type_poll') ?? 'Poll / Survey' ?>
                    </option>
                </select>
                <p class="text-[0.6rem] text-dim mt-1">
                    <?= $p('admin_node_forum_type_help') ?? 'Discussion: standard forum. Q&A: answers can be voted and accepted. Article: blog-style posts with pinned first post. Poll: each thread contains a poll with voting options.' ?>
                </p>
            </div>
            <?php endif; ?>
        </div>
    </div>

    <!-- Save Bar -->
    <div class="sticky bottom-0 card p-4 mt-4 flex items-center gap-3 border-t-2 border-[var(--color-primary-500)] rbs7-6c4d507a"
        >
        <button type="submit" class="btn btn-primary">
            <i class="fas fa-save mr-1"></i> <?= $isEdit ? ($p('admin_node_update') ?? 'Update Node') : ($p('admin_node_create') ?? 'Create Node') ?>
        </button>
        <a href="/admin/nodes" class="btn btn-ghost"><?= $p('admin_cancel') ?? 'Cancel' ?></a>
    </div>
</form>

<?php
// ── Permission Matrix (only for forum-type nodes in edit mode) ──
$__permDefs = $permDefinitions ?? [];
$__groups = $groups ?? [];
$__forumPerms = $forumPermissions ?? [];
if ($isEdit && ($node->nodeTypeId ?? '') === 'forum' && !empty($__permDefs) && !empty($__groups)):
?>
<form method="POST" action="/admin/nodes/<?= $node->id ?>/permissions" class="mt-6">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

    <div class="card">
        <div class="px-5 py-3 border-b border-[var(--color-border-dark)]">
            <h3 class="text-sm font-semibold">
                <i class="fas fa-shield-halved mr-1 text-[var(--color-primary-400)]"></i>
                <?= $p('admin_node_permissions') ?? 'Forum Permissions' ?>
            </h3>
            <p class="text-[0.65rem] text-dim mt-0.5"><?= $p('admin_node_permissions_help') ?? 'Override global group permissions for this specific forum. "Unset" inherits from global settings.' ?></p>
        </div>

        <div class="overflow-x-auto">
            <table class="w-full text-xs">
                <thead>
                    <tr class="border-b border-[var(--color-border-dark)]">
                        <th class="text-left px-4 py-2.5 font-semibold text-dim w-[220px]"><?= $p('admin_node_permission_col') ?? 'Permission' ?></th>
                        <?php foreach ($__groups as $g):
                            $gid = is_object($g) ? $g->id : ($g['id'] ?? 0);
                            $gtitle = is_object($g) ? $g->title : ($g['title'] ?? '');
                        ?>
                        <th class="text-center px-2 py-2.5 font-semibold text-dim min-w-[100px]"><?= htmlspecialchars($gtitle) ?></th>
                        <?php endforeach; ?>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($__permDefs as $def):
                        $pk = $def['permission_key'];
                        $label = ucwords(str_replace(['.', '_'], [' › ', ' '], $pk));
                        $desc = $def['description'] ?? '';
                    ?>
                    <tr class="border-b border-[var(--color-border-dark)] hover:bg-white/[0.02] transition-colors">
                        <td class="px-4 py-2" title="<?= htmlspecialchars($desc) ?>">
                            <span class="font-medium"><?= htmlspecialchars($label) ?></span>
                            <?php if ($desc): ?>
                            <p class="text-[0.6rem] text-dim leading-tight mt-0.5"><?= htmlspecialchars($desc) ?></p>
                            <?php endif; ?>
                        </td>
                        <?php foreach ($__groups as $g):
                            $gid = is_object($g) ? (int)$g->id : (int)($g['id'] ?? 0);
                            $current = $__forumPerms[$gid][$pk] ?? 'unset';
                        ?>
                        <td class="text-center px-2 py-2">
                            <div class="inline-flex gap-1 items-center">
                                <label class="perm-radio" title="<?= $p('admin_perm_allow') ?>">
                                    <input type="radio" name="permissions[<?= $gid ?>][<?= htmlspecialchars($pk) ?>]"
                                           value="allow" <?= $current === 'allow' ? 'checked' : '' ?>>
                                    <span class="perm-pill perm-allow"><i class="fas fa-check"></i></span>
                                </label>
                                <label class="perm-radio" title="<?= $p('admin_perm_deny') ?>">
                                    <input type="radio" name="permissions[<?= $gid ?>][<?= htmlspecialchars($pk) ?>]"
                                           value="deny" <?= $current === 'deny' ? 'checked' : '' ?>>
                                    <span class="perm-pill perm-deny"><i class="fas fa-times"></i></span>
                                </label>
                                <label class="perm-radio" title="<?= $p('admin_perm_unset') ?>">
                                    <input type="radio" name="permissions[<?= $gid ?>][<?= htmlspecialchars($pk) ?>]"
                                           value="unset" <?= $current === 'unset' ? 'checked' : '' ?>>
                                    <span class="perm-pill perm-unset"><i class="fas fa-minus"></i></span>
                                </label>
                            </div>
                        </td>
                        <?php endforeach; ?>
                    </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>

        <div class="px-5 py-3 border-t border-[var(--color-border-dark)] flex items-center gap-3">
            <button type="submit" class="btn btn-primary btn-sm">
                <i class="fas fa-shield-check mr-1"></i> <?= $p('admin_save_permissions') ?? 'Save Permissions' ?>
            </button>
            <span class="text-[0.65rem] text-dim">
                <i class="fas fa-check text-emerald-400 mr-0.5"></i> <?= $p('admin_perm_allow') ?? 'Allow' ?>
                <i class="fas fa-times text-red-400 ml-2 mr-0.5"></i> <?= $p('admin_perm_deny') ?? 'Deny' ?>
                <i class="fas fa-minus text-gray-500 ml-2 mr-0.5"></i> <?= $p('admin_perm_unset') ?? 'Unset (inherit)' ?>
            </span>
        </div>
    </div>
</form>

<style>
    .perm-radio input { position: absolute; opacity: 0; width: 0; height: 0; }
    .perm-radio { cursor: pointer; position: relative; }
    .perm-pill {
        display: inline-flex; align-items: center; justify-content: center;
        width: 28px; height: 28px; border-radius: 6px;
        font-size: 0.7rem;
        border: 1.5px solid var(--color-border, #d1d5db);
        background: var(--color-surface, #fff);
        color: var(--color-text-dim, #9ca3af);
        transition: all .2s ease;
    }
    .perm-radio input:checked + .perm-allow {
        background: #dcfce7; border-color: #16a34a; color: #15803d;
        box-shadow: 0 0 0 2px rgba(22,163,74,.15);
    }
    .perm-radio input:checked + .perm-deny {
        background: #fee2e2; border-color: #dc2626; color: #b91c1c;
        box-shadow: 0 0 0 2px rgba(220,38,38,.15);
    }
    .perm-radio input:checked + .perm-unset {
        background: #f3f4f6; border-color: #9ca3af; color: #6b7280;
    }
    .perm-pill:hover { border-color: var(--color-primary, #6366f1); }

    /* Dark theme overrides */
    [data-theme="dark"] .perm-pill,
    .dark .perm-pill {
        background: #1e2030;
        border-color: rgba(255,255,255,.1);
        color: #5a6178;
    }
    [data-theme="dark"] .perm-radio input:checked + .perm-allow,
    .dark .perm-radio input:checked + .perm-allow {
        background: rgba(16,185,129,.15); border-color: #10b981; color: #34d399;
        box-shadow: 0 0 8px rgba(16,185,129,.25);
    }
    [data-theme="dark"] .perm-radio input:checked + .perm-deny,
    .dark .perm-radio input:checked + .perm-deny {
        background: rgba(239,68,68,.15); border-color: #ef4444; color: #f87171;
        box-shadow: 0 0 8px rgba(239,68,68,.25);
    }
    [data-theme="dark"] .perm-radio input:checked + .perm-unset,
    .dark .perm-radio input:checked + .perm-unset {
        background: rgba(107,114,128,.15); border-color: #6b7280; color: #9ca3af;
    }
</style>
<?php endif; ?>
