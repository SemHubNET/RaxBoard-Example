<rax:extends template="admin/layout" />

<rax:php>
    $styleId = (int) ($style['id'] ?? 0);
    $pageTitle = $isEdit ? $p('admin.tmpl_edit') : $p('admin.tmpl_add');
    $adminPage = 'styles';
    $old = $old ?? [];
    $hasOld = !empty($old);
    $formError = $error ?? null;
    $entryTitle = $hasOld ? ($old['title'] ?? ($entry['title'] ?? '')) : ($entry['title'] ?? '');
    $entryType = $hasOld ? ($old['type'] ?? ($entry['type'] ?? 'public')) : ($entry['type'] ?? 'public');
    $entryTemplate = $hasOld ? ($old['template'] ?? ($entry['template'] ?? '')) : ($entry['template'] ?? '');
    $isLess = str_ends_with($entryTitle, '.less') || str_starts_with($entryTitle, '_styles/');
</rax:php>

<!-- CodeMirror 5 CSS -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/codemirror.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/fold/foldgutter.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/dialog/dialog.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/hint/show-hint.min.css">
<link href="https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@400;500&display=swap" rel="stylesheet">

<style>
    /* ── CodeMirror: Full-dark theme for code area ── */
    .cm-s-raxboard.CodeMirror {
        background: #1a1b2e;
        color: #d4d4d8;
        font-family: 'JetBrains Mono', 'Fira Code', monospace;
        font-size: 13px;
        line-height: 1.7;
        height: 520px;
        border: none;
        border-radius: 0;
    }

    .cm-s-raxboard .CodeMirror-gutters {
        background: #141525;
        border-right: 1px solid rgba(255, 87, 34, 0.12);
    }

    .cm-s-raxboard .CodeMirror-linenumber {
        color: #4a4b6a;
        font-size: 11px;
    }

    .cm-s-raxboard .CodeMirror-cursor {
        border-left: 2px solid var(--color-primary-400);
    }

    .cm-s-raxboard .CodeMirror-activeline-background {
        background: rgba(255, 87, 34, 0.07);
    }

    .cm-s-raxboard .CodeMirror-activeline .CodeMirror-linenumber {
        color: var(--color-primary-400);
    }

    .cm-s-raxboard .CodeMirror-selected {
        background: rgba(255, 87, 34, 0.2);
    }

    .cm-s-raxboard.CodeMirror-focused .CodeMirror-selected {
        background: rgba(255, 87, 34, 0.28);
    }

    .cm-s-raxboard .CodeMirror-matchingbracket {
        color: #e0e7ff !important;
        background: rgba(255, 87, 34, 0.3);
        border-radius: 2px;
    }

    .cm-s-raxboard .CodeMirror-foldmarker {
        color: var(--color-primary-400);
        text-shadow: none;
    }

    .cm-s-raxboard .CodeMirror-foldgutter-open,
    .cm-s-raxboard .CodeMirror-foldgutter-folded {
        color: #4a4b6a;
    }

    .cm-s-raxboard .cm-searching {
        background: rgba(234, 179, 8, 0.2);
    }

    /* Scrollbar */
    .cm-s-raxboard ::-webkit-scrollbar {
        width: 7px;
        height: 7px;
    }

    .cm-s-raxboard ::-webkit-scrollbar-track {
        background: #141525;
    }

    .cm-s-raxboard ::-webkit-scrollbar-thumb {
        background: #2d2e4a;
        border-radius: 4px;
    }

    .cm-s-raxboard ::-webkit-scrollbar-thumb:hover {
        background: #3e3f66;
    }

    /* Dialog */
    .cm-s-raxboard .CodeMirror-dialog {
        background: #1a1b2e;
        border-bottom: 1px solid rgba(255, 87, 34, 0.15);
        padding: 6px 12px;
    }

    .cm-s-raxboard .CodeMirror-dialog input {
        background: #141525;
        color: #d4d4d8;
        border: 1px solid rgba(255, 87, 34, 0.2);
        border-radius: 4px;
        padding: 3px 8px;
        font-size: 12px;
    }

    /* Syntax */
    .cm-s-raxboard .cm-comment {
        color: #545476;
        font-style: italic;
    }

    .cm-s-raxboard .cm-keyword {
        color: #c792ea;
        font-weight: 500;
    }

    .cm-s-raxboard .cm-variable {
        color: #e2e8f0;
    }

    .cm-s-raxboard .cm-variable-2 {
        color: #82aaff;
    }

    .cm-s-raxboard .cm-variable-3 {
        color: #89ddff;
    }

    .cm-s-raxboard .cm-string {
        color: #c3e88d;
    }

    .cm-s-raxboard .cm-string-2 {
        color: #f1fa8c;
    }

    .cm-s-raxboard .cm-number {
        color: #f78c6c;
    }

    .cm-s-raxboard .cm-atom {
        color: #f78c6c;
    }

    .cm-s-raxboard .cm-tag {
        color: #f07178;
    }

    .cm-s-raxboard .cm-attribute {
        color: #c792ea;
    }

    .cm-s-raxboard .cm-qualifier {
        color: #89ddff;
    }

    .cm-s-raxboard .cm-def {
        color: #82aaff;
    }

    .cm-s-raxboard .cm-property {
        color: #89ddff;
    }

    .cm-s-raxboard .cm-operator {
        color: #89ddff;
    }

    .cm-s-raxboard .cm-meta {
        color: #ffcb6b;
    }

    .cm-s-raxboard .cm-builtin {
        color: #89ddff;
    }

    .cm-s-raxboard .cm-type {
        color: #ffcb6b;
    }

    .cm-s-raxboard .cm-error {
        color: #ff5370;
        text-decoration: underline wavy;
    }

    /* ══ LIGHT MODE OVERRIDES ══ */
    [data-theme="light"] .cm-s-raxboard.CodeMirror {
        background: #ffffff;
        color: #1e293b;
    }

    [data-theme="light"] .cm-s-raxboard .CodeMirror-gutters {
        background: #f8fafc;
        border-right: 1px solid #e2e8f0;
    }

    [data-theme="light"] .cm-s-raxboard .CodeMirror-linenumber {
        color: #94a3b8;
    }

    [data-theme="light"] .cm-s-raxboard .CodeMirror-cursor {
        border-left: 2px solid #4f46e5;
    }

    [data-theme="light"] .cm-s-raxboard .CodeMirror-activeline-background {
        background: rgba(255, 87, 34, 0.04);
    }

    [data-theme="light"] .cm-s-raxboard .CodeMirror-activeline .CodeMirror-linenumber {
        color: #4f46e5;
    }

    [data-theme="light"] .cm-s-raxboard .CodeMirror-selected {
        background: rgba(255, 87, 34, 0.12);
    }

    [data-theme="light"] .cm-s-raxboard.CodeMirror-focused .CodeMirror-selected {
        background: rgba(255, 87, 34, 0.18);
    }

    [data-theme="light"] .cm-s-raxboard .CodeMirror-matchingbracket {
        color: #312e81 !important;
        background: rgba(255, 87, 34, 0.15);
    }

    [data-theme="light"] .cm-s-raxboard .CodeMirror-foldgutter-open,
    [data-theme="light"] .cm-s-raxboard .CodeMirror-foldgutter-folded {
        color: #94a3b8;
    }

    [data-theme="light"] .cm-s-raxboard ::-webkit-scrollbar-track {
        background: #f8fafc;
    }

    [data-theme="light"] .cm-s-raxboard ::-webkit-scrollbar-thumb {
        background: #cbd5e1;
    }

    [data-theme="light"] .cm-s-raxboard ::-webkit-scrollbar-thumb:hover {
        background: #94a3b8;
    }

    [data-theme="light"] .cm-s-raxboard .CodeMirror-dialog {
        background: #fff;
        border-bottom: 1px solid #e2e8f0;
    }

    [data-theme="light"] .cm-s-raxboard .CodeMirror-dialog input {
        background: #f8fafc;
        color: #1e293b;
        border: 1px solid #e2e8f0;
    }

    /* Light mode syntax — vivid saturated colors */
    [data-theme="light"] .cm-s-raxboard .cm-comment {
        color: #6b7280;
        font-style: italic;
    }

    [data-theme="light"] .cm-s-raxboard .cm-keyword {
        color: #7c3aed;
        font-weight: 600;
    }

    [data-theme="light"] .cm-s-raxboard .cm-variable {
        color: #1e293b;
    }

    [data-theme="light"] .cm-s-raxboard .cm-variable-2 {
        color: #2563eb;
    }

    [data-theme="light"] .cm-s-raxboard .cm-variable-3 {
        color: #0891b2;
    }

    [data-theme="light"] .cm-s-raxboard .cm-string {
        color: #16a34a;
    }

    [data-theme="light"] .cm-s-raxboard .cm-string-2 {
        color: #ca8a04;
    }

    [data-theme="light"] .cm-s-raxboard .cm-number {
        color: #ea580c;
    }

    [data-theme="light"] .cm-s-raxboard .cm-atom {
        color: #ea580c;
    }

    [data-theme="light"] .cm-s-raxboard .cm-tag {
        color: #dc2626;
    }

    [data-theme="light"] .cm-s-raxboard .cm-attribute {
        color: #7c3aed;
    }

    [data-theme="light"] .cm-s-raxboard .cm-qualifier {
        color: #0891b2;
    }

    [data-theme="light"] .cm-s-raxboard .cm-def {
        color: #2563eb;
    }

    [data-theme="light"] .cm-s-raxboard .cm-property {
        color: #0891b2;
    }

    [data-theme="light"] .cm-s-raxboard .cm-operator {
        color: #64748b;
    }

    [data-theme="light"] .cm-s-raxboard .cm-meta {
        color: #b45309;
    }

    [data-theme="light"] .cm-s-raxboard .cm-builtin {
        color: #0891b2;
    }

    [data-theme="light"] .cm-s-raxboard .cm-type {
        color: #b45309;
    }

    [data-theme="light"] .cm-s-raxboard .cm-error {
        color: #dc2626;
    }

    /* ── Hide raw textarea (CodeMirror replaces it) ── */
    #template {
        display: none !important;
    }

    /* ── Wrapper uses admin CSS vars for theme awareness ── */
    .tmpl-editor-wrap {
        border-radius: var(--radius-lg, 10px);
        overflow: hidden;
        border: 1px solid var(--color-border-dark);
        transition: border-color 0.2s;
    }

    .tmpl-editor-wrap:focus-within {
        border-color: var(--color-primary-500);
        box-shadow: 0 0 0 3px rgba(255, 87, 34, 0.1);
    }

    /* Toolbar — uses admin surface colors */
    .tmpl-toolbar {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 6px 12px;
        background: var(--color-dark-surface);
        border-bottom: 1px solid var(--color-border-dark);
    }

    .tmpl-toolbar-left {
        display: flex;
        align-items: center;
        gap: 6px;
        font-size: 0.65rem;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.06em;
        color: var(--color-text-dark-secondary, #888);
    }

    .tmpl-toolbar-left i {
        color: var(--color-primary-500);
        font-size: 0.7rem;
    }

    .tmpl-tool-btn {
        display: inline-flex;
        align-items: center;
        gap: 4px;
        padding: 4px 10px;
        border-radius: var(--radius-sm, 5px);
        border: 1px solid var(--color-border-dark);
        background: transparent;
        color: var(--color-text-dark-secondary, #888);
        font-size: 0.65rem;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.15s;
    }

    .tmpl-tool-btn:hover {
        background: rgba(255, 87, 34, 0.08);
        border-color: var(--color-primary-500);
        color: var(--color-primary-500);
    }

    .tmpl-tool-btn.active {
        background: rgba(255, 87, 34, 0.1);
        border-color: var(--color-primary-500);
        color: var(--color-primary-500);
    }

    /* Status bar — uses admin surface colors */
    .tmpl-statusbar {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 5px 12px;
        background: var(--color-dark-surface);
        border-top: 1px solid var(--color-border-dark);
        font-size: 0.6rem;
        font-weight: 500;
        font-family: 'JetBrains Mono', monospace;
        color: var(--color-text-dark-secondary, #888);
    }

    .tmpl-statusbar .st-highlight {
        color: var(--color-primary-500);
        font-weight: 600;
    }
</style>

<div class="flex items-center justify-between mb-4">
    <div></div>
    <a href="/admin/styles/<?= $styleId ?>/templates" class="btn btn-sm btn-ghost"><i
            class="fas fa-arrow-left mr-1"></i>
        <?= $p('admin_back') ?></a>
    <rax:if is="$isEdit">
        <form method="POST" action="/admin/styles/templates/<?= (int) ($entry['template_id'] ?? 0) ?>/duplicate"
              class="inline rbs7-fe9a83af"
              onsubmit="return confirm('<?= addslashes($p('admin.tmpl_duplicate_confirm') ?? 'Create a copy of this template?') ?>');">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <button type="submit" class="btn btn-ghost btn-sm" title="<?= $p('admin.tmpl_duplicate_hint') ?? 'Create a duplicate with _copy suffix' ?>">
                <i class="fas fa-copy"></i> <?= $p('admin.tmpl_duplicate_btn') ?? 'Duplicate' ?>
            </button>
        </form>
        <form method="POST" action="/admin/styles/templates/<?= (int) ($entry['template_id'] ?? 0) ?>/revert-to-core"
              class="inline rbs7-fe9a83af"
              onsubmit="return confirm('<?= addslashes($p('admin.tmpl_revert_core_confirm') ?? 'Overwrite override with current core source? Your changes will be saved in history and can be restored.') ?>');">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <button type="submit" class="btn btn-ghost btn-sm text-[var(--color-warning)]" title="<?= $p('admin.tmpl_revert_core_hint') ?? 'Overwrite this override with the current core template on disk' ?>">
                <i class="fas fa-rotate-left"></i> <?= $p('admin.tmpl_revert_to_core') ?? 'Revert to core' ?>
            </button>
        </form>
        <form method="POST" action="/admin/styles/templates/<?= (int) ($entry['template_id'] ?? 0) ?>/toggle-disabled"
              class="inline rbs7-fe9a83af"
              onsubmit="return confirm('<?= addslashes(($isDisabled ?? false) ? ($p('admin.tmpl_enable_confirm') ?? 'Re-enable this override?') : ($p('admin.tmpl_disable_confirm') ?? 'Disable this override? Engine will fall back to the core template until re-enabled.')) ?>');">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <button type="submit" class="btn btn-ghost btn-sm" title="<?= $p('admin.tmpl_disable_hint') ?? 'Temporarily disable this override — engine falls back to core template on disk. No data is lost.' ?>" style="<?= ($isDisabled ?? false) ? 'color:#22c55e;' : 'color:#94a3b8;' ?>">
                <i class="fas <?= ($isDisabled ?? false) ? 'fa-play' : 'fa-pause' ?>"></i>
                <?= ($isDisabled ?? false) ? ($p('admin.tmpl_enable_btn') ?? 'Enable override') : ($p('admin.tmpl_disable_btn') ?? 'Disable override') ?>
            </button>
        </form>
        <a href="/admin/styles/templates/<?= (int) ($entry['template_id'] ?? 0) ?>/export-json"
           class="btn btn-ghost btn-sm rbs7-fe9a83af"
           title="<?= $p('admin.tmpl_export_hint') ?? 'Download this template as JSON' ?>">
            <i class="fas fa-download"></i> <?= $p('admin.tmpl_export_btn') ?? 'Export' ?>
        </a>
        <button type="button" id="tmplScheduleBtn"
            class="btn btn-ghost btn-sm rbs7-fe9a83af"
            title="<?= $p('admin.tmpl_schedule_hint') ?? 'Queue the current editor content to be published at a future time' ?>">
            <i class="fas fa-clock"></i> <?= $p('admin.tmpl_schedule_btn') ?? 'Schedule publish' ?>
        </button>
        <button type="button" id="tmplPinBtn"
            class="btn btn-ghost btn-sm rbs7-fe9a83af"
            data-template-id="<?= (int) ($entry['template_id'] ?? 0) ?>"
            data-pinned="<?= !empty($isPinned ?? false) ? '1' : '0' ?>"
            title="Pin this template to the top of your list">
            <i class="fas <?= !empty($isPinned ?? false) ? 'fa-thumbtack' : 'fa-thumbtack' ?>" style="<?= !empty($isPinned ?? false) ? 'color:var(--color-primary-400);' : '' ?>"></i>
            <span class="tmpl-pin-label"><?= !empty($isPinned ?? false) ? ($p('admin.tmpl_unpin_btn') ?? 'Unpin') : ($p('admin.tmpl_pin_btn') ?? 'Pin') ?></span>
        </button>
        <button type="button" id="tmplSandboxBtn"
            class="btn btn-ghost btn-sm rbs7-fe9a83af"
            title="<?= $p('admin.tmpl_sandbox_hint') ?? 'Render this template in isolation with test data' ?>">
            <i class="fas fa-vial"></i> <?= $p('admin.tmpl_sandbox_btn') ?? 'Sandbox' ?>
        </button>
        <button type="button" id="tmplMergeBtn"
            class="btn btn-ghost btn-sm rbs7-fe9a83af"
            title="<?= $p('admin.tmpl_merge_hint') ?? 'Compare old-core / new-core / override when core is upgraded' ?>">
            <i class="fas fa-code-merge"></i> <?= $p('admin.tmpl_merge_btn') ?? '3-way merge' ?>
        </button>
        <button type="button" id="tmplAiBtn"
            class="btn btn-ghost btn-sm rbs7-fe9a83af"
            title="<?= $p('admin.tmpl_ai_hint') ?? 'Use Claude to rewrite selection or entire template' ?>">
            <i class="fas fa-wand-magic-sparkles"></i> <?= $p('admin.tmpl_ai_btn') ?? 'AI rewrite' ?>
        </button>
        <a href="/admin/styles/templates/<?= (int) ($entry['template_id'] ?? 0) ?>/changelog"
            class="btn btn-ghost btn-sm rbs7-fe9a83af"
            title="<?= $p('admin.tmpl_changelog_hint') ?? 'Printable report of all history + audit events' ?>">
            <i class="fas fa-clipboard-list"></i> <?= $p('admin.tmpl_changelog_btn') ?? 'Changelog' ?>
        </a>
        <?php if (!empty($isSuperAdmin ?? false)): ?>
        <form method="POST" action="/admin/styles/templates/<?= (int) ($entry['template_id'] ?? 0) ?>/toggle-freeze"
              class="inline rbs7-fe9a83af"
              onsubmit="return confirm('<?= addslashes(!empty($isFrozen ?? false) ? ($p('admin.tmpl_unfreeze_confirm') ?? 'Unfreeze this template?') : ($p('admin.tmpl_freeze_confirm') ?? 'Freeze this template? Only super-admins will be able to edit it.')) ?>');">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <button type="submit" class="btn btn-ghost btn-sm" style="<?= !empty($isFrozen ?? false) ? 'color:#6366f1;' : '' ?>" title="<?= $p('admin.tmpl_freeze_hint') ?? 'Super-admin only' ?>">
                <i class="fas <?= !empty($isFrozen ?? false) ? 'fa-lock-open' : 'fa-lock' ?>"></i>
                <?= !empty($isFrozen ?? false) ? ($p('admin.tmpl_unfreeze_btn') ?? 'Unfreeze') : ($p('admin.tmpl_freeze_btn') ?? 'Freeze') ?>
            </button>
        </form>
        <?php endif; ?>
        <button type="button" id="tmplPreviewBtn"
            class="btn btn-ghost btn-sm rbs7-fe9a83af"
            title="<?= $p('admin.tmpl_preview_hint') ?? 'Open live preview panel (shows saved state)' ?>">
            <i class="fas fa-eye"></i> <?= $p('admin.tmpl_preview_btn') ?? 'Preview' ?>
        </button>
        <button type="button" id="tmplSideBySideBtn"
            class="btn btn-ghost btn-sm rbs7-fe9a83af"
            data-template-id="<?= (int) ($entry['template_id'] ?? 0) ?>"
            title="<?= $p('admin.tmpl_side_by_side') ?? 'Side-by-side compare with core' ?>">
            <i class="fas fa-columns"></i> <?= $p('admin.tmpl_side_by_side_btn') ?? 'Side-by-side' ?>
        </button>
        <a href="/admin/styles/templates/<?= (int) ($entry['template_id'] ?? 0) ?>/diff"
           class="btn btn-ghost btn-sm rbs7-fe9a83af"
           title="Compare this override with the core template">
            <i class="fas fa-code-compare"></i> Diff vs. core
        </a>
    </rax:if>
</div>

<?php if ($formError): ?>
<div class="alert alert-danger mb-4">
    <i class="fas fa-circle-exclamation"></i>
    <strong><?= $p('admin.tmpl_save_failed') ?? 'Save failed' ?>:</strong>
    <?= htmlspecialchars($formError) ?>
    <div class="text-xs mt-1 opacity-80"><?= $p('admin.tmpl_save_failed_hint') ?? 'Your edits have been preserved below. Fix the issue and save again.' ?></div>
</div>
<?php endif; ?>

<?php if (!empty($reverted ?? null)): ?>
<div class="alert alert-success mb-4">
    <i class="fas fa-clock-rotate-left"></i>
    <?= $p('admin.tmpl_reverted') ?? 'Template reverted successfully.' ?>
</div>
<?php endif; ?>

<?php if (!empty($warnings ?? []) && is_array($warnings)): ?>
<div class="alert alert-warning mb-4">
    <i class="fas fa-triangle-exclamation"></i>
    <strong><?= $p('admin.tmpl_lint_warnings') ?? 'Template has lint warnings (save proceeded):' ?></strong>
    <ul class="mt-1 ml-4 text-xs list-disc">
        <?php foreach ($warnings as $w): ?>
            <li><?= htmlspecialchars((string) $w) ?></li>
        <?php endforeach; ?>
    </ul>
</div>
<?php endif; ?>

<?php if (!empty($isDisabled ?? false)): ?>
<div class="alert alert-warning mb-4 rbs7-c416de61">
    <i class="fas fa-circle-pause"></i>
    <strong><?= $p('admin.tmpl_disabled_label') ?? 'Disabled' ?>:</strong>
    <?= $p('admin.tmpl_disabled_warning') ?? 'This override is currently DISABLED — engine is rendering the core template from disk.' ?>
</div>
<?php endif; ?>

<?php if (!empty($isFrozen ?? false)): ?>
<div class="alert mb-4 rbs7-113aad0b">
    <i class="fas fa-lock"></i>
    <strong><?= $p('admin.tmpl_frozen_badge') ?? 'Frozen' ?>:</strong>
    <?= $p('admin.tmpl_frozen_warning') ?? 'This template is FROZEN. Only super-admins can edit it.' ?>
    <?php if (!empty($frozenBy ?? 0)): ?>
        <span class="text-xs ml-2 opacity-80">(frozen by user #<?= (int) $frozenBy ?> at <?= htmlspecialchars((string) $frozenAt) ?>)</span>
    <?php endif; ?>
</div>
<?php endif; ?>

<?php if (!empty($coreUpgraded ?? false)): ?>
<div class="alert alert-warning mb-4">
    <i class="fas fa-arrow-up-right-dots"></i>
    <strong><?= $p('admin.tmpl_core_upgraded_title') ?? 'Core template updated' ?>:</strong>
    <?= $p('admin.tmpl_core_upgraded_msg') ?? 'The core file on disk has changed since this override was created. Bug fixes and security patches from core may be missing. Review the diff, or revert to core and re-apply your customisations.' ?>
    <div class="mt-2 flex gap-2">
        <a href="/admin/styles/templates/<?= (int) ($entry['template_id'] ?? 0) ?>/diff" class="btn btn-sm btn-ghost">
            <i class="fas fa-code-compare mr-1"></i> <?= $p('admin.tmpl_view_diff') ?? 'View diff' ?>
        </a>
        <form method="POST" action="/admin/styles/templates/<?= (int) ($entry['template_id'] ?? 0) ?>/revert-to-core" class="inline"
              onsubmit="return confirm('<?= addslashes($p('admin.tmpl_revert_core_confirm') ?? 'Overwrite override with current core source? Your changes will be saved in history and can be restored.') ?>');">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <button type="submit" class="btn btn-sm btn-warning">
                <i class="fas fa-rotate-left mr-1"></i> <?= $p('admin.tmpl_revert_to_core') ?? 'Revert to core' ?>
            </button>
        </form>
    </div>
</div>
<?php endif; ?>

<div class="card p-5">
    <form method="POST" action="/admin/styles/templates/save" id="templateForm">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <rax:if is="$isEdit">
            <input type="hidden" name="is_edit" value="1">
            <input type="hidden" name="template_id" value="<?= (int) ($entry['template_id'] ?? 0) ?>">
            <rax:else />
            <input type="hidden" name="style_id" value="<?= $styleId ?>">
        </rax:if>

        <rax:if is="!$isEdit">
            <div class="form-group mb-4">
                <label for="title" class="text-xs font-medium text-dim mb-1 block"><?= $p('admin.tmpl_name') ?></label>
                <input type="text" id="title" name="title" class="form-control" required maxlength="150"
                    value="<?= htmlspecialchars($entryTitle) ?>"
                    placeholder="<?= $p('admin.tmpl_name_placeholder') ?>">
            </div>
            <div class="form-group mb-4">
                <label for="type" class="text-xs font-medium text-dim mb-1 block"><?= $p('admin.tmpl_type') ?></label>
                <select id="type" name="type" class="form-control w-40">
                    <option value="public" <?= $entryType === 'public' ? 'selected' : '' ?>><?= $p('admin.tmpl_type_public') ?></option>
                    <option value="admin" <?= $entryType === 'admin' ? 'selected' : '' ?>><?= $p('admin.tmpl_type_admin') ?></option>
                    <option value="email" <?= $entryType === 'email' ? 'selected' : '' ?>><?= $p('admin.tmpl_type_email') ?></option>
                </select>
            </div>
            <rax:else />
            <div class="mb-4 flex items-center gap-2">
                <span
                    class="badge <?= ($entry['type'] ?? 'public') === 'admin' ? 'badge-info' : (($entry['type'] ?? 'public') === 'email' ? 'badge-warning' : 'badge-success') ?> text-[0.6rem]">
                    <?= htmlspecialchars($entry['type'] ?? 'public') ?>
                </span>
                <code class="text-sm"><?= htmlspecialchars($entry['title'] ?? '') ?></code>
            </div>
        </rax:if>

        <div class="form-group mb-4">
            <label class="text-xs font-medium text-dim mb-1 block"><?= $p('admin.tmpl_content') ?></label>

            <div class="tmpl-editor-wrap">
                <div class="tmpl-toolbar">
                    <div class="tmpl-toolbar-left">
                        <i class="fas <?= $isLess ? 'fa-palette' : 'fa-code' ?>"></i>
                        <span><?= $isLess ? 'LESS / CSS' : $p('admin.tmpl_lang_label') ?></span>
                    </div>
                    <div class="rbs7-14f4a336">
                        <button type="button" class="tmpl-tool-btn" onclick="cmEditor.execCommand('find')"
                            title="Ctrl+F / ⌘F">
                            <i class="fas fa-search rbs7-a3420541"></i> <?= $p('admin.tmpl_find_btn') ?>
                        </button>
                        <button type="button" class="tmpl-tool-btn" onclick="cmEditor.execCommand('replace')"
                            title="Ctrl+H / ⌘H">
                            <i class="fas fa-right-left rbs7-a3420541"></i>
                            <?= $p('admin.tmpl_replace_btn') ?>
                        </button>
                        <button type="button" class="tmpl-tool-btn" id="wrapBtn" onclick="toggleWrap()"
                            title="<?= $p('admin_tmpl_toggle_wrap') ?>">
                            <i class="fas fa-text-width rbs7-a3420541"></i>
                            <?= $p('admin.tmpl_wrap_btn') ?>
                        </button>
                        <button type="button" class="tmpl-tool-btn" id="tmplFormatBtn"
                            title="<?= $p('admin.tmpl_format_hint') ?? 'Re-indent HTML and tighten whitespace (PHP blocks preserved)' ?>">
                            <i class="fas fa-indent rbs7-a3420541"></i>
                            <?= $p('admin.tmpl_format_btn') ?? 'Format' ?>
                        </button>
                        <div class="rbs7-c451fdb0">
                            <button type="button" class="tmpl-tool-btn" id="tmplPrefsBtn"
                                title="<?= $p('admin.tmpl_prefs_hint') ?? 'Editor preferences' ?>">
                                <i class="fas fa-sliders rbs7-a3420541"></i>
                                <?= $p('admin.tmpl_prefs_btn') ?? 'Prefs' ?>
                            </button>
                            <div class="rbs7-103a8b92" id="tmplPrefsPanel">
                                <div class="rbs7-22bc0c70"><?= $p('admin.tmpl_prefs_title') ?? 'Editor preferences' ?></div>
                                <label class="rbs7-e79ea1a4"><?= $p('admin.tmpl_prefs_font') ?? 'Font size' ?>: <span id="prefFontVal">13</span>px</label>
                                <input class="rbs7-40da4970" type="range" id="prefFont" min="10" max="20" step="1" value="13">
                                <label class="rbs7-e79ea1a4"><?= $p('admin.tmpl_prefs_tab') ?? 'Tab width' ?>: <span id="prefTabVal">4</span></label>
                                <input class="rbs7-40da4970" type="range" id="prefTab" min="2" max="8" step="2" value="4">
                                <label class="rbs7-cef25ba7">
                                    <input type="checkbox" id="prefIndentTabs"> <?= $p('admin.tmpl_prefs_indent_tabs') ?? 'Indent with tabs' ?>
                                </label>
                                <label class="rbs7-cef25ba7">
                                    <input type="checkbox" id="prefHighlightLine" checked> <?= $p('admin.tmpl_prefs_active_line') ?? 'Highlight active line' ?>
                                </label>
                                <button type="button" id="prefReset" class="btn btn-xs btn-ghost rbs7-6289f0d4"><?= $p('admin.tmpl_prefs_reset') ?? 'Reset defaults' ?></button>
                            </div>
                        </div>
                    </div>
                </div>

                <textarea id="template" name="template"><?= htmlspecialchars($entryTemplate) ?></textarea>

                <div class="tmpl-statusbar">
                    <div class="rbs7-9f0e4db8">
                        <span id="cm-cursor">Ln 1, Col 1</span>
                        <span id="cm-sel"></span>
                        <span id="cm-lines">0 <?= $p('admin.tmpl_lines') ?></span>
                    </div>
                    <div class="rbs7-c367548a">
                        <span class="rbs7-b1fffb32" id="cm-draft-status"></span>
                        <span class="rbs7-df778d7f" title="⌘⇧D diff · ⌘⇧P preview · ⌘⇧K revert · ⌥H history · ⌘⇧, prefs">
                            <i class="fas fa-keyboard rbs7-a3420541"></i>
                        </span>
                        <span><?= $p('admin.tmpl_spaces') ?></span>
                        <span>UTF-8</span>
                        <span class="st-highlight"><?= $p('admin.tmpl_save_shortcut') ?></span>
                    </div>
                </div>
            </div>
        </div>

        <div class="flex gap-2 items-center">
            <button type="submit" class="btn btn-primary"><i class="fas fa-save mr-1"></i>
                <?= $p('admin_save') ?></button>
            <a href="/admin/styles/<?= $styleId ?>/templates" class="btn btn-ghost"><?= $p('admin_cancel') ?></a>
            <label class="inline-flex items-center gap-1.5 text-xs text-dim ml-auto cursor-pointer" title="<?= $p('admin.tmpl_minify_hint') ?? 'Strip redundant whitespace and HTML comments before saving' ?>">
                <input type="checkbox" id="tmplMinifyToggle">
                <i class="fas fa-compress-arrows-alt text-[0.65rem]"></i>
                <span><?= $p('admin.tmpl_minify_toggle') ?? 'Minify on save' ?></span>
            </label>
        </div>
    </form>
</div>

<rax:if is="$isEdit">
<?php if (!empty($allTags ?? [])): ?>
<div class="card mt-4" id="tmplTagsCard" data-template-id="<?= (int) ($entry['template_id'] ?? 0) ?>">
    <div class="px-4 py-3 border-b border-[var(--color-border-dark)] bg-[rgba(255,87,34,0.035)] flex items-center justify-between">
        <h3 class="text-sm font-semibold">
            <i class="fas fa-tags mr-1 rbs7-6fb3ea64"></i>
            <?= $p('admin.tmpl_tags') ?? 'Tags' ?>
            <span class="text-xs text-dim font-normal ml-2"><?= $p('admin.tmpl_tags_hint') ?? 'Status / classification labels for this template' ?></span>
        </h3>
        <a href="/admin/template-tags" class="text-xs rbs7-6fb3ea64"><?= $p('admin.tmpl_tags_manage') ?? 'Manage tags' ?></a>
    </div>
    <div class="p-4 flex gap-2 flex-wrap">
        <?php foreach ($allTags as $tag): ?>
            <?php $on = isset($assignedTagIds[(int) $tag['id']]); ?>
            <button type="button"
                class="tmpl-tag-toggle-btn"
                data-tag-id="<?= (int) $tag['id'] ?>"
                data-on="<?= $on ? '1' : '0' ?>"
                style="padding:3px 10px;border-radius:999px;border:1px solid <?= htmlspecialchars((string) $tag['color']) ?>;
                       background:<?= $on ? htmlspecialchars((string) $tag['color']) : 'transparent' ?>;
                       color:<?= $on ? '#fff' : htmlspecialchars((string) $tag['color']) ?>;
                       font-size:11px;font-weight:600;cursor:pointer;"
                title="<?= htmlspecialchars((string) ($tag['description'] ?? $tag['name'])) ?>">
                <?php if ($on): ?><i class="fas fa-check mr-1"></i><?php endif; ?>
                <?= htmlspecialchars((string) $tag['name']) ?>
            </button>
        <?php endforeach; ?>
    </div>
</div>

<script>
(function () {
    var card = document.getElementById('tmplTagsCard');
    if (!card) return;
    var tid = card.dataset.templateId;
    var csrf = '<?= htmlspecialchars($csrf_token ?? '') ?>';
    card.querySelectorAll('.tmpl-tag-toggle-btn').forEach(function (btn) {
        btn.addEventListener('click', function () {
            var fd = new FormData();
            fd.append('_csrf_token', csrf);
            fd.append('tag_id', btn.dataset.tagId);
            btn.disabled = true;
            fetch('/admin/styles/templates/' + tid + '/tag-toggle', {
                method: 'POST', body: fd, credentials: 'same-origin'
            })
            .then(function (r) { return r.json(); })
            .then(function (d) {
                btn.disabled = false;
                if (!d.ok) return;
                var nowOn = d.state === 'added';
                btn.dataset.on = nowOn ? '1' : '0';
                var color = btn.style.borderColor;
                btn.style.background = nowOn ? color : 'transparent';
                btn.style.color = nowOn ? '#fff' : color;
                var chk = btn.querySelector('i.fa-check');
                if (nowOn && !chk) {
                    var i = document.createElement('i');
                    i.className = 'fas fa-check mr-1';
                    btn.insertBefore(i, btn.firstChild);
                } else if (!nowOn && chk) {
                    chk.remove();
                }
            })
            .catch(function () { btn.disabled = false; });
        });
    });
})();
</script>
<?php endif; ?>

<div class="card mt-4" id="tmplScheduleCard" data-template-id="<?= (int) ($entry['template_id'] ?? 0) ?>">
    <div class="px-4 py-3 border-b border-[var(--color-border-dark)] bg-[rgba(255,87,34,0.035)] flex items-center justify-between">
        <h3 class="text-sm font-semibold">
            <i class="fas fa-clock mr-1 rbs7-6fb3ea64"></i>
            <?= $p('admin.tmpl_schedule_title') ?? 'Scheduled publishes' ?>
            <span class="text-xs text-dim font-normal" id="tmplScheduleCount">(0)</span>
        </h3>
    </div>
    <form method="POST" action="/admin/styles/templates/<?= (int) ($entry['template_id'] ?? 0) ?>/schedule" id="tmplScheduleForm" class="px-4 py-3 border-b border-[var(--color-border-dark)] flex items-center gap-2 flex-wrap">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <input type="hidden" name="new_body" id="tmplScheduleBody">
        <label class="text-xs text-dim">Publish at (server time):</label>
        <input type="datetime-local" name="publish_at" id="tmplScheduleAt" class="form-control form-control-sm" required>
        <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-clock mr-1"></i> Queue</button>
        <span class="text-[0.65rem] text-dim ml-auto">Uses current editor content</span>
    </form>
    <div id="tmplScheduleList" class="divide-y divide-[var(--color-border-dark)]">
        <div class="py-6 text-center text-xs text-dim"><i class="fas fa-spinner fa-spin"></i></div>
    </div>
</div>

<script>
(function () {
    var card = document.getElementById('tmplScheduleCard');
    if (!card) return;
    var tid = card.dataset.templateId;
    var listEl = document.getElementById('tmplScheduleList');
    var countEl = document.getElementById('tmplScheduleCount');
    var form = document.getElementById('tmplScheduleForm');
    var bodyInp = document.getElementById('tmplScheduleBody');
    var btnToolbar = document.getElementById('tmplScheduleBtn');
    var csrf = '<?= htmlspecialchars($csrf_token ?? '') ?>';

    function esc(s) { return String(s).replace(/[&<>"']/g, function(c){return{'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c];}); }

    function statusColor(s) {
        switch (s) {
            case 'pending': return '#fbbf24';
            case 'published': return '#22c55e';
            case 'failed': return '#ef4444';
            case 'cancelled': return '#94a3b8';
            default: return '#94a3b8';
        }
    }

    function load() {
        fetch('/admin/styles/templates/' + tid + '/schedule', { credentials: 'same-origin' })
            .then(function (r) { return r.json(); })
            .then(function (d) {
                var rows = (d && d.ok) ? (d.schedules || []) : [];
                var pending = rows.filter(function (r) { return r.status === 'pending'; }).length;
                countEl.textContent = '(' + pending + ' pending / ' + rows.length + ' total)';
                if (rows.length === 0) {
                    listEl.innerHTML = '<div class="py-6 text-center text-xs text-dim"><?= addslashes($p('admin.tmpl_schedule_empty') ?? 'No scheduled publishes queued.') ?></div>';
                    return;
                }
                var html = '';
                rows.forEach(function (r) {
                    var color = statusColor(r.status);
                    html += '<div class="flex items-center gap-3 px-4 py-2.5 hover:bg-[rgba(255,87,34,0.02)]">' +
                        '<span class="badge text-[0.6rem]">' + esc(r.status) + '</span>' +
                        '<span class="text-sm font-mono">' + esc(r.publish_at) + '</span>' +
                        '<span class="text-[0.65rem] text-dim">' + r.body_bytes + ' B</span>' +
                        (r.error_message ? '<span class="text-xs rbs7-578c7579">— ' + esc(r.error_message) + '</span>' : '') +
                        (r.published_at ? '<span class="text-[0.65rem] text-dim ml-auto">→ ' + esc(r.published_at) + '</span>' : '<span class="ml-auto"></span>') +
                        (r.status === 'pending' ?
                            '<form method="POST" action="/admin/styles/templates/schedule/' + r.id + '/cancel" class="inline" onsubmit="return confirm(\'<?= addslashes($p('admin.tmpl_schedule_cancel_confirm') ?? 'Cancel this scheduled publish?') ?>\');">' +
                                '<input type="hidden" name="_csrf_token" value="' + csrf + '">' +
                                '<button type="submit" class="btn btn-ghost btn-sm text-[var(--color-danger)]"><i class="fas fa-xmark text-xs"></i></button>' +
                            '</form>' : '') +
                        '</div>';
                });
                listEl.innerHTML = html;
            })
            .catch(function () {
                listEl.innerHTML = '<div class="py-6 text-center text-xs rbs7-578c7579">Failed to load schedules.</div>';
            });
    }

    // Populate current editor content into hidden body field on submit
    form.addEventListener('submit', function () {
        try { cmEditor.save(); } catch (e) {}
        var ta = document.getElementById('template');
        bodyInp.value = ta ? ta.value : '';
    });

    // Toolbar button scrolls to schedule card
    if (btnToolbar) {
        btnToolbar.addEventListener('click', function () {
            card.scrollIntoView({ behavior: 'smooth', block: 'start' });
            document.getElementById('tmplScheduleAt').focus();
        });
    }

    load();
})();
</script>

<div class="card mt-4" id="tmplDocsCard" data-template-id="<?= (int) ($entry['template_id'] ?? 0) ?>">
    <div class="px-4 py-3 border-b border-[var(--color-border-dark)] bg-[rgba(255,87,34,0.035)] flex items-center justify-between">
        <h3 class="text-sm font-semibold">
            <i class="fas fa-book mr-1 rbs7-6fb3ea64"></i>
            <?= $p('admin.tmpl_docs') ?? 'Documentation / notes' ?>
            <span id="tmplDocsStatus" class="text-xs text-dim font-normal ml-2 rbs7-8bf9f212"></span>
        </h3>
        <div class="flex gap-1">
            <button type="button" id="tmplDocsEditBtn" class="btn btn-sm btn-ghost rbs7-6fb3ea64"><i class="fas fa-pen"></i> <?= $p('admin.tmpl_docs_edit') ?? 'Edit' ?></button>
            <button type="button" id="tmplDocsPreviewBtn" class="btn btn-sm btn-ghost hidden"><i class="fas fa-eye"></i> <?= $p('admin.tmpl_docs_preview') ?? 'Preview' ?></button>
        </div>
    </div>
    <div class="p-4">
        <p class="text-xs text-dim mb-2"><?= $p('admin.tmpl_docs_hint') ?? 'Markdown-formatted notes for future editors — visible only in the admin UI.' ?></p>
        <textarea id="tmplDocsText" class="form-control hidden rbs7-1fb1ada5" rows="6" placeholder="<?= $p('admin.tmpl_docs_placeholder') ?? "Explain what this template does, why it\'s customised, and any gotchas…" ?>"><?= htmlspecialchars($docs ?? '') ?></textarea>
        <div id="tmplDocsPreview" class="prose prose-sm rbs7-db2a74b6"></div>
    </div>
</div>
<script>
(function () {
    var card = document.getElementById('tmplDocsCard');
    if (!card) return;
    var tid = card.dataset.templateId;
    var editBtn = document.getElementById('tmplDocsEditBtn');
    var previewBtn = document.getElementById('tmplDocsPreviewBtn');
    var textEl = document.getElementById('tmplDocsText');
    var previewEl = document.getElementById('tmplDocsPreview');
    var statusEl = document.getElementById('tmplDocsStatus');
    var csrf = '<?= htmlspecialchars($csrf_token ?? '') ?>';

    // Minimal markdown renderer — covers headings, code, bold/italic, lists, links
    function md(s) {
        s = String(s || '');
        // Escape HTML
        s = s.replace(/[&<>]/g, function (c) { return {'&':'&amp;','<':'&lt;','>':'&gt;'}[c]; });
        // Fenced code
        s = s.replace(/```([^\n]*)\n([\s\S]*?)```/g, function (_, lang, code) {
            return '<pre class="rbs7-fdbf7138"><code>' + code + '</code></pre>';
        });
        // Inline code
        s = s.replace(/`([^`]+)`/g, '<code class="rbs7-47e6a0ab">$1</code>');
        // Headings
        s = s.replace(/^###\s+(.*)$/gm, '<h4 class="rbs7-43057193">$1</h4>');
        s = s.replace(/^##\s+(.*)$/gm, '<h3 class="rbs7-2195623b">$1</h3>');
        s = s.replace(/^#\s+(.*)$/gm, '<h2 class="rbs7-5856dc25">$1</h2>');
        // Bold / italic
        s = s.replace(/\*\*([^*]+)\*\*/g, '<strong>$1</strong>');
        s = s.replace(/\*([^*]+)\*/g, '<em>$1</em>');
        // Links
        s = s.replace(/\[([^\]]+)\]\(([^)]+)\)/g, '<a class="rbs7-6fb3ea64" href="$2" target="_blank" rel="noopener">$1</a>');
        // Unordered list
        s = s.replace(/^(?:[-*]\s+.*\n?)+/gm, function (block) {
            return '<ul class="rbs7-79cf79a9">' + block.split(/\n/).filter(Boolean).map(function (l) {
                return '<li>' + l.replace(/^[-*]\s+/, '') + '</li>';
            }).join('') + '</ul>';
        });
        // Paragraphs
        s = s.split(/\n\n+/).map(function (p) {
            if (/^<(h[1-6]|ul|ol|pre|blockquote)/.test(p.trim())) return p;
            return '<p class="rbs7-b493c786">' + p.replace(/\n/g, '<br>') + '</p>';
        }).join('');
        return s;
    }

    function renderPreview() {
        var src = textEl.value.trim();
        if (!src) {
            previewEl.innerHTML = '<p class="text-dim text-sm"><em><?= addslashes($p('admin.tmpl_docs_empty') ?? 'No documentation yet. Click Edit to add notes.') ?></em></p>';
        } else {
            previewEl.innerHTML = md(src);
        }
    }

    function toEdit() {
        textEl.classList.remove('hidden');
        previewEl.classList.add('hidden');
        editBtn.classList.add('hidden');
        previewBtn.classList.remove('hidden');
        textEl.focus();
    }
    function toPreview() {
        renderPreview();
        textEl.classList.add('hidden');
        previewEl.classList.remove('hidden');
        editBtn.classList.remove('hidden');
        previewBtn.classList.add('hidden');
    }

    var saveTimer = null;
    function persist() {
        statusEl.textContent = 'saving…';
        statusEl.style.opacity = '1';
        var fd = new FormData();
        fd.append('_csrf_token', csrf);
        fd.append('docs', textEl.value);
        fetch('/admin/styles/templates/' + tid + '/save-docs', {
            method: 'POST', body: fd, credentials: 'same-origin'
        })
        .then(function (r) { return r.json(); })
        .then(function (d) {
            if (d.ok) {
                statusEl.textContent = '✓ saved (' + d.bytes + ' B)';
                setTimeout(function () { statusEl.style.opacity = '0.4'; }, 1200);
            } else {
                statusEl.textContent = 'save error';
            }
        })
        .catch(function () { statusEl.textContent = 'save error'; });
    }
    textEl.addEventListener('input', function () {
        clearTimeout(saveTimer);
        saveTimer = setTimeout(persist, 1500);
    });

    editBtn.addEventListener('click', toEdit);
    previewBtn.addEventListener('click', toPreview);

    // Initial state — preview if content, edit if empty
    if (textEl.value.trim()) {
        toPreview();
    } else {
        toEdit();
    }
})();
</script>
</rax:if>
    </form>
</div>

<rax:if is="$isEdit">
    <div class="card mt-4" id="tmplSnapshotsCard" data-template-id="<?= (int) ($entry['template_id'] ?? 0) ?>">
        <div class="px-4 py-3 border-b border-[var(--color-border-dark)] bg-[rgba(255,87,34,0.035)] flex items-center justify-between">
            <h3 class="text-sm font-semibold">
                <i class="fas fa-camera mr-1 rbs7-6fb3ea64"></i>
                <?= $p('admin.tmpl_snapshots') ?? 'Snapshots' ?>
                <span class="text-xs text-dim font-normal" id="tmplSnapCount">(0)</span>
            </h3>
            <button type="button" id="tmplSnapCreateBtn" class="btn btn-sm btn-primary">
                <i class="fas fa-plus mr-1"></i> <?= $p('admin.tmpl_snap_create') ?? 'Create snapshot' ?>
            </button>
        </div>
        <div id="tmplSnapList" class="divide-y divide-[var(--color-border-dark)]">
            <div class="py-6 text-center text-xs text-dim"><i class="fas fa-spinner fa-spin"></i></div>
        </div>
    </div>

    <form method="POST" id="tmplSnapCreateForm" action="/admin/styles/templates/<?= (int) ($entry['template_id'] ?? 0) ?>/snapshots/create" class="hidden">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <input type="hidden" name="name" id="tmplSnapName">
        <input type="hidden" name="description" id="tmplSnapDesc">
    </form>

    <script>
    (function () {
        var card = document.getElementById('tmplSnapshotsCard');
        if (!card) return;
        var tid = card.dataset.templateId;
        var listEl = document.getElementById('tmplSnapList');
        var counter = document.getElementById('tmplSnapCount');
        var csrf = '<?= htmlspecialchars($csrf_token ?? '') ?>';

        function esc(s) { return String(s).replace(/[&<>"']/g, function(c){return{'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c];}); }

        function load() {
            fetch('/admin/styles/templates/' + tid + '/snapshots', { credentials: 'same-origin' })
                .then(function (r) { return r.json(); })
                .then(function (data) {
                    var snaps = (data && data.ok) ? (data.snapshots || []) : [];
                    counter.textContent = '(' + snaps.length + ')';
                    if (snaps.length === 0) {
                        listEl.innerHTML = '<div class="py-6 text-center text-xs text-dim"><?= addslashes($p('admin.tmpl_snap_empty') ?? 'No snapshots yet. Capture the current state for easy rollback.') ?></div>';
                        return;
                    }
                    var html = '';
                    snaps.forEach(function (s) {
                        html += '<div class="flex items-center gap-3 px-4 py-2.5 hover:bg-[rgba(255,87,34,0.02)]">' +
                            '<i class="fas fa-camera text-xs rbs7-6fb3ea64"></i>' +
                            '<div class="flex-1 min-w-0">' +
                                '<div class="flex items-center gap-2"><span class="text-sm font-semibold font-mono">' + esc(s.name) + '</span>' +
                                (s.description ? '<span class="text-xs text-dim">— ' + esc(s.description) + '</span>' : '') +
                                '</div>' +
                                '<div class="text-[0.6rem] text-dim">' + esc(s.created_at) + ' · ' + s.byte_size + ' B</div>' +
                            '</div>' +
                            '<form method="POST" action="/admin/styles/templates/snapshots/' + s.id + '/restore" class="inline" data-confirm-restore>' +
                                '<input type="hidden" name="_csrf_token" value="' + csrf + '">' +
                                '<button type="submit" class="btn btn-ghost btn-sm text-[var(--color-warning)]" title="Restore">' +
                                    '<i class="fas fa-rotate-left text-xs"></i>' +
                                '</button>' +
                            '</form>' +
                            '<form method="POST" action="/admin/styles/templates/snapshots/' + s.id + '/delete" class="inline" data-confirm-delete>' +
                                '<input type="hidden" name="_csrf_token" value="' + csrf + '">' +
                                '<button type="submit" class="btn btn-ghost btn-sm text-[var(--color-danger)]" title="Delete">' +
                                    '<i class="fas fa-trash text-xs"></i>' +
                                '</button>' +
                            '</form>' +
                            '</div>';
                    });
                    listEl.innerHTML = html;
                    listEl.querySelectorAll('[data-confirm-restore]').forEach(function (f) {
                        f.addEventListener('submit', function (e) {
                            if (!confirm('<?= addslashes($p('admin.tmpl_snap_restore_confirm') ?? 'Restore this snapshot? Current template state will be saved in history.') ?>')) e.preventDefault();
                        });
                    });
                    listEl.querySelectorAll('[data-confirm-delete]').forEach(function (f) {
                        f.addEventListener('submit', function (e) {
                            if (!confirm('<?= addslashes($p('admin.tmpl_snap_delete_confirm') ?? 'Delete this snapshot permanently?') ?>')) e.preventDefault();
                        });
                    });
                })
                .catch(function () {
                    listEl.innerHTML = '<div class="py-6 text-center text-xs text-dim rbs7-578c7579">Failed to load snapshots.</div>';
                });
        }

        document.getElementById('tmplSnapCreateBtn').addEventListener('click', function () {
            var name = prompt('<?= addslashes($p('admin.tmpl_snap_prompt_name') ?? 'Snapshot name (e.g. before-refactor, v1.2):') ?>');
            if (name === null) return;
            name = name.trim();
            if (name === '') return;
            var desc = prompt('<?= addslashes($p('admin.tmpl_snap_prompt_desc') ?? 'Optional description:') ?>') || '';
            document.getElementById('tmplSnapName').value = name;
            document.getElementById('tmplSnapDesc').value = desc;
            document.getElementById('tmplSnapCreateForm').submit();
        });

        load();
    })();
    </script>
</rax:if>

<rax:if is="$isEdit && !empty($history)">
    <?php $__histTotal = (int) ($historyTotal ?? count($history)); $__histShown = count($history); ?>
    <div class="card mt-4" id="tmplHistoryCard" data-template-id="<?= (int) ($entry['template_id'] ?? 0) ?>" data-total="<?= $__histTotal ?>">
        <div class="px-4 py-3 border-b border-[var(--color-border-dark)] bg-[rgba(255,87,34,0.035)] flex items-center justify-between">
            <h3 class="text-sm font-semibold"><?= $p('admin.tmpl_history') ?>
                <span class="text-xs text-dim font-normal" id="tmplHistCounter">(<?= $__histShown ?> / <?= $__histTotal ?>)</span>
            </h3>
        </div>
        <div class="divide-y divide-[var(--color-border-dark)]" id="tmplHistoryList">
            <rax:foreach loop="$history as $h">
                <div class="flex items-center gap-3 px-4 py-2.5 hover:bg-[rgba(255,87,34,0.025)] transition-colors">
                    <i class="fas fa-clock-rotate-left text-xs text-dim"></i>
                    <span class="text-sm font-mono"><?= date('Y-m-d H:i:s', (int) ($h['edit_date'] ?? 0)) ?></span>
                    <span
                        class="badge badge-info text-[0.5rem]"><?= htmlspecialchars($h['log_type'] ?? 'edit') ?></span>
                    <span class="text-xs text-dim">
                        <?= strlen($h['old_template'] ?? '') ?> → <?= strlen($h['template'] ?? '') ?>
                        <?= $p('admin.tmpl_bytes') ?>
                    </span>
                    <div class="ml-auto flex items-center gap-1">
                        <form method="POST"
                            action="/admin/styles/templates/history/<?= (int) ($h['history_id'] ?? 0) ?>/revert"
                            class="inline"
                            onsubmit="event.preventDefault();raxConfirm('<?= addslashes($p('admin.tmpl_revert_confirm') ?? 'Revert to this version?') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                            <button type="submit" class="btn btn-ghost btn-sm text-[var(--color-warning)]"
                                title="<?= $p('admin.tmpl_revert') ?? 'Revert' ?>">
                                <i class="fas fa-rotate-left text-xs"></i>
                            </button>
                        </form>
                    </div>
                </div>
            </rax:foreach>
        </div>
        <?php if ($__histTotal > $__histShown): ?>
        <div class="px-4 py-3 border-t border-[var(--color-border-dark)] text-center">
            <button type="button" id="tmplHistLoadMore" class="btn btn-sm btn-ghost" data-offset="<?= $__histShown ?>">
                <i class="fas fa-plus mr-1"></i> <?= $p('admin.tmpl_history_load_more') ?? 'Load more history' ?>
            </button>
        </div>
        <?php endif; ?>
    </div>

    <script>
    (function () {
        var card = document.getElementById('tmplHistoryCard');
        var btn = document.getElementById('tmplHistLoadMore');
        if (!card || !btn) return;
        var tid = card.dataset.templateId;
        var total = parseInt(card.dataset.total, 10) || 0;
        var listEl = document.getElementById('tmplHistoryList');
        var counter = document.getElementById('tmplHistCounter');
        var revertConfirm = '<?= addslashes($p('admin.tmpl_revert_confirm') ?? 'Revert to this version?') ?>';
        var csrf = '<?= htmlspecialchars($csrf_token ?? '') ?>';
        var bytesLbl = '<?= addslashes($p('admin.tmpl_bytes') ?? 'bytes') ?>';

        function esc(s) { return String(s).replace(/[&<>"']/g, function(c){return {'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c];}); }

        btn.addEventListener('click', function () {
            var offset = parseInt(btn.dataset.offset, 10) || 0;
            btn.disabled = true;
            btn.innerHTML = '<i class="fas fa-spinner fa-spin mr-1"></i> Loading...';
            fetch('/admin/styles/templates/' + tid + '/history?offset=' + offset + '&limit=10', {
                credentials: 'same-origin'
            })
            .then(function (r) { return r.json(); })
            .then(function (data) {
                if (!data.ok) throw new Error('load failed');
                data.items.forEach(function (h) {
                    var d = new Date(h.edit_date * 1000);
                    var pad = function (n) { return n < 10 ? '0' + n : '' + n; };
                    var dateStr = d.getFullYear() + '-' + pad(d.getMonth()+1) + '-' + pad(d.getDate()) + ' ' + pad(d.getHours()) + ':' + pad(d.getMinutes()) + ':' + pad(d.getSeconds());
                    var row = document.createElement('div');
                    row.className = 'flex items-center gap-3 px-4 py-2.5 hover:bg-[rgba(255,87,34,0.025)] transition-colors';
                    row.innerHTML =
                        '<i class="fas fa-clock-rotate-left text-xs text-dim"></i>' +
                        '<span class="text-sm font-mono">' + dateStr + '</span>' +
                        '<span class="badge badge-info text-[0.5rem]">' + esc(h.log_type) + '</span>' +
                        '<div class="ml-auto flex items-center gap-1">' +
                            '<form method="POST" action="/admin/styles/templates/history/' + h.history_id + '/revert" class="inline">' +
                                '<input type="hidden" name="_csrf_token" value="' + csrf + '">' +
                                '<button type="submit" class="btn btn-ghost btn-sm text-[var(--color-warning)]" title="Revert"><i class="fas fa-rotate-left text-xs"></i></button>' +
                            '</form>' +
                        '</div>';
                    var form = row.querySelector('form');
                    form.addEventListener('submit', function (e) {
                        e.preventDefault();
                        if (window.raxConfirm) {
                            window.raxConfirm(revertConfirm).then(function(ok){ if(ok) form.submit(); });
                        } else if (confirm(revertConfirm)) form.submit();
                    });
                    listEl.appendChild(row);
                });
                var newOffset = offset + data.items.length;
                btn.dataset.offset = newOffset;
                if (counter) counter.textContent = '(' + newOffset + ' / ' + total + ')';
                if (!data.hasMore) {
                    btn.parentElement.remove();
                } else {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fas fa-plus mr-1"></i> <?= addslashes($p('admin.tmpl_history_load_more') ?? 'Load more history') ?>';
                }
            })
            .catch(function () {
                btn.disabled = false;
                btn.innerHTML = '<i class="fas fa-triangle-exclamation mr-1"></i> Retry';
            });
        });
    })();
    </script>
</rax:if>

<?php
    // Rax snippet data for autocomplete — built server-side so literal
    // directive tokens never appear in JS source (else Rax engine eats them).
    $__raxPrefix = 'rax' . ':';
    $__atChar = '@';
    $__raxSnippets = [
        ['text' => $__raxPrefix . 'if is=""',               'displayText' => $__raxPrefix . 'if is="…"',              'hint' => 'Conditional block — closes with </' . $__raxPrefix . 'if>'],
        ['text' => $__raxPrefix . 'else',                   'displayText' => $__raxPrefix . 'else',                   'hint' => 'Else branch inside ' . $__raxPrefix . 'if'],
        ['text' => $__raxPrefix . 'foreach loop=""',        'displayText' => $__raxPrefix . 'foreach loop="…"',       'hint' => 'Iteration loop'],
        ['text' => $__raxPrefix . 'include template=""',    'displayText' => $__raxPrefix . 'include template="…"',   'hint' => 'Include another template (self-closing)'],
        ['text' => $__raxPrefix . 'extends template=""',    'displayText' => $__raxPrefix . 'extends template="…"',   'hint' => 'Inherit from a parent layout'],
        ['text' => $__raxPrefix . 'section name=""',        'displayText' => $__raxPrefix . 'section name="…"',       'hint' => 'Define a block for parent layout to yield'],
        ['text' => $__raxPrefix . 'yield name=""',          'displayText' => $__raxPrefix . 'yield name="…"',         'hint' => 'Output a child-provided section'],
        ['text' => $__raxPrefix . 'php',                    'displayText' => $__raxPrefix . 'php',                    'hint' => 'Embed raw PHP block'],
        ['text' => $__raxPrefix . 'macro name=""',          'displayText' => $__raxPrefix . 'macro name="…"',         'hint' => 'Define a reusable macro'],
        ['text' => $__raxPrefix . 'call name=""',           'displayText' => $__raxPrefix . 'call name="…"',          'hint' => 'Invoke a previously defined macro'],
        ['text' => $__atChar . "include('')",               'displayText' => $__atChar . "include('…')",              'hint' => 'Inline directive — include another template'],
        ['text' => $__atChar . "extends('')",               'displayText' => $__atChar . "extends('…')",              'hint' => 'Inline directive — inherit parent layout'],
        ['text' => $__atChar . "section('')",               'displayText' => $__atChar . "section('…')",              'hint' => 'Inline directive — open a section'],
        ['text' => $__atChar . 'endsection',                'displayText' => $__atChar . 'endsection',                'hint' => 'Close the current section'],
        ['text' => $__atChar . "yield('')",                 'displayText' => $__atChar . "yield('…')",                'hint' => 'Inline directive — output a section'],
    ];
?>
<script id="raxSnippetData" type="application/json"><?= json_encode($__raxSnippets, JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE | JSON_HEX_TAG | JSON_HEX_AMP) ?></script>

<!-- CodeMirror 5 -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/codemirror.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/mode/xml/xml.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/mode/javascript/javascript.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/mode/css/css.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/mode/clike/clike.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/mode/php/php.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/mode/htmlmixed/htmlmixed.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/edit/matchbrackets.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/edit/closebrackets.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/edit/closetag.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/selection/active-line.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/fold/foldcode.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/fold/foldgutter.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/fold/xml-fold.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/fold/brace-fold.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/search/search.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/search/searchcursor.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/search/jump-to-line.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/dialog/dialog.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/comment/comment.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/hint/show-hint.min.js"></script>

<script>
    var isLess = <?= $isLess ? 'true' : 'false' ?>;

    // Rax directive overlay: highlights tag directives + interpolations
    if (!isLess && typeof CodeMirror.defineMode === 'function') {
        // Build regex patterns at runtime from fragments so the Rax compiler
        // doesn't transform literal directive tokens in JS source.
        var __raxTagRe = new RegExp('rax' + ':' + '[a-zA-Z_-]+');
        var __raxInterpRe = new RegExp('\\{' + '\\{' + '[^}]*\\}' + '\\}');
        var __raxAtRe = new RegExp('@' + '(include|extends|section|endsection|yield|if|endif|foreach|endforeach|for|endfor|endraw|raw)\\b');
        CodeMirror.defineMode('rax-overlay', function () {
            return {
                token: function (stream) {
                    if (stream.match(__raxTagRe)) return 'rax-directive';
                    if (stream.match(__raxInterpRe)) return 'rax-interp';
                    if (stream.match(__raxAtRe)) return 'rax-at';
                    while (stream.next() != null) {
                        if (stream.eol()) return null;
                        var c = stream.peek();
                        if (c === '{' || c === 'r' || c === '@') { stream.backUp(0); break; }
                    }
                    return null;
                }
            };
        });
    }

    var cmEditor = CodeMirror.fromTextArea(document.getElementById('template'), {
        mode: isLess ? 'text/css' : 'application/x-httpd-php',
        theme: 'raxboard',
        lineNumbers: true,
        matchBrackets: true,
        autoCloseBrackets: true,
        autoCloseTags: true,
        styleActiveLine: true,
        indentUnit: 4,
        tabSize: 4,
        indentWithTabs: false,
        lineWrapping: false,
        foldGutter: true,
        gutters: ['CodeMirror-linenumbers', 'CodeMirror-foldgutter'],
        extraKeys: {
            'Tab': function (cm) {
                if (cm.somethingSelected()) cm.indentSelection('add');
                else cm.replaceSelection('    ', 'end');
            },
            'Shift-Tab': function (cm) { cm.indentSelection('subtract'); },
            'Ctrl-S': function (cm) { cm.save(); document.getElementById('templateForm').submit(); },
            'Cmd-S': function (cm) { cm.save(); document.getElementById('templateForm').submit(); },
            'Ctrl-/': function (cm) { cm.toggleComment({ indent: true }); },
            'Cmd-/': function (cm) { cm.toggleComment({ indent: true }); }
        }
    });

    var PHRASES = {
        lines: '<?= addslashes($p('admin.tmpl_lines')) ?>',
        selected: '<?= addslashes($p('admin.tmpl_selected')) ?>'
    };

    function updateStatus() {
        var c = cmEditor.getCursor(), s = cmEditor.getSelection();
        document.getElementById('cm-cursor').textContent = 'Ln ' + (c.line + 1) + ', Col ' + (c.ch + 1);
        document.getElementById('cm-lines').textContent = cmEditor.lineCount() + ' ' + PHRASES.lines;
        var el = document.getElementById('cm-sel');
        if (s.length > 0) { el.textContent = s.length + ' ' + PHRASES.selected; el.className = 'st-highlight'; }
        else { el.textContent = ''; el.className = ''; }
    }
    cmEditor.on('cursorActivity', updateStatus);
    cmEditor.on('change', updateStatus);
    updateStatus();

    // Attach Rax overlay after base mode is ready
    if (!isLess) {
        try { cmEditor.addOverlay('rax-overlay'); } catch (e) {}
    }

    // ───────────────────────────────────────────────────────
    //  RAX DIRECTIVE AUTOCOMPLETE
    //  Triggers on `rax:` prefix. Also suggests @-style inline directives.
    //  Snippet strings are JSON-encoded PHP-side to avoid the Rax engine
    //  interpreting the literal directives inside this JS block.
    // ───────────────────────────────────────────────────────
    (function () {
        if (isLess || typeof CodeMirror.showHint !== 'function') return;

        var __raxSnippetDataEl = document.getElementById('raxSnippetData');
        if (!__raxSnippetDataEl) return;
        var RAX_SNIPPETS;
        try { RAX_SNIPPETS = JSON.parse(__raxSnippetDataEl.textContent || '[]'); } catch (e) { return; }

        function raxHint(cm) {
            var cur = cm.getCursor();
            var line = cm.getLine(cur.line);
            var start = cur.ch;
            // Walk backwards to find the start of the current token
            while (start > 0 && /[A-Za-z0-9_@:\-]/.test(line.charAt(start - 1))) start--;
            var token = line.slice(start, cur.ch);
            if (token.length < 1) return null;
            var lower = token.toLowerCase();

            var matches = RAX_SNIPPETS.filter(function (s) {
                return s.text.toLowerCase().indexOf(lower) === 0;
            });
            if (matches.length === 0) return null;

            return {
                list: matches.map(function (m) {
                    return {
                        text: m.text,
                        displayText: m.displayText,
                        hint: function (cm, data, completion) {
                            cm.replaceRange(completion.text, { line: cur.line, ch: start }, cur);
                            // Place cursor inside first empty quote pair, if any
                            var idx = completion.text.indexOf('""');
                            if (idx < 0) idx = completion.text.indexOf("''");
                            if (idx >= 0) {
                                var newCh = start + idx + 1;
                                cm.setCursor({ line: cur.line, ch: newCh });
                            }
                        },
                        render: function (el, data, c) {
                            var title = document.createElement('strong');
                            title.textContent = c.displayText;
                            title.style.color = '#fbbf24';
                            el.appendChild(title);
                            var desc = document.createElement('span');
                            desc.textContent = '  ' + (RAX_SNIPPETS.find(function (s) { return s.text === c.text; }) || { hint: '' }).hint;
                            desc.style.color = 'rgba(255,255,255,0.5)';
                            desc.style.fontSize = '11px';
                            desc.style.marginLeft = '8px';
                            el.appendChild(desc);
                        }
                    };
                }),
                from: { line: cur.line, ch: start },
                to: cur
            };
        }

        cmEditor.setOption('extraKeys', Object.assign({}, cmEditor.getOption('extraKeys') || {}, {
            'Ctrl-Space': function (cm) { CodeMirror.showHint(cm, raxHint, { completeSingle: false }); },
            'Cmd-Space': function (cm) { CodeMirror.showHint(cm, raxHint, { completeSingle: false }); }
        }));

        // Auto-trigger after typing `rax:` or `@` at word start
        cmEditor.on('inputRead', function (cm, change) {
            if (change.origin !== '+input') return;
            var cur = cm.getCursor();
            var line = cm.getLine(cur.line);
            var before = line.slice(Math.max(0, cur.ch - 4), cur.ch);
            if (/(?:^|[^A-Za-z0-9_])(rax:|@)$/.test(line.slice(0, cur.ch))) {
                setTimeout(function () { CodeMirror.showHint(cm, raxHint, { completeSingle: false }); }, 0);
            }
        });
    })();

    // ───────────────────────────────────────────────────────
    //  EDITOR PREFERENCES (persisted in localStorage)
    // ───────────────────────────────────────────────────────
    (function () {
        var PREF_KEY = 'raxboard.tmplEditorPrefs';
        var defaults = { font: 13, tab: 4, indentTabs: false, highlightLine: true };
        var prefs = defaults;
        try {
            var raw = localStorage.getItem(PREF_KEY);
            if (raw) prefs = Object.assign({}, defaults, JSON.parse(raw));
        } catch (e) {}

        function apply() {
            var cm = document.querySelector('.CodeMirror');
            if (cm) cm.style.fontSize = prefs.font + 'px';
            cmEditor.setOption('tabSize', prefs.tab);
            cmEditor.setOption('indentUnit', prefs.tab);
            cmEditor.setOption('indentWithTabs', !!prefs.indentTabs);
            cmEditor.setOption('styleActiveLine', !!prefs.highlightLine);
            cmEditor.refresh();
        }

        function save() {
            try { localStorage.setItem(PREF_KEY, JSON.stringify(prefs)); } catch (e) {}
        }

        // Wire UI
        var btn = document.getElementById('tmplPrefsBtn');
        var panel = document.getElementById('tmplPrefsPanel');
        var fontEl = document.getElementById('prefFont');
        var tabEl = document.getElementById('prefTab');
        var tabsEl = document.getElementById('prefIndentTabs');
        var hlEl = document.getElementById('prefHighlightLine');
        var fontVal = document.getElementById('prefFontVal');
        var tabVal = document.getElementById('prefTabVal');
        var resetBtn = document.getElementById('prefReset');
        if (!btn) return;

        function hydrateUI() {
            fontEl.value = prefs.font; fontVal.textContent = prefs.font;
            tabEl.value = prefs.tab; tabVal.textContent = prefs.tab;
            tabsEl.checked = !!prefs.indentTabs;
            hlEl.checked = !!prefs.highlightLine;
        }
        hydrateUI();
        apply();

        btn.addEventListener('click', function (e) {
            e.stopPropagation();
            panel.style.display = panel.style.display === 'none' ? 'block' : 'none';
        });
        document.addEventListener('click', function (e) {
            if (panel.style.display === 'block' && !panel.contains(e.target) && e.target !== btn) {
                panel.style.display = 'none';
            }
        });

        fontEl.addEventListener('input', function () { prefs.font = parseInt(fontEl.value, 10); fontVal.textContent = prefs.font; apply(); save(); });
        tabEl.addEventListener('input', function () { prefs.tab = parseInt(tabEl.value, 10); tabVal.textContent = prefs.tab; apply(); save(); });
        tabsEl.addEventListener('change', function () { prefs.indentTabs = tabsEl.checked; apply(); save(); });
        hlEl.addEventListener('change', function () { prefs.highlightLine = hlEl.checked; apply(); save(); });
        resetBtn.addEventListener('click', function () {
            prefs = Object.assign({}, defaults);
            hydrateUI(); apply(); save();
        });
    })();

    var wrapOn = false;
    function toggleWrap() {
        wrapOn = !wrapOn;
        cmEditor.setOption('lineWrapping', wrapOn);
        document.getElementById('wrapBtn').className = 'tmpl-tool-btn' + (wrapOn ? ' active' : '');
    }

    // ───────────────────────────────────────────────────────
    //  PRETTY-PRINT (HTML only — PHP blocks + script/style preserved)
    // ───────────────────────────────────────────────────────
    (function () {
        var btn = document.getElementById('tmplFormatBtn');
        if (!btn) return;
        btn.addEventListener('click', function () {
            var src = cmEditor.getValue();
            try { cmEditor.setValue(formatHtml(src)); } catch (e) { console.warn('format failed', e); }
        });

        function formatHtml(src) {
            // Stash protected regions
            var stash = [];
            function grab(re) {
                src = src.replace(re, function (m) { stash.push(m); return '\u0001' + (stash.length - 1) + '\u0001'; });
            }
            grab(/<\?[\s\S]*?\?>/g);
            grab(/<script[\s\S]*?<\/script>/gi);
            grab(/<style[\s\S]*?<\/style>/gi);
            grab(/<pre[\s\S]*?<\/pre>/gi);
            grab(/<textarea[\s\S]*?<\/textarea>/gi);

            // Collapse excess whitespace + newlines between tags
            src = src.replace(/>\s+</g, '>\n<');

            // Indent pass (simple depth-based, 4 spaces)
            var voids = ['area','base','br','col','embed','hr','img','input','link','meta','param','source','track','wbr'];
            var lines = src.split(/\n/);
            var depth = 0;
            var out = lines.map(function (l) {
                l = l.trim();
                if (!l) return '';
                if (/^<\//.test(l)) depth = Math.max(0, depth - 1);
                var indented = '    '.repeat(depth) + l;
                var tagMatch = l.match(/^<([a-zA-Z][a-zA-Z0-9-]*)/);
                if (tagMatch) {
                    var tag = tagMatch[1].toLowerCase();
                    var selfClose = /\/>$/.test(l) || voids.indexOf(tag) >= 0 || new RegExp('</' + tag + '>\\s*$').test(l);
                    if (!selfClose && /^<[^!?\/]/.test(l)) depth++;
                }
                return indented;
            }).join('\n');

            // Restore stash
            out = out.replace(/\u0001(\d+)\u0001/g, function (_, i) { return stash[Number(i)] || ''; });
            return out;
        }
    })();

    document.getElementById('templateForm').addEventListener('submit', function () { cmEditor.save(); });

    // ───────────────────────────────────────────────────────
    //  MINIFY ON SAVE (optional)
    //  Strips HTML comments + collapses whitespace, while preserving
    //  PHP blocks, script, style, pre, textarea regions.
    //  Preference persisted per style in localStorage.
    // ───────────────────────────────────────────────────────
    (function () {
        var MINIFY_KEY = 'raxboard.tmplMinify.<?= $styleId ?>';
        var toggle = document.getElementById('tmplMinifyToggle');
        if (!toggle) return;
        try { if (localStorage.getItem(MINIFY_KEY) === '1') toggle.checked = true; } catch (e) {}
        toggle.addEventListener('change', function () {
            try { localStorage.setItem(MINIFY_KEY, toggle.checked ? '1' : '0'); } catch (e) {}
        });

        function minify(src) {
            // Stash protected regions (PHP, script, style, pre, textarea, rax:php)
            var stash = [];
            function grab(re) {
                src = src.replace(re, function (m) { stash.push(m); return '\u0001' + (stash.length - 1) + '\u0001'; });
            }
            grab(/<\?[\s\S]*?\?>/g);
            grab(/<rax:php[\s\S]*?<\/rax:php>/g);
            grab(/<script[\s\S]*?<\/script>/gi);
            grab(/<style[\s\S]*?<\/style>/gi);
            grab(/<pre[\s\S]*?<\/pre>/gi);
            grab(/<textarea[\s\S]*?<\/textarea>/gi);

            // Strip HTML comments — but keep IE conditionals and Rax template-hook markers
            src = src.replace(/<!--(?!\s*(?:\[if |#|rax-hook))[\s\S]*?-->/g, '');
            // Collapse consecutive whitespace to a single space
            src = src.replace(/\s{2,}/g, ' ');
            // Trim around tag boundaries
            src = src.replace(/>\s+</g, '><');
            // Collapse inter-tag newlines entirely
            src = src.replace(/[\r\n]+/g, '');

            // Restore stash
            src = src.replace(/\u0001(\d+)\u0001/g, function (_, i) { return stash[Number(i)] || ''; });
            return src.trim();
        }

        document.getElementById('templateForm').addEventListener('submit', function (e) {
            if (!toggle.checked) return;
            if (isLess) return; // skip LESS — keep selector readability
            cmEditor.save();
            var ta = document.getElementById('template');
            if (!ta) return;
            try {
                ta.value = minify(ta.value);
            } catch (err) {
                console.warn('minify failed, saving original', err);
            }
        }, true); // capture phase so we mutate before any later submit handler
    })();

    // ───────────────────────────────────────────────────────
    //  UNSAVED-CHANGES GUARD + AUTO-SAVE DRAFT
    //  - beforeunload warns when dirty
    //  - localStorage draft saved 2s debounce
    //  - recovery prompt on load when stored draft != server content
    // ───────────────────────────────────────────────────────
    (function () {
        var initialContent = cmEditor.getValue();
        var initialTitle = (document.getElementById('title') || {}).value || '';
        var initialType = (document.getElementById('type') || {}).value || '';
        var isSubmitting = false;
        var draftKey = 'raxboard.tmplDraft.<?= (int) ($entry['template_id'] ?? 0) ?>.<?= $styleId ?>.<?= $isEdit ? 'edit' : 'add' ?>';

        function isDirty() {
            if (cmEditor.getValue() !== initialContent) return true;
            var t = document.getElementById('title');
            if (t && t.value !== initialTitle) return true;
            var ty = document.getElementById('type');
            if (ty && ty.value !== initialType) return true;
            return false;
        }

        window.addEventListener('beforeunload', function (e) {
            if (isSubmitting) return;
            if (!isDirty()) return;
            e.preventDefault();
            e.returnValue = '';
            return '';
        });

        // Draft recovery prompt
        try {
            var raw = localStorage.getItem(draftKey);
            if (raw) {
                var draft = JSON.parse(raw);
                if (draft && draft.content !== initialContent && draft.content.length > 0) {
                    var ageMin = Math.round((Date.now() - (draft.savedAt || 0)) / 60000);
                    var msg = 'Unsaved draft found (' + ageMin + ' min old, ' + draft.content.length + ' bytes). Restore?';
                    if (confirm(msg)) {
                        cmEditor.setValue(draft.content);
                        if (draft.title) {
                            var t = document.getElementById('title');
                            if (t) t.value = draft.title;
                        }
                        if (draft.type) {
                            var ty = document.getElementById('type');
                            if (ty) ty.value = draft.type;
                        }
                    } else {
                        localStorage.removeItem(draftKey);
                    }
                }
            }
        } catch (e) {}

        // Auto-save debounce
        var draftTimer = null;
        function saveDraft() {
            try {
                localStorage.setItem(draftKey, JSON.stringify({
                    content: cmEditor.getValue(),
                    title: (document.getElementById('title') || {}).value || '',
                    type: (document.getElementById('type') || {}).value || '',
                    savedAt: Date.now()
                }));
                var statusEl = document.getElementById('cm-draft-status');
                if (statusEl) {
                    statusEl.textContent = '✓ draft saved';
                    statusEl.style.opacity = '1';
                    setTimeout(function () { statusEl.style.opacity = '0.5'; }, 1200);
                }
            } catch (e) {}
        }
        cmEditor.on('change', function () {
            clearTimeout(draftTimer);
            draftTimer = setTimeout(saveDraft, 2000);
        });

        document.getElementById('templateForm').addEventListener('submit', function () {
            isSubmitting = true;
            try { localStorage.removeItem(draftKey); } catch (e) {}
        });
    })();

    // ───────────────────────────────────────────────────────
    //  KEYBOARD SHORTCUTS
    //  Ctrl/Cmd+Shift+D → Side-by-side diff modal
    //  Ctrl/Cmd+Shift+P → Preview panel toggle
    //  Ctrl/Cmd+Shift+K → Revert to core (with confirm)
    //  Alt+H            → Scroll to history card
    //  Ctrl/Cmd+Shift+, → Prefs popover
    // ───────────────────────────────────────────────────────
    (function () {
        function key(e, k) {
            return (e.ctrlKey || e.metaKey) && e.shiftKey && e.key.toLowerCase() === k;
        }
        document.addEventListener('keydown', function (e) {
            // Skip while typing in the editor's search/replace dialogs
            if (e.target.closest && e.target.closest('.CodeMirror-dialog')) return;

            if (key(e, 'd')) {
                var b = document.getElementById('tmplSideBySideBtn');
                if (b) { e.preventDefault(); b.click(); }
            } else if (key(e, 'p')) {
                var b = document.getElementById('tmplPreviewBtn');
                if (b) { e.preventDefault(); b.click(); }
            } else if (key(e, 'k')) {
                var f = document.querySelector('form[action$="/revert-to-core"]');
                if (f) { e.preventDefault(); f.requestSubmit ? f.requestSubmit() : f.submit(); }
            } else if (e.altKey && e.key.toLowerCase() === 'h') {
                var h = document.getElementById('tmplHistoryCard');
                if (h) { e.preventDefault(); h.scrollIntoView({ behavior: 'smooth', block: 'start' }); }
            } else if (key(e, ',')) {
                var p = document.getElementById('tmplPrefsBtn');
                if (p) { e.preventDefault(); p.click(); }
            }
        });
    })();

    // ───────────────────────────────────────────────────────
    //  LESS / CSS LIGHTWEIGHT LINT
    //  Pure-JS structural checks — no server roundtrip, no CDN.
    // ───────────────────────────────────────────────────────
    (function () {
        if (!isLess) return;

        var statusEl = document.createElement('div');
        statusEl.id = 'tmpl-validate-status';
        statusEl.style.cssText = 'margin-top:10px;padding:10px 14px;border-radius:6px;font-size:12.5px;display:none;font-family:"JetBrains Mono",ui-monospace,monospace;';
        var wrap = document.querySelector('.CodeMirror').parentElement;
        wrap.parentElement.insertBefore(statusEl, wrap.nextSibling);

        function lintLess(src) {
            var errors = [];
            // Strip // line comments and /* */ block comments (preserve line count)
            var stripped = src.replace(/\/\*[\s\S]*?\*\//g, function (m) { return m.replace(/[^\n]/g, ' '); })
                              .replace(/\/\/[^\n]*/g, function (m) { return m.replace(/[^\n]/g, ' '); });

            // Balance check: braces and parens
            var depthBrace = 0, depthParen = 0;
            var firstOffender = null;
            var inStr = null;
            var line = 1;
            for (var i = 0; i < stripped.length; i++) {
                var c = stripped[i];
                if (c === '\n') line++;
                if (inStr) {
                    if (c === '\\') { i++; continue; }
                    if (c === inStr) inStr = null;
                    continue;
                }
                if (c === '"' || c === "'") { inStr = c; continue; }
                if (c === '{') depthBrace++;
                else if (c === '}') {
                    depthBrace--;
                    if (depthBrace < 0 && !firstOffender) firstOffender = { line: line, msg: 'Unexpected "}"' };
                }
                else if (c === '(') depthParen++;
                else if (c === ')') {
                    depthParen--;
                    if (depthParen < 0 && !firstOffender) firstOffender = { line: line, msg: 'Unexpected ")"' };
                }
            }
            if (inStr) errors.push({ line: line, msg: 'Unterminated string literal' });
            if (firstOffender) errors.push(firstOffender);
            if (depthBrace > 0) errors.push({ line: line, msg: 'Missing ' + depthBrace + ' closing brace(s) "}"' });
            if (depthParen > 0) errors.push({ line: line, msg: 'Missing ' + depthParen + ' closing paren(s) ")"' });

            // Known at-rules (LESS + common CSS)
            var validAtRules = ['import', 'media', 'supports', 'charset', 'keyframes',
                '-webkit-keyframes', '-moz-keyframes', '-o-keyframes', 'font-face',
                'page', 'namespace', 'document', 'container', 'layer', 'property',
                'font-feature-values', 'counter-style', 'scope', 'starting-style',
                'viewport', '-ms-viewport', 'plugin', 'options'];
            var atRuleRe = /@([-a-zA-Z_][-a-zA-Z0-9_]*)/g;
            var lines = stripped.split('\n');
            lines.forEach(function (l, idx) {
                var m;
                atRuleRe.lastIndex = 0;
                while ((m = atRuleRe.exec(l)) !== null) {
                    var name = m[1];
                    // LESS variable use: @foo: or @foo (reference) — skip when followed by : or used in value position
                    // Detect top-level unknown @-rules only (simple heuristic: first non-ws char on line)
                    var before = l.slice(0, m.index).trim();
                    if (before !== '' && before !== ';' && before !== '}') continue; // likely variable ref inside value
                    if (validAtRules.indexOf(name.toLowerCase()) >= 0) continue;
                    // Assume LESS variable declaration (contains :) — skip
                    if (l.slice(m.index).match(/^@[-a-zA-Z_][-a-zA-Z0-9_]*\s*:/)) continue;
                }
            });

            return errors;
        }

        function render(errors) {
            cmEditor.getAllMarks().forEach(function(m){ m.clear(); });
            if (!errors || errors.length === 0) {
                statusEl.style.display = 'block';
                statusEl.style.background = 'rgba(34,197,94,0.10)';
                statusEl.style.color = '#22c55e';
                statusEl.style.border = '1px solid rgba(34,197,94,0.25)';
                statusEl.innerHTML = '<i class="fas fa-circle-check"></i> LESS / CSS structure OK';
                return;
            }
            statusEl.style.display = 'block';
            statusEl.style.background = 'rgba(239,68,68,0.10)';
            statusEl.style.color = '#fca5a5';
            statusEl.style.border = '1px solid rgba(239,68,68,0.30)';
            var html = '<i class="fas fa-triangle-exclamation"></i> <strong>' + errors.length + ' issue' + (errors.length === 1 ? '' : 's') + ':</strong><ul class="rbs7-3d2a3ff3">';
            errors.slice(0, 5).forEach(function (e) {
                html += '<li>Line ' + e.line + ': ' + String(e.msg).replace(/[<>&]/g, function(c){return{'<':'&lt;','>':'&gt;','&':'&amp;'}[c];}) + '</li>';
                if (e.line > 0 && e.line <= cmEditor.lineCount()) {
                    var from = {line: e.line - 1, ch: 0};
                    var to   = {line: e.line - 1, ch: cmEditor.getLine(e.line - 1).length};
                    cmEditor.markText(from, to, {className: 'cm-parse-error'});
                }
            });
            html += '</ul>';
            statusEl.innerHTML = html;
        }

        var timer = null;
        function run() {
            var src = cmEditor.getValue();
            if (src.trim() === '') { statusEl.style.display = 'none'; return; }
            render(lintLess(src));
        }
        cmEditor.on('change', function () {
            clearTimeout(timer);
            timer = setTimeout(run, 400);
        });
        setTimeout(run, 200);
    })();

    // ───────────────────────────────────────────────────────
    //  LIVE COMPILE VALIDATION (server-side, for .php templates)
    //  POSTs the source to /admin/styles/templates/validate on a 600ms debounce
    //  after each change. Parse errors are shown in a panel under the editor.
    // ───────────────────────────────────────────────────────
    (function () {
        if (isLess) return; // LESS handled by client-side linter above

        var statusEl = document.createElement('div');
        statusEl.id = 'tmpl-validate-status';
        statusEl.style.cssText = 'margin-top:10px;padding:10px 14px;border-radius:6px;font-size:12.5px;display:none;font-family:"JetBrains Mono",ui-monospace,monospace;';
        var wrap = document.querySelector('.CodeMirror').parentElement;
        wrap.parentElement.insertBefore(statusEl, wrap.nextSibling);

        var csrfToken = document.querySelector('meta[name="csrf-token"]')?.content || '';
        var timer = null;

        function render(result) {
            if (result.ok) {
                statusEl.style.display = 'block';
                statusEl.style.background = 'rgba(34,197,94,0.10)';
                statusEl.style.color = '#22c55e';
                statusEl.style.border = '1px solid rgba(34,197,94,0.25)';
                statusEl.innerHTML = '<i class="fas fa-circle-check"></i> Template syntax OK';
                cmEditor.getAllMarks().forEach(function(m){ m.clear(); });
            } else {
                statusEl.style.display = 'block';
                statusEl.style.background = 'rgba(239,68,68,0.10)';
                statusEl.style.color = '#fca5a5';
                statusEl.style.border = '1px solid rgba(239,68,68,0.30)';
                var loc = result.line ? ' (line ' + result.line + ')' : '';
                statusEl.innerHTML = '<i class="fas fa-triangle-exclamation"></i> <strong>Parse error' + loc + ':</strong> ' +
                    String(result.error || 'Unknown error').replace(/[<>&]/g, function(c){return{'<':'&lt;','>':'&gt;','&':'&amp;'}[c];});

                // Mark the offending line in the gutter if we have one
                cmEditor.getAllMarks().forEach(function(m){ m.clear(); });
                if (result.line && result.line > 0 && result.line <= cmEditor.lineCount()) {
                    var from = {line: result.line - 1, ch: 0};
                    var to   = {line: result.line - 1, ch: cmEditor.getLine(result.line - 1).length};
                    cmEditor.markText(from, to, {className: 'cm-parse-error'});
                    cmEditor.scrollIntoView(from, 100);
                }
            }
        }

        function validate() {
            var src = cmEditor.getValue();
            if (src.trim() === '') {
                statusEl.style.display = 'none';
                return;
            }
            var fd = new FormData();
            fd.append('template', src);
            if (csrfToken) fd.append('_token', csrfToken);

            fetch('/admin/styles/templates/validate', {
                method: 'POST',
                headers: csrfToken ? {'X-CSRF-TOKEN': csrfToken} : {},
                body: fd,
                credentials: 'same-origin'
            })
            .then(function(r){ return r.ok ? r.json() : Promise.reject(r.status); })
            .then(render)
            .catch(function(){ statusEl.style.display = 'none'; });
        }

        cmEditor.on('change', function() {
            clearTimeout(timer);
            timer = setTimeout(validate, 600);
        });

        // Initial check
        setTimeout(validate, 300);

        // Block submit if current state is a known parse error
        document.getElementById('templateForm').addEventListener('submit', function(e) {
            if (statusEl.style.display !== 'none' && statusEl.style.background.indexOf('239') >= 0) {
                if (!confirm('Template has parse errors. Save anyway?')) {
                    e.preventDefault();
                }
            }
        });
    })();
</script>
<style>
    .cm-parse-error { background: rgba(239, 68, 68, 0.18); }
    /* Rax directive overlay tokens */
    .cm-s-raxboard .cm-rax-directive { color: #fbbf24; font-weight: 600; }
    .cm-s-raxboard .cm-rax-interp { color: #34d399; font-weight: 500; background: rgba(52,211,153,0.08); border-radius: 2px; padding: 0 1px; }
    .cm-s-raxboard .cm-rax-at { color: #f472b6; font-weight: 600; }
</style>

<rax:if is="$isEdit">
<!-- Pin toggle JS -->
<script>
(function () {
    var btn = document.getElementById('tmplPinBtn');
    if (!btn) return;
    var csrf = '<?= htmlspecialchars($csrf_token ?? '') ?>';
    btn.addEventListener('click', function () {
        var fd = new FormData();
        fd.append('_csrf_token', csrf);
        btn.disabled = true;
        fetch('/admin/styles/templates/' + btn.dataset.templateId + '/favorite-toggle', {
            method: 'POST', body: fd, credentials: 'same-origin'
        })
        .then(function (r) { return r.json(); })
        .then(function (d) {
            btn.disabled = false;
            if (!d.ok) return;
            var pinned = d.state === 'pinned';
            btn.dataset.pinned = pinned ? '1' : '0';
            var icon = btn.querySelector('i');
            var lbl = btn.querySelector('.tmpl-pin-label');
            if (icon) icon.style.color = pinned ? 'var(--color-primary-400)' : '';
            if (lbl) lbl.textContent = pinned ? '<?= addslashes($p('admin.tmpl_unpin_btn') ?? 'Unpin') ?>' : '<?= addslashes($p('admin.tmpl_pin_btn') ?? 'Pin') ?>';
        });
    });
})();
</script>

<!-- Sandbox modal -->
<div id="tmplSandboxModal" role="dialog" aria-modal="true" class="hidden rbs7-d03a617c">
    <div class="rbs7-68c39be5">
        <div class="rbs7-5ea551db">
            <div class="rbs7-c367548a">
                <i class="fas fa-vial rbs7-6fb3ea64"></i>
                <strong><?= $p('admin.tmpl_sandbox_title') ?? 'Template sandbox' ?></strong>
                <span id="tmplSandboxMeta" class="text-xs text-dim"></span>
            </div>
            <button type="button" id="tmplSandboxClose" class="btn btn-sm btn-ghost"><i class="fas fa-xmark"></i></button>
        </div>
        <div class="rbs7-6b2e9278">
            <div class="rbs7-ff2e51eb">
                <div class="rbs7-b6f3bfd1">
                    <?= $p('admin.tmpl_sandbox_vars_label') ?? 'Test variables (JSON)' ?>
                </div>
                <textarea class="rbs7-f8826855" id="tmplSandboxVars">{"thread":{"id":1,"title":"Example thread"},"user":{"id":1,"username":"admin"}}</textarea>
                <div class="rbs7-c6c4764f">
                    <button type="button" id="tmplSandboxRun" class="btn btn-primary btn-sm"><i class="fas fa-play mr-1"></i> <?= $p('admin.tmpl_sandbox_run') ?? 'Render' ?></button>
                    <label class="inline-flex items-center gap-1 text-xs text-dim ml-2 cursor-pointer" title="Use current editor content instead of saved template">
                        <input type="checkbox" id="tmplSandboxUseEditor" checked> editor body
                    </label>
                </div>
            </div>
            <div class="rbs7-13c763fe">
                <div class="rbs7-c9a40ebd">
                    <span><?= $p('admin.tmpl_sandbox_output') ?? 'Output' ?></span>
                    <span id="tmplSandboxDuration"></span>
                </div>
                <iframe class="rbs7-ef8ed4c1" id="tmplSandboxFrame" sandbox="allow-same-origin"></iframe>
                <pre class="rbs7-395915c6" id="tmplSandboxError"></pre>
            </div>
        </div>
    </div>
</div>

<!-- 3-way merge modal -->
<div id="tmplMergeModal" role="dialog" aria-modal="true" class="hidden rbs7-de76220d">
    <div class="rbs7-7e50cfa5">
        <div class="rbs7-5ea551db">
            <div class="rbs7-c367548a">
                <i class="fas fa-code-merge rbs7-6fb3ea64"></i>
                <strong><?= $p('admin.tmpl_merge_title') ?? 'Three-way merge' ?></strong>
                <code class="rbs7-14f16bfe"><?= htmlspecialchars($entry['title'] ?? '') ?></code>
                <span id="tmplMergeMeta" class="text-xs text-dim"></span>
            </div>
            <button type="button" id="tmplMergeClose" class="btn btn-sm btn-ghost"><i class="fas fa-xmark"></i></button>
        </div>
        <div class="rbs7-f35f78ec">
            <div class="rbs7-ff2e51eb">
                <div class="rbs7-321ddb06">
                    <?= $p('admin.tmpl_merge_old_core') ?? 'Old core (last-known)' ?> <span id="tmplMergeOldSource" class="opacity-70"></span>
                </div>
                <textarea class="rbs7-e585841c" id="tmplMergeOldCore" readonly></textarea>
            </div>
            <div class="rbs7-ff2e51eb">
                <div class="rbs7-e117733d">
                    <?= $p('admin.tmpl_merge_new_core') ?? 'New core (on disk)' ?>
                </div>
                <textarea class="rbs7-76d13151" id="tmplMergeNewCore" readonly></textarea>
            </div>
            <div class="rbs7-13c763fe">
                <div class="rbs7-36b87692">
                    <?= $p('admin.tmpl_merge_override') ?? 'Your override' ?> <span class="opacity-70">(editable)</span>
                </div>
                <textarea class="rbs7-ec438f7c" id="tmplMergeMerged"></textarea>
            </div>
        </div>
        <div class="rbs7-f11a8ddf">
            <button type="button" id="tmplMergeAccept" class="btn btn-primary btn-sm"><i class="fas fa-check mr-1"></i> <?= $p('admin.tmpl_merge_accept') ?? 'Accept merge' ?> → editor</button>
            <button type="button" id="tmplMergeCancelBtn" class="btn btn-ghost btn-sm"><?= $p('admin.tmpl_merge_cancel') ?? 'Cancel' ?></button>
        </div>
    </div>
</div>

<script>
(function () {
    var tid = <?= (int) ($entry['template_id'] ?? 0) ?>;
    var csrf = '<?= htmlspecialchars($csrf_token ?? '') ?>';

    // ── Sandbox ──
    var sbBtn = document.getElementById('tmplSandboxBtn');
    var sbModal = document.getElementById('tmplSandboxModal');
    var sbClose = document.getElementById('tmplSandboxClose');
    var sbRun = document.getElementById('tmplSandboxRun');
    var sbVars = document.getElementById('tmplSandboxVars');
    var sbFrame = document.getElementById('tmplSandboxFrame');
    var sbErr = document.getElementById('tmplSandboxError');
    var sbDuration = document.getElementById('tmplSandboxDuration');
    var sbUseEditor = document.getElementById('tmplSandboxUseEditor');

    if (sbBtn) {
        sbBtn.addEventListener('click', function () { sbModal.classList.remove('hidden'); sbModal.style.display = 'flex'; });
        sbClose.addEventListener('click', function () { sbModal.classList.add('hidden'); sbModal.style.display = 'none'; });
        sbModal.addEventListener('click', function (e) { if (e.target === sbModal) { sbModal.classList.add('hidden'); sbModal.style.display = 'none'; } });

        sbRun.addEventListener('click', function () {
            var fd = new FormData();
            fd.append('_csrf_token', csrf);
            fd.append('vars_json', sbVars.value);
            if (sbUseEditor.checked) { try { cmEditor.save(); } catch (e) {} fd.append('body', document.getElementById('template').value); }
            sbRun.disabled = true;
            sbErr.style.display = 'none';
            sbDuration.textContent = 'rendering…';
            fetch('/admin/styles/templates/' + tid + '/sandbox', { method: 'POST', body: fd, credentials: 'same-origin' })
                .then(function (r) { return r.json(); })
                .then(function (d) {
                    sbRun.disabled = false;
                    sbDuration.textContent = (d.duration_ms || 0) + ' ms · ' + (d.output_bytes || 0) + ' B';
                    if (!d.ok) {
                        sbErr.style.display = 'block';
                        sbErr.textContent = d.error || 'render failed';
                        sbFrame.srcdoc = '';
                    } else {
                        sbErr.style.display = 'none';
                        sbFrame.srcdoc = d.output || '<em>Empty output</em>';
                    }
                })
                .catch(function () { sbRun.disabled = false; sbErr.style.display = 'block'; sbErr.textContent = 'network error'; });
        });
    }

    // ── 3-way merge ──
    var mgBtn = document.getElementById('tmplMergeBtn');
    var mgModal = document.getElementById('tmplMergeModal');
    var mgClose = document.getElementById('tmplMergeClose');
    var mgCancel = document.getElementById('tmplMergeCancelBtn');
    var mgAccept = document.getElementById('tmplMergeAccept');
    var mgOld = document.getElementById('tmplMergeOldCore');
    var mgNew = document.getElementById('tmplMergeNewCore');
    var mgMerged = document.getElementById('tmplMergeMerged');
    var mgMeta = document.getElementById('tmplMergeMeta');
    var mgOldSource = document.getElementById('tmplMergeOldSource');

    function openMerge() {
        mgModal.classList.remove('hidden'); mgModal.style.display = 'flex';
        mgOld.value = 'Loading…'; mgNew.value = ''; mgMerged.value = ''; mgMeta.textContent = '';
        fetch('/admin/styles/templates/' + tid + '/merge-data', { credentials: 'same-origin' })
            .then(function (r) { return r.json(); })
            .then(function (d) {
                if (!d.ok) { mgOld.value = 'Failed: ' + (d.error || 'unknown'); return; }
                mgOld.value = d.old_core || '(no baseline recorded)';
                mgNew.value = d.new_core || '(no core file on disk)';
                mgMerged.value = d.override || '';
                mgOldSource.textContent = 'source: ' + (d.old_source || '?');
                mgMeta.textContent = d.core_found ? 'core on disk detected' : 'no core on disk';
            });
    }
    function closeMerge() { mgModal.classList.add('hidden'); mgModal.style.display = 'none'; }

    if (mgBtn) {
        mgBtn.addEventListener('click', openMerge);
        mgClose.addEventListener('click', closeMerge);
        mgCancel.addEventListener('click', closeMerge);
        mgModal.addEventListener('click', function (e) { if (e.target === mgModal) closeMerge(); });
        mgAccept.addEventListener('click', function () {
            cmEditor.setValue(mgMerged.value);
            closeMerge();
        });
    }
})();
</script>

<!-- AI rewrite modal -->
<div id="tmplAiModal" role="dialog" aria-modal="true" class="hidden rbs7-d03a617c">
    <div class="rbs7-58acb0fd">
        <div class="rbs7-5ea551db">
            <div class="rbs7-c367548a">
                <i class="fas fa-wand-magic-sparkles rbs7-6fb3ea64"></i>
                <strong><?= $p('admin.tmpl_ai_title') ?? 'AI rewrite with Claude' ?></strong>
                <span id="tmplAiMeta" class="text-xs text-dim"></span>
            </div>
            <button type="button" id="tmplAiClose" class="btn btn-sm btn-ghost"><i class="fas fa-xmark"></i></button>
        </div>
        <div id="tmplAiKeyMissing" class="hidden rbs7-cb5770aa">
            <i class="fas fa-triangle-exclamation"></i> <?= $p('admin.tmpl_ai_no_key') ?? 'Claude API key not configured. Set template_ai_api_key in admin options.' ?>
        </div>
        <div class="rbs7-e057c0e4">
            <div class="text-xs text-dim mb-2"><?= $p('admin.tmpl_ai_presets') ?? 'Presets' ?>:</div>
            <div id="tmplAiPresets" class="flex flex-wrap gap-2"></div>
        </div>
        <div class="rbs7-0d6770c1">
            <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_ai_custom_prompt') ?? 'Custom instruction' ?></label>
            <textarea id="tmplAiPrompt" class="form-control rbs7-1fb1ada5" rows="3" placeholder="e.g. Add comments explaining what each section does"></textarea>
            <div class="flex items-center gap-2 mt-2">
                <button type="button" id="tmplAiRun" class="btn btn-primary btn-sm"><i class="fas fa-wand-magic-sparkles mr-1"></i> <?= $p('admin.tmpl_ai_run') ?? 'Generate' ?></button>
                <label class="inline-flex items-center gap-1 text-xs text-dim ml-2 cursor-pointer">
                    <input type="checkbox" id="tmplAiUseSelection"> Selection only
                </label>
                <span id="tmplAiStatus" class="text-xs text-dim ml-auto"></span>
            </div>
        </div>
        <div class="rbs7-6b2e9278">
            <div class="rbs7-ff2e51eb">
                <div class="rbs7-6abf42e5">Current</div>
                <textarea class="rbs7-e585841c" id="tmplAiOriginal" readonly></textarea>
            </div>
            <div class="rbs7-13c763fe">
                <div class="rbs7-6836480f">AI suggestion (editable before accept)</div>
                <textarea class="rbs7-ec438f7c" id="tmplAiSuggestion"></textarea>
            </div>
        </div>
        <div class="rbs7-f11a8ddf">
            <button type="button" id="tmplAiAccept" class="btn btn-primary btn-sm" disabled><i class="fas fa-check mr-1"></i> <?= $p('admin.tmpl_ai_accept') ?? 'Replace with suggestion' ?></button>
            <button type="button" id="tmplAiReject" class="btn btn-ghost btn-sm"><?= $p('admin.tmpl_ai_reject') ?? 'Discard' ?></button>
        </div>
    </div>
</div>

<script>
(function () {
    var tid = <?= (int) ($entry['template_id'] ?? 0) ?>;
    var csrf = '<?= htmlspecialchars($csrf_token ?? '') ?>';
    var btn = document.getElementById('tmplAiBtn');
    if (!btn) return;
    var modal = document.getElementById('tmplAiModal');
    var closeBtn = document.getElementById('tmplAiClose');
    var keyMissing = document.getElementById('tmplAiKeyMissing');
    var presetsEl = document.getElementById('tmplAiPresets');
    var promptEl = document.getElementById('tmplAiPrompt');
    var runBtn = document.getElementById('tmplAiRun');
    var statusEl = document.getElementById('tmplAiStatus');
    var origEl = document.getElementById('tmplAiOriginal');
    var suggEl = document.getElementById('tmplAiSuggestion');
    var acceptBtn = document.getElementById('tmplAiAccept');
    var rejectBtn = document.getElementById('tmplAiReject');
    var selOnly = document.getElementById('tmplAiUseSelection');
    var meta = document.getElementById('tmplAiMeta');

    function getBody() {
        try { cmEditor.save(); } catch (e) {}
        if (selOnly.checked) {
            var sel = cmEditor.getSelection();
            if (sel && sel.length > 0) return sel;
        }
        return document.getElementById('template').value;
    }

    function show() {
        modal.classList.remove('hidden'); modal.style.display = 'flex';
        origEl.value = getBody();
        suggEl.value = '';
        acceptBtn.disabled = true;
        meta.textContent = '';
        statusEl.textContent = '';
        keyMissing.classList.add('hidden');
        // Load presets + check key
        fetch('/admin/styles/templates/ai-presets', { credentials: 'same-origin' })
            .then(function (r) { return r.json(); })
            .then(function (d) {
                if (!d.has_key) keyMissing.classList.remove('hidden');
                presetsEl.innerHTML = '';
                (d.presets || []).forEach(function (ps) {
                    var b = document.createElement('button');
                    b.type = 'button';
                    b.className = 'btn btn-ghost btn-sm';
                    b.innerHTML = '<i class="fas ' + (ps.icon || 'fa-wand-magic-sparkles') + ' mr-1"></i>' + (ps.name);
                    b.title = ps.prompt;
                    b.addEventListener('click', function () { promptEl.value = ps.prompt; promptEl.focus(); });
                    presetsEl.appendChild(b);
                });
            });
    }
    function hide() { modal.classList.add('hidden'); modal.style.display = 'none'; }

    btn.addEventListener('click', show);
    closeBtn.addEventListener('click', hide);
    rejectBtn.addEventListener('click', hide);
    modal.addEventListener('click', function (e) { if (e.target === modal) hide(); });

    runBtn.addEventListener('click', function () {
        var body = origEl.value;
        var prompt = (promptEl.value || '').trim();
        if (prompt === '') { statusEl.textContent = 'Enter an instruction or pick a preset'; return; }
        runBtn.disabled = true;
        acceptBtn.disabled = true;
        statusEl.textContent = 'generating…';
        suggEl.value = '';
        var fd = new FormData();
        fd.append('_csrf_token', csrf);
        fd.append('body', body);
        fd.append('prompt', prompt);
        fetch('/admin/styles/templates/' + tid + '/ai-rewrite', {
            method: 'POST', body: fd, credentials: 'same-origin'
        })
        .then(function (r) { return r.json(); })
        .then(function (d) {
            runBtn.disabled = false;
            if (!d.ok) {
                statusEl.textContent = 'error: ' + (d.error || 'unknown');
                return;
            }
            suggEl.value = d.suggestion || '';
            acceptBtn.disabled = suggEl.value === '';
            var u = d.usage || {};
            meta.textContent = (u.input_tokens || 0) + ' in / ' + (u.output_tokens || 0) + ' out tokens';
            statusEl.textContent = 'done';
        })
        .catch(function (e) {
            runBtn.disabled = false;
            statusEl.textContent = 'network error';
        });
    });

    acceptBtn.addEventListener('click', function () {
        var newBody = suggEl.value;
        if (!newBody) return;
        if (selOnly.checked && cmEditor.getSelection()) {
            cmEditor.replaceSelection(newBody);
        } else {
            cmEditor.setValue(newBody);
        }
        hide();
    });
})();
</script>
</rax:if>

<rax:if is="$isEdit">
<!-- Preview panel (slide-in from right) -->
<?php
    $__previewTitle = $entry['title'] ?? '';
    $__previewGuess = '/';
    if (str_starts_with($__previewTitle, 'thread/')) $__previewGuess = '/thread/1';
    elseif (str_starts_with($__previewTitle, 'forum/')) $__previewGuess = '/forum/1';
    elseif (str_starts_with($__previewTitle, 'members/')) $__previewGuess = '/members';
    elseif (str_starts_with($__previewTitle, 'profile/')) $__previewGuess = '/members/1';
    elseif (str_starts_with($__previewTitle, 'admin/')) $__previewGuess = '/admin';
    elseif (str_starts_with($__previewTitle, 'conversation/')) $__previewGuess = '/conversations';
    elseif (str_starts_with($__previewTitle, 'auth/')) $__previewGuess = '/login';
    elseif (str_starts_with($__previewTitle, 'account/')) $__previewGuess = '/account/settings';
    elseif (str_starts_with($__previewTitle, 'search/')) $__previewGuess = '/search';
    elseif (str_starts_with($__previewTitle, 'notifications')) $__previewGuess = '/notifications';
    elseif (str_starts_with($__previewTitle, 'whats_new')) $__previewGuess = '/whats-new';
    elseif (str_starts_with($__previewTitle, 'trending')) $__previewGuess = '/trending';
    elseif (str_starts_with($__previewTitle, 'tags')) $__previewGuess = '/tags';
?>
<style>
    #tmplPreviewPanel { position: fixed; top: 0; right: 0; height: 100vh; width: 560px; max-width: 50vw; background: var(--color-dark-surface); border-left: 1px solid var(--color-border-dark); box-shadow: -4px 0 20px rgba(0,0,0,0.35); z-index: 9998; display: flex; flex-direction: column; transform: translateX(100%); transition: transform 0.25s ease; }
    #tmplPreviewPanel.open { transform: translateX(0); }
    #tmplPreviewPanel .pp-head { padding: 10px 12px; display: flex; align-items: center; gap: 8px; border-bottom: 1px solid var(--color-border-dark); }
    #tmplPreviewPanel .pp-head input { flex: 1; }
    #tmplPreviewPanel iframe { flex: 1; width: 100%; border: 0; background: #fff; }
    #tmplPreviewPanel .pp-meta { padding: 6px 12px; font-size: 11px; color: var(--color-text-dark-secondary, #94a3b8); border-top: 1px solid var(--color-border-dark); display: flex; justify-content: space-between; }
</style>
<aside id="tmplPreviewPanel" aria-label="Template preview">
    <div class="pp-head">
        <i class="fas fa-eye rbs7-6fb3ea64"></i>
        <select id="tmplPreviewSelect" class="form-control form-control-sm rbs7-4f15898a">
            <option value="<?= htmlspecialchars($__previewGuess) ?>" selected><?= $p('admin.tmpl_preview_guessed') ?? 'Guessed' ?>: <?= htmlspecialchars($__previewGuess) ?></option>
            <option value="/">/ (home)</option>
            <option value="/forum">/forum</option>
            <option value="/thread/1">/thread/1</option>
            <option value="/members">/members</option>
            <option value="/search">/search</option>
            <option value="/whats-new">/whats-new</option>
            <option value="/trending">/trending</option>
            <option value="/login">/login</option>
            <option value="/admin">/admin</option>
        </select>
        <input type="text" id="tmplPreviewUrl" class="form-control form-control-sm" value="<?= htmlspecialchars($__previewGuess) ?>" placeholder="/path">
        <button type="button" id="tmplPreviewGo" class="btn btn-sm btn-primary"><i class="fas fa-play"></i></button>
        <button type="button" id="tmplPreviewClose" class="btn btn-sm btn-ghost"><i class="fas fa-xmark"></i></button>
    </div>
    <iframe id="tmplPreviewFrame" sandbox="allow-same-origin allow-scripts allow-forms" referrerpolicy="same-origin"></iframe>
    <div class="pp-meta">
        <span><i class="fas fa-circle-info"></i> <?= $p('admin.tmpl_preview_note') ?? 'Shows saved state. Save first, then reload.' ?></span>
        <button type="button" id="tmplPreviewReload" class="btn btn-sm btn-ghost" title="Reload">
            <i class="fas fa-rotate"></i>
        </button>
    </div>
</aside>
<script>
(function () {
    var btn = document.getElementById('tmplPreviewBtn');
    var panel = document.getElementById('tmplPreviewPanel');
    var urlInput = document.getElementById('tmplPreviewUrl');
    var selectEl = document.getElementById('tmplPreviewSelect');
    var goBtn = document.getElementById('tmplPreviewGo');
    var closeBtn = document.getElementById('tmplPreviewClose');
    var reloadBtn = document.getElementById('tmplPreviewReload');
    var frame = document.getElementById('tmplPreviewFrame');
    if (!btn || !panel) return;

    function load(url) {
        if (!url || url.charAt(0) !== '/') url = '/' + (url || '');
        frame.src = url;
    }
    function open() {
        panel.classList.add('open');
        if (!frame.src || frame.src === 'about:blank') load(urlInput.value);
    }
    function close() { panel.classList.remove('open'); }

    btn.addEventListener('click', function () {
        panel.classList.contains('open') ? close() : open();
    });
    closeBtn.addEventListener('click', close);
    goBtn.addEventListener('click', function () { load(urlInput.value); });
    urlInput.addEventListener('keydown', function (e) {
        if (e.key === 'Enter') { e.preventDefault(); load(urlInput.value); }
    });
    selectEl.addEventListener('change', function () {
        urlInput.value = selectEl.value;
        load(selectEl.value);
    });
    reloadBtn.addEventListener('click', function () {
        try { frame.contentWindow.location.reload(); } catch (e) { load(urlInput.value); }
    });
})();
</script>

<!-- Side-by-side diff modal -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/merge/merge.min.css">
<style>
    #tmplDiffModal { position: fixed; inset: 0; background: rgba(0,0,0,0.7); z-index: 9999; display: none; align-items: center; justify-content: center; padding: 24px; }
    #tmplDiffModal.open { display: flex; }
    #tmplDiffModal .tmpl-diff-shell { background: var(--color-dark-surface); border: 1px solid var(--color-border-dark); border-radius: 10px; width: 100%; max-width: 1400px; height: 90vh; display: flex; flex-direction: column; overflow: hidden; }
    #tmplDiffModal .tmpl-diff-head { display: flex; align-items: center; justify-content: space-between; padding: 10px 16px; border-bottom: 1px solid var(--color-border-dark); }
    #tmplDiffModal .tmpl-diff-body { flex: 1; overflow: hidden; position: relative; }
    #tmplDiffModal .CodeMirror-merge { height: 100%; border: 0; }
    #tmplDiffModal .CodeMirror { height: 100%; background: #1a1b2e; color: #d4d4d8; font-family: 'JetBrains Mono', monospace; font-size: 12.5px; }
    #tmplDiffModal .CodeMirror-merge-gap { background: #141525; }
    #tmplDiffModal .CodeMirror-merge-copy, #tmplDiffModal .CodeMirror-merge-copy-reverse { color: var(--color-primary-400); }
    #tmplDiffModal .tmpl-diff-legend span { margin-right: 10px; font-size: 11px; color: var(--color-text-dark-secondary, #94a3b8); }
</style>
<div id="tmplDiffModal" role="dialog" aria-modal="true">
    <div class="tmpl-diff-shell">
        <div class="tmpl-diff-head">
            <div class="rbs7-c367548a">
                <i class="fas fa-columns rbs7-6fb3ea64"></i>
                <strong><?= $p('admin.tmpl_side_by_side_title') ?? 'Core vs. Override' ?></strong>
                <code class="rbs7-cc456095"><?= htmlspecialchars($entry['title'] ?? '') ?></code>
                <span id="tmplDiffCoreStatus" class="badge text-[0.6rem]"></span>
            </div>
            <div class="tmpl-diff-legend rbs7-2a9780cb">
                <span><i class="fas fa-arrow-left rbs7-d2abea56"></i> <?= $p('admin.tmpl_side_core') ?? 'Core (read-only)' ?></span>
                <span><?= $p('admin.tmpl_side_override') ?? 'Override' ?> <i class="fas fa-arrow-right rbs7-d2abea56"></i></span>
                <button type="button" id="tmplDiffClose" class="btn btn-sm btn-ghost">
                    <i class="fas fa-xmark"></i>
                </button>
            </div>
        </div>
        <div class="tmpl-diff-body" id="tmplDiffBody"></div>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/diff_match_patch/20121119/diff_match_patch.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.65.18/addon/merge/merge.min.js"></script>
<script>
(function () {
    var btn = document.getElementById('tmplSideBySideBtn');
    var modal = document.getElementById('tmplDiffModal');
    var body = document.getElementById('tmplDiffBody');
    var closeBtn = document.getElementById('tmplDiffClose');
    var coreStatus = document.getElementById('tmplDiffCoreStatus');
    if (!btn || !modal) return;
    var tid = btn.dataset.templateId;
    var mergeView = null;

    function open() {
        modal.classList.add('open');
        body.innerHTML = '<div class="rbs7-b220f4a0"><i class="fas fa-spinner fa-spin"></i> Loading...</div>';
        fetch('/admin/styles/templates/' + tid + '/diff-data', { credentials: 'same-origin' })
            .then(function (r) { return r.json(); })
            .then(function (data) {
                if (!data.ok) throw new Error('load failed');
                body.innerHTML = '';
                if (data.coreFound) {
                    coreStatus.textContent = 'core found';
                    coreStatus.style.cssText = 'background:rgba(34,197,94,0.15);color:#22c55e;';
                } else {
                    coreStatus.textContent = 'no core file';
                    coreStatus.style.cssText = 'background:rgba(251,191,36,0.15);color:#fbbf24;';
                }
                // Sync override into the form textarea on changes so user can save from modal state
                mergeView = CodeMirror.MergeView(body, {
                    value: data.override || '',
                    origLeft: null,
                    orig: data.core || '',
                    lineNumbers: true,
                    mode: (isLess ? 'text/css' : 'application/x-httpd-php'),
                    theme: 'raxboard',
                    highlightDifferences: true,
                    connect: 'align',
                    collapseIdentical: false,
                    revertButtons: true
                });
                // Reflect editor changes back to main CodeMirror on close
                mergeView.edit.on('change', function () {
                    if (cmEditor) cmEditor.setValue(mergeView.edit.getValue());
                });
            })
            .catch(function () {
                body.innerHTML = '<div class="rbs7-c467bb4e"><i class="fas fa-triangle-exclamation"></i> Failed to load diff data.</div>';
            });
    }

    function close() {
        modal.classList.remove('open');
        body.innerHTML = '';
        mergeView = null;
    }

    btn.addEventListener('click', open);
    closeBtn.addEventListener('click', close);
    modal.addEventListener('click', function (e) { if (e.target === modal) close(); });
    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape' && modal.classList.contains('open')) close();
    });
})();
</script>
</rax:if>