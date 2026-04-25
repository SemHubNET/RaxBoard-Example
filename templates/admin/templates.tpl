<rax:extends template="admin/layout" />

<rax:php>
    $styleId = (int) ($style['id'] ?? 0);
    $pageTitle = $p('admin.style_templates') . ': ' . htmlspecialchars($style['title'] ?? '');
    $adminPage = 'styles';
</rax:php>

<!-- Alerts -->
<rax:if is="isset($saved) && $saved">
    <div class="alert alert-success mb-4"><i class="fas fa-circle-check"></i>
        <?= $p('admin.saved_success') ?></div>
</rax:if>
<rax:if is="isset($deleted) && $deleted">
    <div class="alert alert-success mb-4"><i class="fas fa-circle-check"></i>
        <?= $p('admin.deleted_success') ?></div>
</rax:if>
<rax:if is="isset($reverted) && $reverted">
    <div class="alert alert-success mb-4"><i class="fas fa-clock-rotate-left"></i>
        <?= $p('admin.tmpl_reverted') ?? 'Template reverted successfully.' ?></div>
</rax:if>
<rax:if is="isset($error) && $error">
    <div class="alert alert-danger mb-4"><i class="fas fa-circle-exclamation"></i> <?= htmlspecialchars($error) ?></div>
</rax:if>

<!-- Header + Actions -->
<div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 mb-4">
    <div></div>
    <div class="flex flex-wrap gap-2">
        <!-- Search -->
        <form action="/admin/styles/<?= $styleId ?>/templates" method="GET" class="flex gap-1">
            <div class="relative">
                <i class="fas fa-magnifying-glass absolute left-2.5 top-1/2 -translate-y-1/2 text-dim text-xs"></i>
                <input type="text" name="q" class="form-control form-control-sm pl-7 w-96"
                    placeholder="<?= $p('admin.tmpl_search') ?>" value="<?= htmlspecialchars($query ?? '') ?>">
            </div>
            <select name="type" class="form-control form-control-sm w-24">
                <option value=""><?= $p('admin.tmpl_all_types') ?></option>
                <option value="public" <?= ($currentType ?? '') === 'public' ? 'selected' : '' ?>>
                    <?= $p('admin.tmpl_type_public') ?>
                </option>
                <option value="admin" <?= ($currentType ?? '') === 'admin' ? 'selected' : '' ?>>
                    <?= $p('admin.tmpl_type_admin') ?>
                </option>
                <option value="email" <?= ($currentType ?? '') === 'email' ? 'selected' : '' ?>>
                    <?= $p('admin.tmpl_type_email') ?>
                </option>
            </select>
            <?php if (!empty($addons)): ?>
            <select name="addon" class="form-control form-control-sm w-48">
                <option value=""><?= $p('admin.tmpl_all_addons') ?></option>
                <?php foreach ($addons as $addon): ?>
                <option value="<?= htmlspecialchars($addon['addon_id']) ?>" <?= ($currentAddon ?? '') === $addon['addon_id'] ? 'selected' : '' ?>>
                    <?= htmlspecialchars($addon['addon_id']) ?>
                </option>
                <?php endforeach; ?>
            </select>
            <?php endif; ?>
            <label class="inline-flex items-center gap-1.5 px-2.5 py-1 border border-[var(--color-border-dark)] rounded text-xs cursor-pointer hover:border-[var(--color-primary-500)]" title="<?= $p('admin.tmpl_modified_only') ?? 'Show only modified templates' ?>">
                <input type="checkbox" name="modified" value="1" <?= !empty($modifiedOnly) ? 'checked' : '' ?> onchange="this.form.submit()">
                <i class="fas fa-pen-fancy text-[0.55rem] rbs7-c9e34862"></i>
                <span><?= $p('admin.tmpl_modified_only_btn') ?? 'Modified' ?></span>
            </label>
            <button type="submit" class="btn btn-sm btn-ghost"><i class="fas fa-search"></i></button>
        </form>
        <a href="/admin/styles/<?= $styleId ?>/templates/add" class="btn btn-sm btn-primary"><i
                class="fas fa-plus mr-1"></i>
            <?= $p('admin.tmpl_add') ?></a>
        <button type="button" id="tmplImportBtn" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_import_hint') ?? 'Import modified templates from another style' ?>">
            <i class="fas fa-file-import mr-1"></i><?= $p('admin.tmpl_import_btn') ?? 'Import' ?>
        </button>
        <button type="button" id="tmplImportJsonBtn" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_import_json_hint') ?? 'Import a single template from a JSON file' ?>">
            <i class="fas fa-file-code mr-1"></i><?= $p('admin.tmpl_import_json_btn') ?? 'Import JSON' ?>
        </button>
        <button type="button" id="tmplReplaceBtn" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_replace_hint') ?? 'Search and replace across all templates in this style' ?>">
            <i class="fas fa-right-left mr-1"></i><?= $p('admin.tmpl_replace_all_btn') ?? 'Replace' ?>
        </button>
        <button type="button" id="tmplGraphBtn" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_graph_hint') ?? 'View template include dependency graph' ?>">
            <i class="fas fa-diagram-project mr-1"></i><?= $p('admin.tmpl_graph_btn') ?? 'Graph' ?>
        </button>
        <a href="/admin/styles/<?= $styleId ?>/templates/audit" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_audit_hint') ?? 'View template audit log' ?>">
            <i class="fas fa-clipboard-list mr-1"></i><?= $p('admin.tmpl_audit_btn') ?? 'Audit' ?>
        </a>
        <a href="/admin/template-lint-rules" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_lint_rules_link') ?? 'Manage lint rules' ?>">
            <i class="fas fa-shield-halved mr-1"></i><?= $p('admin.tmpl_lint_rules_link') ?? 'Manage lint rules' ?>
        </a>
        <a href="/admin/styles/<?= $styleId ?>/templates/health" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_health_hint') ?? 'Summary signals for this style' ?>">
            <i class="fas fa-heart-pulse mr-1"></i><?= $p('admin.tmpl_health_btn') ?? 'Health' ?>
        </a>
        <a href="/admin/template-tags" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_tags_manage') ?? 'Manage tags' ?>">
            <i class="fas fa-tags mr-1"></i><?= $p('admin.tmpl_tags_manage') ?? 'Manage tags' ?>
        </a>
        <a href="/admin/templates/global-search" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_global_search_hint') ?? 'Regex search across all templates in all styles' ?>">
            <i class="fas fa-magnifying-glass-location mr-1"></i><?= $p('admin.tmpl_global_search_btn') ?? 'Global search' ?>
        </a>
        <a href="/admin/styles/<?= $styleId ?>/templates/bundle-export?modified=1" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_bundle_export_hint') ?? 'Download all templates in this style as a ZIP bundle' ?>">
            <i class="fas fa-file-zipper mr-1"></i><?= $p('admin.tmpl_bundle_export_btn') ?? 'Export bundle' ?>
        </a>
        <button type="button" id="tmplBundleImportBtn" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_bundle_import_hint') ?? 'Import a ZIP bundle previously exported from RaxBoard' ?>">
            <i class="fas fa-file-arrow-up mr-1"></i><?= $p('admin.tmpl_bundle_import_btn') ?? 'Import bundle' ?>
        </button>
        <a href="/admin/template-profiling" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_profiling_hint') ?? 'Render-time profiling dashboard' ?>">
            <i class="fas fa-gauge-high mr-1"></i><?= $p('admin.tmpl_profiling_btn') ?? 'Profiler' ?>
        </a>
        <a href="/admin/template-webhooks" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_webhooks_hint') ?? 'Manage template-change webhook endpoints' ?>">
            <i class="fas fa-plug mr-1"></i><?= $p('admin.tmpl_webhooks_btn') ?? 'Webhooks' ?>
        </a>
        <a href="/admin/template-quality" class="btn btn-sm btn-ghost" title="Template quality gate">
            <i class="fas fa-shield-check mr-1"></i><?= $p('admin.tmpl_quality_btn') ?? 'Quality' ?>
        </a>
        <a href="/admin/template-route-overrides" class="btn btn-sm btn-ghost" title="Per-route template overrides">
            <i class="fas fa-route mr-1"></i><?= $p('admin.tmpl_routes_btn') ?? 'Route overrides' ?>
        </a>
        <a href="/admin/template-ai-settings" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_ai_settings_title') ?? 'AI rewrite settings' ?>">
            <i class="fas fa-wand-magic-sparkles mr-1"></i><?= $p('admin.tmpl_ai_settings_btn') ?? 'AI settings' ?>
        </a>
        <a href="/admin/template-access-log" class="btn btn-sm btn-ghost" title="Template access log">
            <i class="fas fa-user-clock mr-1"></i><?= $p('admin.tmpl_access_log_btn') ?? 'Access log' ?>
        </a>
        <a href="/admin/styles" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i>
            <?= $p('admin_back') ?></a>
    </div>
</div>

<rax:php>
    // ── Folder grouping + icon mapping ──
    $__tmplIcons = [
        'partials/header' => 'fa-window-maximize',
        'partials/footer' => 'fa-window-minimize',
        'partials/sidebar' => 'fa-table-columns',
        'partials/notices' => 'fa-bell',
        'partials/scripts' => 'fa-code',
        'partials/ui_macros' => 'fa-cubes',
        'partials/bbcode_toolbar' => 'fa-text-width',
        'partials/inline_mod_bar' => 'fa-gavel',
        'partials/account_sidebar' => 'fa-bars-staggered',
        'partials/custom_fields_display' => 'fa-rectangle-list',
        'partials/custom_fields_input' => 'fa-rectangle-list',
        'partials/thread_prefix_badge' => 'fa-tags',
        'partials/user_identity' => 'fa-id-card',
        'layouts/main' => 'fa-layer-group',
    ];
    $__tmplIconColors = [
        'partials/header' => 'var(--color-primary-400)',
        'partials/footer' => '#64748b',
        'partials/sidebar' => '#10b981',
        'partials/notices' => '#f59e0b',
        'partials/scripts' => '#0ea5e9',
        'partials/ui_macros' => '#8b5cf6',
        'partials/bbcode_toolbar' => '#ec4899',
        'partials/inline_mod_bar' => '#ef4444',
        'layouts/main' => '#3b82f6',
    ];
    $__folderIcons = [
        '_root_' => ['fa-house', '#94a3b8'],
        'layouts' => ['fa-layer-group', '#3b82f6'],
        'partials' => ['fa-puzzle-piece', 'var(--color-primary-400)'],
        'admin' => ['fa-shield-halved', '#6366f1'],
        'forum' => ['fa-comments', '#22c55e'],
        'thread' => ['fa-message', '#14b8a6'],
        'post' => ['fa-paper-plane', '#0ea5e9'],
        'account' => ['fa-user-gear', '#f59e0b'],
        'auth' => ['fa-lock', '#ef4444'],
        'conversation' => ['fa-envelope', '#ec4899'],
        'profile' => ['fa-id-badge', '#a855f7'],
        'members' => ['fa-users', '#06b6d4'],
        'moderation' => ['fa-gavel', '#dc2626'],
        'notifications' => ['fa-bell', '#f59e0b'],
        'errors' => ['fa-triangle-exclamation', '#ef4444'],
        'install' => ['fa-wrench', '#8b5cf6'],
        'email' => ['fa-at', '#64748b'],
        'search' => ['fa-magnifying-glass', '#06b6d4'],
        'feed' => ['fa-rss', '#f97316'],
        'whats_new' => ['fa-star', '#eab308'],
        'trending' => ['fa-fire', '#f97316'],
        'tags' => ['fa-tags', '#10b981'],
        'help' => ['fa-circle-question', '#64748b'],
        'bookmark' => ['fa-bookmark', '#a855f7'],
        '_styles' => ['fa-palette', '#a855f7'],
    ];

    // Group templates by first path segment
    $__groups = [];
    foreach ($templates as $tmpl) {
        $title = $tmpl['title'] ?? '';
        if (str_contains($title, '/')) {
            $folder = explode('/', $title, 2)[0];
        } else {
            $folder = '_root_';
        }
        $__groups[$folder][] = $tmpl;
    }
    ksort($__groups);
    if (isset($__groups['_root_'])) {
        $rootGroup = $__groups['_root_'];
        unset($__groups['_root_']);
        $__groups = ['_root_' => $rootGroup] + $__groups;
    }
    $totalCount = count($templates);
    $modifiedCount = 0;
    foreach ($templates as $t) {
        if (isset($modifiedIds[(int) ($t['template_id'] ?? 0)])) $modifiedCount++;
    }
</rax:php>

<?php
    $__pinnedTemplates = [];
    if (!empty($pinnedIds ?? [])) {
        foreach ($templates as $t) {
            $tid = (int) ($t['template_id'] ?? 0);
            if (isset($pinnedIds[$tid])) $__pinnedTemplates[] = $t;
        }
    }
?>
<?php if (!empty($__pinnedTemplates)): ?>
<div class="card mb-4">
    <div class="px-4 py-2.5 border-b border-[var(--color-border-dark)] bg-[rgba(99,102,241,0.06)] flex items-center justify-between">
        <h3 class="text-sm font-semibold">
            <i class="fas fa-thumbtack mr-1 rbs7-6fb3ea64"></i>
            <?= $p('admin.tmpl_pinned_section') ?? 'Pinned templates' ?>
            <span class="text-xs text-dim font-normal">(<?= count($__pinnedTemplates) ?>)</span>
        </h3>
        <span class="text-xs text-dim"><?= $p('admin.tmpl_pinned_hint') ?? 'Your quick-access templates' ?></span>
    </div>
    <div>
        <?php foreach ($__pinnedTemplates as $tmpl): ?>
            <?php
                $tid = (int) ($tmpl['template_id'] ?? 0);
                $title = (string) ($tmpl['title'] ?? '');
                $type = (string) ($tmpl['type'] ?? 'public');
                $isFrozenRow = ((int) ($tmpl['is_frozen'] ?? 0)) === 1;
            ?>
            <div class="flex items-center gap-3 px-4 py-2 border-b border-[var(--color-border-dark)] hover:bg-[rgba(99,102,241,0.04)]" data-tid="<?= $tid ?>">
                <i class="fas fa-thumbtack text-xs rbs7-6fb3ea64"></i>
                <a href="/admin/styles/templates/<?= $tid ?>/edit" class="font-mono text-sm flex-1 hover:underline rbs7-6fb3ea64">
                    <?= htmlspecialchars($title) ?>
                </a>
                <?php if ($isFrozenRow): ?>
                    <span class="badge text-[0.6rem] rbs7-f12a72b0"><i class="fas fa-lock rbs7-de2b1fff"></i> <?= $p('admin.tmpl_frozen_badge') ?? 'Frozen' ?></span>
                <?php endif; ?>
                <span class="badge text-[0.6rem] rbs7-a375076a"><?= htmlspecialchars($type) ?></span>
                <button type="button" class="tmpl-unpin-btn btn btn-icon btn-ghost btn-sm" data-tid="<?= $tid ?>" title="Unpin">
                    <i class="fas fa-thumbtack-slash text-xs rbs7-8cd4ae71"></i>
                </button>
            </div>
        <?php endforeach; ?>
    </div>
</div>
<script>
(function () {
    var csrf = '<?= htmlspecialchars($csrf_token ?? '') ?>';
    document.querySelectorAll('.tmpl-unpin-btn').forEach(function (btn) {
        btn.addEventListener('click', function () {
            var fd = new FormData();
            fd.append('_csrf_token', csrf);
            fetch('/admin/styles/templates/' + btn.dataset.tid + '/favorite-toggle', {
                method: 'POST', body: fd, credentials: 'same-origin'
            }).then(function () {
                location.reload();
            });
        });
    });
})();
</script>
<?php endif; ?>

<!-- Toolbar: view mode + expand/collapse + bulk -->
<div class="flex flex-wrap items-center justify-between gap-2 mb-3 px-1">
    <div class="flex items-center gap-2 text-xs text-dim">
        <span><i class="fas fa-layer-group mr-1"></i>
            <?= count($__groups) ?> <?= $p('admin.tmpl_groups') ?? 'groups' ?> · <?= $totalCount ?> <?= $p('admin.tmpl_count') ?? 'templates' ?></span>
        <rax:if is="$modifiedCount > 0">
            <span class="rbs7-c9e34862">· <?= $modifiedCount ?> <?= $p('admin.tmpl_modified_label') ?? 'modified' ?></span>
        </rax:if>
    </div>
    <div class="flex items-center gap-2">
        <button type="button" id="tmplExpandAll" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_expand_all') ?? 'Expand all' ?>">
            <i class="fas fa-angles-down"></i>
        </button>
        <button type="button" id="tmplCollapseAll" class="btn btn-sm btn-ghost" title="<?= $p('admin.tmpl_collapse_all') ?? 'Collapse all' ?>">
            <i class="fas fa-angles-up"></i>
        </button>
        <span id="tmplBulkBar" class="hidden items-center gap-2 pl-2 ml-2 border-l border-[var(--color-border-dark)]">
            <span class="text-xs text-dim"><span id="tmplBulkCount">0</span> <?= $p('admin.tmpl_selected') ?? 'selected' ?></span>
            <button type="button" id="tmplBulkDelete" class="btn btn-sm btn-danger">
                <i class="fas fa-trash mr-1"></i><?= $p('admin.tmpl_bulk_delete') ?? 'Delete' ?>
            </button>
            <button type="button" id="tmplBulkClear" class="btn btn-sm btn-ghost">
                <i class="fas fa-xmark"></i>
            </button>
        </span>
    </div>
</div>

<form id="tmplBulkForm" method="POST" action="/admin/styles/<?= $styleId ?>/templates/bulk-delete" class="hidden">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
    <div id="tmplBulkIds"></div>
</form>

<!-- Template Tree -->
<rax:if is="$totalCount > 0">
    <div id="tmplTree" class="space-y-2">
        <?php foreach ($__groups as $folder => $rows): ?>
            <?php
                [$fIcon, $fColor] = $__folderIcons[$folder] ?? ['fa-folder', 'var(--color-primary-400)'];
                $folderLabel = $folder === '_root_' ? ($p('admin.tmpl_root') ?? 'Root') : $folder;
                $groupModified = 0;
                foreach ($rows as $r) {
                    if (isset($modifiedIds[(int) ($r['template_id'] ?? 0)])) $groupModified++;
                }
                $groupKey = 'tmpl_grp_' . preg_replace('/[^a-z0-9]/i', '_', (string) $folder);
            ?>
            <details class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden tmpl-group" data-group-key="<?= htmlspecialchars($groupKey) ?>" open>
                <summary class="flex items-center gap-3 px-4 py-2.5 cursor-pointer select-none hover:bg-[rgba(255,87,34,0.04)] transition-colors">
                    <i class="fas fa-chevron-right tmpl-group-arrow text-[0.65rem] text-dim transition-transform"></i>
                    <i class="fas <?= $fIcon ?>" style="color:<?= $fColor ?>;"></i>
                    <span class="text-sm font-semibold font-mono"><?= htmlspecialchars($folderLabel) ?></span>
                    <span class="badge text-[0.6rem] rbs7-0e6980c1"><?= count($rows) ?></span>
                    <?php if ($groupModified > 0): ?>
                        <span class="badge text-[0.6rem] rbs7-a433055a"><i class="fas fa-pen-fancy rbs7-de2b1fff"></i> <?= $groupModified ?></span>
                    <?php endif; ?>
                </summary>
                <div class="border-t border-[var(--color-border-dark)]">
                    <?php foreach ($rows as $tmpl): ?>
                        <?php
                            $tid = (int) ($tmpl['template_id'] ?? 0);
                            $type = $tmpl['type'] ?? 'public';
                            $title = $tmpl['title'] ?? '';
                            $isLess = str_ends_with($title, '.less') || str_starts_with($title, '_styles/');
                            $isModified = isset($modifiedIds[$tid]);
                            $isOrphan = isset($orphanIds[$tid]);
                            $badgeColor = $type === 'admin' ? 'badge-info' : ($type === 'email' ? 'badge-warning' : 'badge-success');
                            if ($isLess) {
                                $icon = 'fa-palette';
                                $iconColor = '#a855f7';
                            } else {
                                $icon = $__tmplIcons[$title] ?? 'fa-file-code';
                                $iconColor = $__tmplIconColors[$title] ?? 'var(--color-primary-400)';
                            }
                            $titleColor = $isModified ? 'color:#ef4444;' : '';
                            $leafName = str_contains($title, '/') ? explode('/', $title, 2)[1] : $title;
                        ?>
                        <div class="flex items-center gap-3 px-4 py-2 border-b border-[var(--color-border-dark)] hover:bg-[rgba(255,87,34,0.03)] transition-colors tmpl-row" data-tid="<?= $tid ?>">
                            <label class="inline-flex items-center cursor-pointer" title="<?= $p('admin.tmpl_select') ?? 'Select' ?>">
                                <input type="checkbox" class="tmpl-row-check" value="<?= $tid ?>">
                            </label>
                            <i class="fas <?= $icon ?> text-xs ml-1" style="color:<?= $iconColor ?>;"></i>
                            <div class="flex-1 min-w-0">
                                <p class="text-sm font-semibold truncate font-mono" style="<?= $titleColor ?>">
                                    <?= htmlspecialchars($leafName) ?>
                                </p>
                                <p class="text-[0.6rem] text-dim">
                                    <?= $tmpl['last_edit_date'] ? date('Y-m-d H:i', (int) $tmpl['last_edit_date']) : '-' ?>
                                </p>
                            </div>
                            <?php if ($isModified): ?>
                                <span class="badge text-[0.6rem] rbs7-66fb42ab"><i class="fas fa-pen-fancy rbs7-de2b1fff"></i> Modified</span>
                            <?php endif; ?>
                            <?php if ($isOrphan): ?>
                                <span class="badge text-[0.6rem] rbs7-04c14515" title="<?= $p('admin.tmpl_orphan_hint') ?? 'Not referenced by any other template — may be unused. Verify before deleting.' ?>"><i class="fas fa-unlink rbs7-de2b1fff"></i> <?= $p('admin.tmpl_orphan') ?? 'Orphan' ?></span>
                            <?php endif; ?>
                            <?php if ($isLess): ?>
                                <span class="badge text-[0.6rem] rbs7-314e05b9">LESS</span>
                            <?php endif; ?>
                            <span class="badge <?= $badgeColor ?> text-[0.6rem]"><?= htmlspecialchars($type) ?></span>
                            <?php $__addonId = $tmpl['addon_id'] ?? ''; ?>
                            <?php if ($__addonId !== '' && $__addonId !== null): ?>
                                <span class="badge text-[0.6rem] rbs7-b77adf46"><i class="fas fa-puzzle-piece rbs7-de2b1fff"></i> <?= htmlspecialchars($__addonId) ?></span>
                            <?php endif; ?>
                            <div class="flex items-center gap-1 shrink-0">
                                <a href="/admin/styles/templates/<?= $tid ?>/edit" class="btn btn-icon btn-ghost btn-sm" title="<?= $p('admin.tmpl_edit_btn') ?>">
                                    <i class="fas fa-pen text-xs"></i>
                                </a>
                                <form method="POST" action="/admin/styles/templates/<?= $tid ?>/delete" class="inline"
                                    onsubmit="event.preventDefault();raxConfirm('<?= addslashes($p('admin.tmpl_delete_confirm')) ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                    <button type="submit" class="btn btn-icon btn-ghost btn-sm text-[var(--color-danger)]" title="<?= $p('admin.tmpl_delete') ?>">
                                        <i class="fas fa-trash text-xs"></i>
                                    </button>
                                </form>
                            </div>
                        </div>
                    <?php endforeach; ?>
                </div>
            </details>
        <?php endforeach; ?>
    </div>
    <rax:else />
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl py-8 text-center text-sm text-dim">
        <i class="fas fa-file-code text-2xl mb-2 block"></i>
        <?= $p('admin.style_no_templates') ?>
    </div>
</rax:if>

<style>
    .tmpl-group > summary { list-style: none; }
    .tmpl-group > summary::-webkit-details-marker { display: none; }
    .tmpl-group[open] > summary .tmpl-group-arrow { transform: rotate(90deg); }
    .tmpl-group summary:focus { outline: none; }
    .tmpl-row.tmpl-row-selected { background: rgba(255,87,34,0.08); }
</style>

<script>
(function () {
    var tree = document.getElementById('tmplTree');
    if (!tree) return;
    var LS_KEY = 'raxboard.tmplGroups.<?= $styleId ?>';

    // Restore collapsed state
    try {
        var state = JSON.parse(localStorage.getItem(LS_KEY) || '{}');
        tree.querySelectorAll('.tmpl-group').forEach(function (d) {
            var k = d.dataset.groupKey;
            if (k in state) d.open = !!state[k];
        });
    } catch (e) {}

    tree.addEventListener('toggle', function (e) {
        var d = e.target;
        if (!(d instanceof HTMLDetailsElement) || !d.classList.contains('tmpl-group')) return;
        try {
            var state = JSON.parse(localStorage.getItem(LS_KEY) || '{}');
            state[d.dataset.groupKey] = d.open;
            localStorage.setItem(LS_KEY, JSON.stringify(state));
        } catch (e) {}
    }, true);

    document.getElementById('tmplExpandAll').addEventListener('click', function () {
        tree.querySelectorAll('.tmpl-group').forEach(function (d) { d.open = true; });
    });
    document.getElementById('tmplCollapseAll').addEventListener('click', function () {
        tree.querySelectorAll('.tmpl-group').forEach(function (d) { d.open = false; });
    });

    // Bulk selection
    var bulkBar = document.getElementById('tmplBulkBar');
    var bulkCount = document.getElementById('tmplBulkCount');
    var bulkForm = document.getElementById('tmplBulkForm');
    var bulkIds = document.getElementById('tmplBulkIds');

    function refreshBulk() {
        var boxes = tree.querySelectorAll('.tmpl-row-check:checked');
        bulkCount.textContent = boxes.length;
        if (boxes.length > 0) {
            bulkBar.classList.remove('hidden');
            bulkBar.classList.add('inline-flex');
        } else {
            bulkBar.classList.add('hidden');
            bulkBar.classList.remove('inline-flex');
        }
        tree.querySelectorAll('.tmpl-row').forEach(function (r) {
            var cb = r.querySelector('.tmpl-row-check');
            r.classList.toggle('tmpl-row-selected', cb && cb.checked);
        });
    }

    tree.addEventListener('change', function (e) {
        if (e.target && e.target.classList.contains('tmpl-row-check')) refreshBulk();
    });

    document.getElementById('tmplBulkClear').addEventListener('click', function () {
        tree.querySelectorAll('.tmpl-row-check:checked').forEach(function (c) { c.checked = false; });
        refreshBulk();
    });

    document.getElementById('tmplBulkDelete').addEventListener('click', function () {
        var ids = Array.from(tree.querySelectorAll('.tmpl-row-check:checked')).map(function (c) { return c.value; });
        if (ids.length === 0) return;
        var msg = '<?= addslashes($p('admin.tmpl_bulk_delete_confirm') ?? 'Delete :n selected template(s)? This cannot be undone.') ?>'.replace(':n', ids.length);
        if (window.raxConfirm) {
            window.raxConfirm(msg).then(function (ok) { if (ok) submitBulk(ids); });
        } else {
            if (confirm(msg)) submitBulk(ids);
        }
    });

    function submitBulk(ids) {
        bulkIds.innerHTML = '';
        ids.forEach(function (id) {
            var inp = document.createElement('input');
            inp.type = 'hidden';
            inp.name = 'template_ids[]';
            inp.value = id;
            bulkIds.appendChild(inp);
        });
        bulkForm.submit();
    }
})();
</script>

<!-- Import-from-style modal -->
<div id="tmplImportModal" role="dialog" aria-modal="true" class="hidden rbs7-8fd05dfe">
    <div class="rbs7-2ae13ffc">
        <div class="rbs7-5ea551db">
            <div class="rbs7-c367548a">
                <i class="fas fa-file-import rbs7-6fb3ea64"></i>
                <strong><?= $p('admin.tmpl_import_title') ?? 'Import templates from another style' ?></strong>
            </div>
            <button type="button" id="tmplImportClose" class="btn btn-sm btn-ghost"><i class="fas fa-xmark"></i></button>
        </div>
        <form class="rbs7-76b035e1" id="tmplImportForm" method="POST" action="/admin/styles/<?= $styleId ?>/templates/import">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <div class="rbs7-279bafdb">
                <label class="text-xs text-dim"><?= $p('admin.tmpl_import_source') ?? 'Source style' ?>:</label>
                <select id="tmplImportStyle" name="source_style_id" class="form-control form-control-sm rbs7-c1c4e59e">
                    <option value="">— <?= $p('admin.tmpl_import_pick') ?? 'pick a style' ?> —</option>
                </select>
                <label class="inline-flex items-center gap-1 text-xs text-dim ml-auto">
                    <input type="checkbox" name="overwrite" value="1"> <?= $p('admin.tmpl_import_overwrite') ?? 'Overwrite existing' ?>
                </label>
            </div>
            <div class="rbs7-3041fb8b" id="tmplImportList">
                <div class="rbs7-8cd657ee">
                    <?= $p('admin.tmpl_import_empty') ?? 'Pick a source style to see modified templates.' ?>
                </div>
            </div>
            <div class="rbs7-129c12d4">
                <span class="text-xs text-dim"><span id="tmplImportCount">0</span> <?= $p('admin.tmpl_selected') ?? 'selected' ?></span>
                <div class="rbs7-91294d29">
                    <button type="button" id="tmplImportCancel" class="btn btn-sm btn-ghost"><?= $p('admin_cancel') ?></button>
                    <button type="submit" id="tmplImportSubmit" class="btn btn-sm btn-primary" disabled><i class="fas fa-file-import mr-1"></i> <?= $p('admin.tmpl_import_do') ?? 'Import selected' ?></button>
                </div>
            </div>
        </form>
    </div>
</div>

<script>
(function () {
    var btn = document.getElementById('tmplImportBtn');
    var modal = document.getElementById('tmplImportModal');
    var closeBtn = document.getElementById('tmplImportClose');
    var cancelBtn = document.getElementById('tmplImportCancel');
    var styleSel = document.getElementById('tmplImportStyle');
    var listEl = document.getElementById('tmplImportList');
    var countEl = document.getElementById('tmplImportCount');
    var submitBtn = document.getElementById('tmplImportSubmit');
    if (!btn || !modal) return;

    var styleId = <?= $styleId ?>;

    function show() { modal.classList.remove('hidden'); modal.style.display = 'flex'; }
    function hide() { modal.classList.add('hidden'); modal.style.display = 'none'; }

    function loadStyles() {
        fetch('/admin/styles/' + styleId + '/templates/import-sources', { credentials: 'same-origin' })
            .then(function (r) { return r.json(); })
            .then(function (data) {
                styleSel.innerHTML = '<option value="">— <?= addslashes($p('admin.tmpl_import_pick') ?? 'pick a style') ?> —</option>';
                (data.styles || []).forEach(function (s) {
                    var opt = document.createElement('option');
                    opt.value = s.id;
                    opt.textContent = s.title + ' (#' + s.id + ')';
                    styleSel.appendChild(opt);
                });
            });
    }

    function loadCandidates(sourceId) {
        if (!sourceId) {
            listEl.innerHTML = '<div class="rbs7-8cd657ee"><?= addslashes($p('admin.tmpl_import_empty') ?? 'Pick a source style to see modified templates.') ?></div>';
            updateCount();
            return;
        }
        listEl.innerHTML = '<div class="rbs7-04587f95"><i class="fas fa-spinner fa-spin"></i></div>';
        fetch('/admin/styles/' + styleId + '/templates/import-sources?source=' + sourceId, { credentials: 'same-origin' })
            .then(function (r) { return r.json(); })
            .then(function (data) {
                var items = data.candidates || [];
                if (items.length === 0) {
                    listEl.innerHTML = '<div class="rbs7-8cd657ee"><?= addslashes($p('admin.tmpl_import_none_modified') ?? 'No modified templates in this style.') ?></div>';
                    updateCount();
                    return;
                }
                var html = '<div class="rbs7-5b8d5e5c"><label class="inline-flex items-center gap-1 text-xs cursor-pointer"><input type="checkbox" id="tmplImportAll"> <?= addslashes($p('admin.tmpl_import_select_all') ?? 'Select all') ?></label></div>';
                items.forEach(function (it) {
                    html += '<label class="flex items-center gap-3 px-4 py-2 border-b border-[var(--color-border-dark)] hover:bg-[rgba(255,87,34,0.03)] cursor-pointer">' +
                        '<input type="checkbox" name="template_ids[]" value="' + it.template_id + '" class="tmpl-import-check">' +
                        '<i class="fas fa-file-code text-xs rbs7-6fb3ea64"></i>' +
                        '<span class="font-mono text-sm flex-1">' + escapeHtml(it.title) + '</span>' +
                        '<span class="badge text-[0.6rem] rbs7-9386cb48">' + escapeHtml(it.type) + '</span>' +
                        '<span class="text-[0.65rem] text-dim">' + it.bytes + ' B</span>' +
                        '</label>';
                });
                listEl.innerHTML = html;
                var all = document.getElementById('tmplImportAll');
                if (all) all.addEventListener('change', function () {
                    listEl.querySelectorAll('.tmpl-import-check').forEach(function (c) { c.checked = all.checked; });
                    updateCount();
                });
                listEl.querySelectorAll('.tmpl-import-check').forEach(function (c) {
                    c.addEventListener('change', updateCount);
                });
                updateCount();
            });
    }

    function updateCount() {
        var n = listEl.querySelectorAll('.tmpl-import-check:checked').length;
        countEl.textContent = n;
        submitBtn.disabled = n === 0 || !styleSel.value;
    }

    function escapeHtml(s) { return String(s).replace(/[&<>"']/g, function(c){return{'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c];}); }

    btn.addEventListener('click', function () { show(); loadStyles(); });
    closeBtn.addEventListener('click', hide);
    cancelBtn.addEventListener('click', hide);
    modal.addEventListener('click', function (e) { if (e.target === modal) hide(); });
    styleSel.addEventListener('change', function () { loadCandidates(styleSel.value); });
})();
</script>

<!-- Import-JSON modal -->
<div id="tmplImportJsonModal" role="dialog" aria-modal="true" class="hidden rbs7-8fd05dfe">
    <div class="rbs7-7cd7802c">
        <div class="rbs7-5ea551db">
            <div class="rbs7-c367548a">
                <i class="fas fa-file-code rbs7-6fb3ea64"></i>
                <strong><?= $p('admin.tmpl_import_json_title') ?? 'Import template from JSON' ?></strong>
            </div>
            <button type="button" id="tmplImportJsonClose" class="btn btn-sm btn-ghost"><i class="fas fa-xmark"></i></button>
        </div>
        <form class="rbs7-9b624ae5" method="POST" enctype="multipart/form-data" action="/admin/styles/<?= $styleId ?>/templates/import-json">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_import_json_file') ?? 'JSON file (exported via the Export button)' ?></label>
            <input type="file" name="file" accept=".json,application/json" required class="form-control form-control-sm mb-3">
            <label class="inline-flex items-center gap-1 text-xs text-dim mb-3 cursor-pointer">
                <input type="checkbox" name="overwrite" value="1"> <?= $p('admin.tmpl_import_json_overwrite') ?? 'Overwrite if a template with the same title/type already exists' ?>
            </label>
            <div class="flex gap-2 justify-end">
                <button type="button" id="tmplImportJsonCancel" class="btn btn-sm btn-ghost"><?= $p('admin_cancel') ?? 'Cancel' ?></button>
                <button type="submit" class="btn btn-sm btn-primary"><i class="fas fa-file-import mr-1"></i> <?= $p('admin.tmpl_import_json_do') ?? 'Import' ?></button>
            </div>
        </form>
    </div>
</div>

<script>
(function () {
    var btn = document.getElementById('tmplImportJsonBtn');
    var modal = document.getElementById('tmplImportJsonModal');
    var closeBtn = document.getElementById('tmplImportJsonClose');
    var cancelBtn = document.getElementById('tmplImportJsonCancel');
    if (!btn) return;
    function show() { modal.classList.remove('hidden'); modal.style.display = 'flex'; }
    function hide() { modal.classList.add('hidden'); modal.style.display = 'none'; }
    btn.addEventListener('click', show);
    closeBtn.addEventListener('click', hide);
    cancelBtn.addEventListener('click', hide);
    modal.addEventListener('click', function (e) { if (e.target === modal) hide(); });
})();
</script>

<!-- Cross-template search-and-replace modal -->
<div id="tmplReplaceModal" role="dialog" aria-modal="true" class="hidden rbs7-8fd05dfe">
    <div class="rbs7-d5a03a07">
        <div class="rbs7-5ea551db">
            <div class="rbs7-c367548a">
                <i class="fas fa-right-left rbs7-6fb3ea64"></i>
                <strong><?= $p('admin.tmpl_replace_title') ?? 'Find and replace across templates' ?></strong>
            </div>
            <button type="button" id="tmplReplaceClose" class="btn btn-sm btn-ghost"><i class="fas fa-xmark"></i></button>
        </div>
        <form class="rbs7-76b035e1" id="tmplReplaceForm" method="POST" action="/admin/styles/<?= $styleId ?>/templates/bulk-replace">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <div class="rbs7-890b3a1c">
                <label class="text-xs text-dim"><?= $p('admin.tmpl_replace_find') ?? 'Find' ?></label>
                <textarea name="find" id="tmplReplaceFind" class="form-control rbs7-1fb1ada5" rows="2" required></textarea>
                <label class="text-xs text-dim"><?= $p('admin.tmpl_replace_with') ?? 'Replace with' ?></label>
                <textarea name="replace" id="tmplReplaceWith" class="form-control rbs7-1fb1ada5" rows="2"></textarea>
                <div class="rbs7-03a329c1">
                    <label class="inline-flex items-center gap-1 cursor-pointer">
                        <input type="checkbox" name="regex" id="tmplReplaceRegex" value="1">
                        <?= $p('admin.tmpl_replace_regex') ?? 'Regex' ?>
                    </label>
                    <label class="inline-flex items-center gap-1 cursor-pointer">
                        <input type="checkbox" name="ci" id="tmplReplaceCi" value="1" checked>
                        <?= $p('admin.tmpl_replace_ci') ?? 'Case insensitive' ?>
                    </label>
                    <select name="type" id="tmplReplaceType" class="form-control form-control-sm rbs7-4f15898a">
                        <option value=""><?= $p('admin.tmpl_all_types') ?? 'All types' ?></option>
                        <option value="public">public</option>
                        <option value="admin">admin</option>
                        <option value="email">email</option>
                    </select>
                    <button type="button" id="tmplReplacePreviewBtn" class="btn btn-sm btn-primary ml-auto"><i class="fas fa-magnifying-glass mr-1"></i> <?= $p('admin.tmpl_replace_preview') ?? 'Preview matches' ?></button>
                </div>
            </div>
            <div class="rbs7-712b68e7" id="tmplReplaceResults">
                <div class="rbs7-8cd657ee">
                    <?= $p('admin.tmpl_replace_empty') ?? 'Enter a find pattern and click Preview.' ?>
                </div>
            </div>
            <div class="rbs7-5e8ac4b6">
                <span class="text-xs text-dim"><span id="tmplReplaceSummary">—</span></span>
                <div class="rbs7-91294d29">
                    <button type="button" id="tmplReplaceCancel" class="btn btn-sm btn-ghost"><?= $p('admin_cancel') ?? 'Cancel' ?></button>
                    <button type="submit" id="tmplReplaceApply" class="btn btn-sm btn-warning" disabled>
                        <i class="fas fa-check mr-1"></i> <?= $p('admin.tmpl_replace_apply') ?? 'Apply replacements' ?>
                    </button>
                </div>
            </div>
        </form>
    </div>
</div>

<script>
(function () {
    var btn = document.getElementById('tmplReplaceBtn');
    var modal = document.getElementById('tmplReplaceModal');
    if (!btn || !modal) return;
    var closeBtn = document.getElementById('tmplReplaceClose');
    var cancelBtn = document.getElementById('tmplReplaceCancel');
    var previewBtn = document.getElementById('tmplReplacePreviewBtn');
    var applyBtn = document.getElementById('tmplReplaceApply');
    var form = document.getElementById('tmplReplaceForm');
    var results = document.getElementById('tmplReplaceResults');
    var summary = document.getElementById('tmplReplaceSummary');

    var styleId = <?= $styleId ?>;
    var matchedIds = [];

    function show() { modal.classList.remove('hidden'); modal.style.display = 'flex'; }
    function hide() { modal.classList.add('hidden'); modal.style.display = 'none'; results.innerHTML = ''; matchedIds = []; applyBtn.disabled = true; summary.textContent = '—'; }

    function esc(s) { return String(s).replace(/[&<>"']/g, function(c){return{'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c];}); }

    function preview() {
        var fd = new FormData(form);
        fd.delete('template_ids[]');
        previewBtn.disabled = true;
        results.innerHTML = '<div class="rbs7-04587f95"><i class="fas fa-spinner fa-spin"></i></div>';
        fetch('/admin/styles/' + styleId + '/templates/bulk-replace-preview', {
            method: 'POST', body: fd, credentials: 'same-origin'
        })
        .then(function (r) { return r.json(); })
        .then(function (data) {
            previewBtn.disabled = false;
            if (!data.ok) {
                results.innerHTML = '<div class="rbs7-e3d0e206"><i class="fas fa-triangle-exclamation"></i> ' + esc(data.error || 'Preview failed') + '</div>';
                applyBtn.disabled = true;
                return;
            }
            matchedIds = (data.matches || []).map(function (m) { return m.template_id; });
            summary.textContent = data.total_templates + ' template(s) · ' + data.total_occurrences + ' occurrence(s)';
            if (matchedIds.length === 0) {
                results.innerHTML = '<div class="rbs7-943f0178">No matches.</div>';
                applyBtn.disabled = true;
                return;
            }
            var html = '<div class="rbs7-ae457f60">' +
                '<label class="inline-flex items-center gap-1 cursor-pointer">' +
                '<input type="checkbox" id="tmplReplaceAll" checked> <span>All ' + matchedIds.length + ' matching templates</span></label></div>';
            (data.matches || []).forEach(function (m) {
                html += '<label class="rbs7-f1399834">' +
                    '<input type="checkbox" name="template_ids[]" value="' + m.template_id + '" checked class="tmpl-rep-check">' +
                    '<i class="fas fa-file-code text-xs rbs7-6fb3ea64"></i>' +
                    '<span class="font-mono text-sm flex-1">' + esc(m.title) + '</span>' +
                    '<span class="badge text-[0.6rem] rbs7-a375076a">' + esc(m.type) + '</span>' +
                    '<span class="text-[0.65rem] text-dim">' + m.count + 'x</span>' +
                    '<span class="text-[0.6rem] text-dim">L' + m.first_line + '</span>' +
                    '</label>';
            });
            results.innerHTML = html;
            applyBtn.disabled = false;
            var allCb = document.getElementById('tmplReplaceAll');
            if (allCb) allCb.addEventListener('change', function () {
                results.querySelectorAll('.tmpl-rep-check').forEach(function (c) { c.checked = allCb.checked; });
            });
        })
        .catch(function () {
            previewBtn.disabled = false;
            results.innerHTML = '<div class="rbs7-9e015ca0"><i class="fas fa-triangle-exclamation"></i> Network error</div>';
        });
    }

    btn.addEventListener('click', show);
    closeBtn.addEventListener('click', hide);
    cancelBtn.addEventListener('click', hide);
    modal.addEventListener('click', function (e) { if (e.target === modal) hide(); });
    previewBtn.addEventListener('click', preview);
    form.addEventListener('submit', function (e) {
        var picked = form.querySelectorAll('.tmpl-rep-check:checked').length;
        if (picked === 0) { e.preventDefault(); alert('Select at least one template.'); return; }
        if (!confirm('<?= addslashes($p('admin.tmpl_replace_confirm') ?? 'Apply replacements to selected templates? Each edit is saved in template history and can be reverted.') ?>')) {
            e.preventDefault();
        }
    });
})();
</script>

<!-- Dependency graph modal -->
<div id="tmplGraphModal" role="dialog" aria-modal="true" class="hidden rbs7-8fd05dfe">
    <div class="rbs7-7973bf52">
        <div class="rbs7-5ea551db">
            <div class="rbs7-c367548a">
                <i class="fas fa-diagram-project rbs7-6fb3ea64"></i>
                <strong><?= $p('admin.tmpl_graph_title') ?? 'Template dependency graph' ?></strong>
                <input type="text" id="tmplGraphSearch" placeholder="<?= $p('admin.tmpl_graph_search_placeholder') ?? 'Filter templates…' ?>" class="form-control form-control-sm rbs7-69e6838d">
            </div>
            <button type="button" id="tmplGraphClose" class="btn btn-sm btn-ghost"><i class="fas fa-xmark"></i></button>
        </div>
        <div class="rbs7-0d29199a" id="tmplGraphBody">
            <div class="rbs7-f74003bc"><i class="fas fa-spinner fa-spin"></i></div>
        </div>
        <div class="rbs7-5383e18b">
            <span><i class="fas fa-arrow-right rbs7-ec9caee1"></i> <?= $p('admin.tmpl_graph_includes') ?? 'includes' ?></span>
            <span><i class="fas fa-arrow-up rbs7-bcd9f448"></i> <?= $p('admin.tmpl_graph_extends') ?? 'extends' ?></span>
            <span><i class="fas fa-arrow-left rbs7-2a4cda41"></i> <?= $p('admin.tmpl_graph_included_by') ?? 'included by' ?></span>
            <span id="tmplGraphStats" class="ml-auto"></span>
        </div>
    </div>
</div>

<!-- Bundle import modal -->
<div id="tmplBundleImportModal" role="dialog" aria-modal="true" class="hidden rbs7-8fd05dfe">
    <div class="rbs7-7cd7802c">
        <div class="rbs7-5ea551db">
            <div class="rbs7-c367548a">
                <i class="fas fa-file-arrow-up rbs7-6fb3ea64"></i>
                <strong><?= $p('admin.tmpl_bundle_import_title') ?? 'Import bundle' ?></strong>
            </div>
            <button type="button" id="tmplBundleImportClose" class="btn btn-sm btn-ghost"><i class="fas fa-xmark"></i></button>
        </div>
        <form class="rbs7-9b624ae5" method="POST" enctype="multipart/form-data" action="/admin/styles/<?= $styleId ?>/templates/bundle-import">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <label class="text-xs text-dim mb-1 block">ZIP bundle (raxboard.bundle.v1)</label>
            <input type="file" name="file" accept=".zip,application/zip" required class="form-control form-control-sm mb-3">
            <label class="inline-flex items-center gap-1 text-xs text-dim mb-3 cursor-pointer">
                <input type="checkbox" name="overwrite" value="1"> Overwrite existing templates with same title/type
            </label>
            <div class="flex gap-2 justify-end">
                <button type="button" id="tmplBundleImportCancel" class="btn btn-sm btn-ghost"><?= $p('admin_cancel') ?? 'Cancel' ?></button>
                <button type="submit" class="btn btn-sm btn-primary"><i class="fas fa-file-import mr-1"></i> Import</button>
            </div>
        </form>
    </div>
</div>
<script>
(function () {
    var btn = document.getElementById('tmplBundleImportBtn');
    var modal = document.getElementById('tmplBundleImportModal');
    if (!btn) return;
    var close = document.getElementById('tmplBundleImportClose');
    var cancel = document.getElementById('tmplBundleImportCancel');
    function show() { modal.classList.remove('hidden'); modal.style.display = 'flex'; }
    function hide() { modal.classList.add('hidden'); modal.style.display = 'none'; }
    btn.addEventListener('click', show);
    close.addEventListener('click', hide);
    cancel.addEventListener('click', hide);
    modal.addEventListener('click', function (e) { if (e.target === modal) hide(); });
})();
</script>

<script>
(function () {
    var btn = document.getElementById('tmplGraphBtn');
    var modal = document.getElementById('tmplGraphModal');
    if (!btn || !modal) return;
    var closeBtn = document.getElementById('tmplGraphClose');
    var body = document.getElementById('tmplGraphBody');
    var search = document.getElementById('tmplGraphSearch');
    var stats = document.getElementById('tmplGraphStats');
    var styleId = <?= $styleId ?>;
    var cachedNodes = null;

    function esc(s) { return String(s).replace(/[&<>"']/g, function(c){return{'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c];}); }

    function render(nodes, filter) {
        if (!nodes) { body.innerHTML = '<div class="rbs7-0a4ab6a5">No data.</div>'; return; }
        var q = (filter || '').trim().toLowerCase();
        var shown = 0;
        var totalEdges = 0;
        var html = '';
        nodes.forEach(function (n) {
            if (q && n.title.toLowerCase().indexOf(q) < 0) return;
            shown++;
            totalEdges += n.includes.length + n.extends.length;
            var orphan = (n.included_by.length === 0 && n.extended_by.length === 0 && n.includes.length === 0 && n.extends.length === 0);
            html += '<div class="rbs7-a9410f7f">' +
                '<div class="rbs7-2a9780cb">' +
                '<a class="rbs7-35b89222" href="/admin/styles/templates/' + n.id + '/edit">' + esc(n.title) + '</a>' +
                '<span class="badge text-[0.6rem] rbs7-9386cb48">' + esc(n.type) + '</span>' +
                (orphan ? '<span class="badge text-[0.6rem] rbs7-04c14515">standalone</span>' : '') +
                '<span class="text-[0.65rem] text-dim ml-auto">' + n.bytes + ' B</span>' +
                '</div>';
            if (n.extends.length) {
                html += '<div class="rbs7-3c953203">↑ extends: ' + n.extends.map(esc).join(', ') + '</div>';
            }
            if (n.includes.length) {
                html += '<div class="rbs7-407cf51c">→ includes (' + n.includes.length + '): ' + n.includes.map(esc).join(', ') + '</div>';
            }
            if (n.included_by.length || n.extended_by.length) {
                var back = n.included_by.concat(n.extended_by);
                html += '<div class="rbs7-9c35c865">← used by (' + back.length + '): ' + back.slice(0, 8).map(esc).join(', ') + (back.length > 8 ? ' +' + (back.length - 8) + ' more' : '') + '</div>';
            }
            html += '</div>';
        });
        body.innerHTML = html || '<div class="rbs7-f74003bc">No matches.</div>';
        stats.textContent = shown + ' of ' + nodes.length + ' templates · ' + totalEdges + ' edges';
    }

    function load() {
        body.innerHTML = '<div class="rbs7-f74003bc"><i class="fas fa-spinner fa-spin"></i></div>';
        fetch('/admin/styles/' + styleId + '/templates/dependency-graph', { credentials: 'same-origin' })
            .then(function (r) { return r.json(); })
            .then(function (data) {
                if (!data.ok) { body.innerHTML = '<div class="rbs7-a628c301">Failed.</div>'; return; }
                cachedNodes = data.nodes;
                render(cachedNodes, search.value);
            });
    }

    function show() { modal.classList.remove('hidden'); modal.style.display = 'flex'; if (!cachedNodes) load(); }
    function hide() { modal.classList.add('hidden'); modal.style.display = 'none'; }

    btn.addEventListener('click', show);
    closeBtn.addEventListener('click', hide);
    modal.addEventListener('click', function (e) { if (e.target === modal) hide(); });
    search.addEventListener('input', function () { render(cachedNodes, search.value); });
})();
</script>