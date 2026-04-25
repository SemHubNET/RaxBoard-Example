<?php
/**
 * Live Theme Customizer — Full-page editor with sidebar + iframe preview.
 * No admin layout wrapper — standalone full-screen UI.
 */
$csrfToken = $csrf_token ?? '';
$styleId = $styleId ?? 1;
$styleTitle = $style['title'] ?? 'Default';
$mappingJson = json_encode($mapping ?? [], JSON_UNESCAPED_SLASHES);
?>
<!DOCTYPE html>
<html lang="en" data-theme="light">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Theme Customizer —
        <?= htmlspecialchars($styleTitle) ?>
    </title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        :root {
            --cz-bg: #0f0f11;
            --cz-surface: #18181b;
            --cz-elevated: #1e1e22;
            --cz-border: #2a2a2e;
            --cz-text: #f0f0f3;
            --cz-text-dim: #8b8b94;
            --cz-primary: #3b82f6;
            --cz-primary-hover: #2563eb;
            --cz-success: #22c55e;
            --cz-danger: #ef4444;
            --cz-radius: 8px;
            --cz-sidebar-width: 380px;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, sans-serif;
            background: var(--cz-bg);
            color: var(--cz-text);
            overflow: hidden;
            height: 100vh;
        }

        /* ── Layout ── */
        .cz-layout {
            display: flex;
            height: 100vh;
        }

        .cz-sidebar {
            width: var(--cz-sidebar-width);
            flex-shrink: 0;
            display: flex;
            flex-direction: column;
            background: var(--cz-surface);
            border-right: 1px solid var(--cz-border);
        }

        .cz-preview {
            flex: 1;
            display: flex;
            flex-direction: column;
            background: #1a1a1d;
        }

        /* ── Sidebar Header ── */
        .cz-header {
            padding: 16px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 1px solid var(--cz-border);
            background: var(--cz-bg);
        }

        .cz-header h1 {
            font-size: 15px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .cz-header h1 i {
            color: var(--cz-primary);
        }

        .cz-back {
            color: var(--cz-text-dim);
            text-decoration: none;
            font-size: 13px;
            display: flex;
            align-items: center;
            gap: 4px;
            transition: color 0.15s;
        }

        .cz-back:hover {
            color: var(--cz-text);
        }

        /* ── Sidebar Content ── */
        .cz-panels {
            flex: 1;
            overflow-y: auto;
            padding: 12px 0;
        }

        .cz-panels::-webkit-scrollbar {
            width: 6px;
        }

        .cz-panels::-webkit-scrollbar-track {
            background: transparent;
        }

        .cz-panels::-webkit-scrollbar-thumb {
            background: #333;
            border-radius: 3px;
        }

        /* ── Accordion Groups ── */
        .cz-group {
            border-bottom: 1px solid var(--cz-border);
        }

        .cz-group-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 12px 20px;
            cursor: pointer;
            transition: background 0.15s;
            user-select: none;
        }

        .cz-group-header:hover {
            background: var(--cz-elevated);
        }

        .cz-group-header .cz-gh-left {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .cz-group-header .cz-gh-left i {
            width: 18px;
            text-align: center;
            font-size: 13px;
            color: var(--cz-primary);
        }

        .cz-group-header .cz-gh-left span {
            font-size: 13px;
            font-weight: 600;
        }

        .cz-group-header .cz-chevron {
            font-size: 10px;
            color: var(--cz-text-dim);
            transition: transform 0.2s;
        }

        .cz-group.open .cz-chevron {
            transform: rotate(180deg);
        }

        .cz-group-body {
            display: none;
            padding: 8px 20px 16px;
        }

        .cz-group.open .cz-group-body {
            display: block;
        }

        /* ── Property Controls ── */
        .cz-prop {
            margin-bottom: 14px;
        }

        .cz-prop:last-child {
            margin-bottom: 0;
        }

        .cz-prop-label {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 6px;
        }

        .cz-prop-label span {
            font-size: 12px;
            font-weight: 500;
            color: var(--cz-text-dim);
        }

        .cz-prop-label .cz-prop-value {
            font-size: 11px;
            color: #666;
            font-family: monospace;
        }

        /* Color picker */
        .cz-color-row {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .cz-color-swatch {
            width: 32px;
            height: 32px;
            border-radius: 6px;
            border: 2px solid var(--cz-border);
            cursor: pointer;
            position: relative;
            overflow: hidden;
            flex-shrink: 0;
        }

        .cz-color-swatch input[type="color"] {
            position: absolute;
            inset: -4px;
            width: calc(100% + 8px);
            height: calc(100% + 8px);
            border: none;
            cursor: pointer;
            background: none;
        }

        .cz-color-hex {
            flex: 1;
            height: 32px;
            background: var(--cz-bg);
            border: 1px solid var(--cz-border);
            border-radius: 6px;
            padding: 0 10px;
            font-size: 12px;
            font-family: 'JetBrains Mono', monospace;
            color: var(--cz-text);
            outline: none;
            transition: border-color 0.15s;
        }

        .cz-color-hex:focus {
            border-color: var(--cz-primary);
        }

        /* Text / number / unit input */
        .cz-input {
            width: 100%;
            height: 32px;
            background: var(--cz-bg);
            border: 1px solid var(--cz-border);
            border-radius: 6px;
            padding: 0 10px;
            font-size: 12px;
            color: var(--cz-text);
            outline: none;
            transition: border-color 0.15s;
            font-family: inherit;
        }

        .cz-input:focus {
            border-color: var(--cz-primary);
        }

        /* Select */
        .cz-select {
            width: 100%;
            height: 32px;
            background: var(--cz-bg);
            border: 1px solid var(--cz-border);
            border-radius: 6px;
            padding: 0 10px;
            font-size: 12px;
            color: var(--cz-text);
            outline: none;
            appearance: none;
            cursor: pointer;
        }

        /* Toggle switch */
        .cz-toggle {
            display: flex;
            align-items: center;
            gap: 10px;
            cursor: pointer;
        }

        .cz-toggle-track {
            width: 36px;
            height: 20px;
            border-radius: 10px;
            background: #333;
            position: relative;
            transition: background 0.2s;
            flex-shrink: 0;
        }

        .cz-toggle-track.active {
            background: var(--cz-primary);
        }

        .cz-toggle-knob {
            width: 16px;
            height: 16px;
            border-radius: 50%;
            background: #fff;
            position: absolute;
            top: 2px;
            left: 2px;
            transition: left 0.2s;
        }

        .cz-toggle-track.active .cz-toggle-knob {
            left: 18px;
        }

        .cz-toggle span {
            font-size: 12px;
            color: var(--cz-text-dim);
        }

        /* Textarea (Custom CSS) */
        .cz-textarea {
            width: 100%;
            min-height: 200px;
            background: var(--cz-bg);
            border: 1px solid var(--cz-border);
            border-radius: 6px;
            padding: 10px;
            font-size: 12px;
            color: var(--cz-text);
            outline: none;
            font-family: 'JetBrains Mono', monospace;
            resize: vertical;
            line-height: 1.5;
            tab-size: 2;
        }

        .cz-textarea:focus {
            border-color: var(--cz-primary);
        }

        /* ── Sidebar Footer ── */
        .cz-footer {
            padding: 16px 20px;
            border-top: 1px solid var(--cz-border);
            display: flex;
            gap: 8px;
            background: var(--cz-bg);
        }

        .cz-btn {
            flex: 1;
            height: 38px;
            border-radius: var(--cz-radius);
            font-size: 13px;
            font-weight: 600;
            border: none;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            transition: all 0.15s;
            font-family: inherit;
        }

        .cz-btn-primary {
            background: var(--cz-primary);
            color: #fff;
        }

        .cz-btn-primary:hover {
            background: var(--cz-primary-hover);
        }

        .cz-btn-primary:disabled {
            background: #333;
            color: #666;
            cursor: not-allowed;
        }

        .cz-btn-ghost {
            background: transparent;
            color: var(--cz-text-dim);
            border: 1px solid var(--cz-border);
        }

        .cz-btn-ghost:hover {
            background: var(--cz-elevated);
            color: var(--cz-text);
        }

        /* ── Preview Toolbar ── */
        .cz-preview-toolbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 8px 16px;
            background: var(--cz-bg);
            border-bottom: 1px solid var(--cz-border);
        }

        .cz-device-btns {
            display: flex;
            gap: 4px;
        }

        .cz-device-btn {
            width: 34px;
            height: 30px;
            border-radius: 6px;
            border: 1px solid var(--cz-border);
            background: transparent;
            color: var(--cz-text-dim);
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            transition: all 0.15s;
        }

        .cz-device-btn.active {
            background: var(--cz-primary);
            color: #fff;
            border-color: var(--cz-primary);
        }

        .cz-device-btn:hover:not(.active) {
            background: var(--cz-elevated);
            color: var(--cz-text);
        }

        .cz-theme-btns {
            display: flex;
            gap: 4px;
        }

        .cz-theme-btn {
            height: 30px;
            border-radius: 6px;
            border: 1px solid var(--cz-border);
            background: transparent;
            color: var(--cz-text-dim);
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            font-size: 12px;
            padding: 0 12px;
            font-family: inherit;
            font-weight: 500;
            transition: all 0.15s;
        }

        .cz-theme-btn.active {
            background: var(--cz-primary);
            color: #fff;
            border-color: var(--cz-primary);
        }

        .cz-theme-btn:hover:not(.active) {
            background: var(--cz-elevated);
            color: var(--cz-text);
        }

        .cz-preview-info {
            font-size: 12px;
            color: var(--cz-text-dim);
        }

        /* ── iframe ── */
        .cz-iframe-wrap {
            flex: 1;
            display: flex;
            align-items: flex-start;
            justify-content: center;
            padding: 16px;
            overflow: auto;
            transition: padding 0.3s;
        }

        .cz-iframe-container {
            width: 100%;
            height: 100%;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 0 60px rgba(0, 0, 0, 0.4);
            transition: width 0.3s ease, height 0.3s;
            position: relative;
            background: #fff;
        }

        .cz-iframe-container iframe {
            width: 100%;
            height: 100%;
            border: none;
        }

        /* ── Toast ── */
        .cz-toast {
            position: fixed;
            bottom: 24px;
            right: 24px;
            padding: 12px 20px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 500;
            color: #fff;
            transform: translateY(80px);
            opacity: 0;
            transition: all 0.3s ease;
            z-index: 10000;
        }

        .cz-toast.show {
            transform: translateY(0);
            opacity: 1;
        }

        .cz-toast.success {
            background: linear-gradient(135deg, #16a34a, #15803d);
        }

        .cz-toast.error {
            background: linear-gradient(135deg, #dc2626, #b91c1c);
        }

        /* ── Unsaved indicator ── */
        .cz-unsaved {
            display: none;
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: var(--cz-danger);
            animation: pulse 1.5s infinite;
        }

        .cz-unsaved.show {
            display: inline-block;
        }

        @keyframes pulse {

            0%,
            100% {
                opacity: 1;
            }

            50% {
                opacity: 0.4;
            }
        }

        /* ── Dark value toggle ── */
        .cz-dark-label {
            font-size: 10px;
            color: var(--cz-primary);
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 4px;
        }

        /* ── Search bar ── */
        .cz-search-wrap {
            padding: 8px 16px;
            border-bottom: 1px solid var(--cz-border);
        }

        .cz-search {
            width: 100%;
            height: 32px;
            background: var(--cz-bg);
            border: 1px solid var(--cz-border);
            border-radius: 6px;
            padding: 0 10px 0 32px;
            font-size: 12px;
            color: var(--cz-text);
            outline: none;
            font-family: inherit;
        }

        .cz-search:focus {
            border-color: var(--cz-primary);
        }

        .cz-search-wrap {
            position: relative;
        }

        .cz-search-icon {
            position: absolute;
            left: 26px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--cz-text-dim);
            font-size: 11px;
            pointer-events: none;
        }

        .cz-prop.cz-hidden {
            display: none !important;
        }

        .cz-group.cz-group-hidden {
            display: none !important;
        }

        /* ── Presets panel ── */
        .cz-presets {
            padding: 8px 16px 4px;
            border-bottom: 1px solid var(--cz-border);
        }

        .cz-presets-label {
            font-size: 11px;
            font-weight: 600;
            color: var(--cz-text-dim);
            margin-bottom: 6px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .cz-preset-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
            margin-bottom: 8px;
        }

        .cz-preset-chip {
            height: 28px;
            padding: 0 10px;
            border-radius: 14px;
            border: 1px solid var(--cz-border);
            background: var(--cz-bg);
            color: var(--cz-text-dim);
            font-size: 11px;
            font-weight: 500;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 5px;
            transition: all 0.15s;
            font-family: inherit;
        }

        .cz-preset-chip:hover {
            border-color: var(--cz-primary);
            color: var(--cz-text);
            background: var(--cz-elevated);
        }

        .cz-preset-dot {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            flex-shrink: 0;
        }

        /* ── Palette generate btn ── */
        .cz-gen-btn {
            height: 24px;
            padding: 0 8px;
            border-radius: 4px;
            border: 1px solid var(--cz-border);
            background: var(--cz-bg);
            color: var(--cz-primary);
            font-size: 10px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 4px;
            font-family: inherit;
            transition: all 0.15s;
        }

        .cz-gen-btn:hover {
            background: var(--cz-primary);
            color: #fff;
            border-color: var(--cz-primary);
        }

        /* ── Undo counter ── */
        .cz-undo-count {
            font-size: 10px;
            color: var(--cz-text-dim);
            margin-left: 4px;
        }
    </style>
</head>

<body>
    <div class="cz-layout">
        <!-- ═══ SIDEBAR ═══ -->
        <div class="cz-sidebar">
            <div class="cz-header">
                <h1><i class="fas fa-palette"></i> Theme Customizer</h1>
                <a href="/admin/styles" class="cz-back"><i class="fas fa-arrow-left"></i> Back</a>
            </div>

            <!-- Search -->
            <div class="cz-search-wrap">
                <i class="fas fa-search cz-search-icon"></i>
                <input type="text" class="cz-search" id="czSearch" placeholder="<?= $p('admin_cz_search') ?>"
                    oninput="czFilterProps(this.value)">
            </div>

            <!-- Presets -->
            <div class="cz-presets">
                <div class="cz-presets-label"><i class="fas fa-swatchbook rbs7-831b94f4"></i> Quick Presets
                </div>
                <div class="cz-preset-grid" id="czPresetGrid"></div>
            </div>

            <div class="cz-panels" id="czPanels">
                <?php
                // Group icon mapping
                $groupIcons = [
                    'basic' => 'fa-sliders',
                    'logo' => 'fa-image',
                    'palette' => 'fa-palette',
                    'color' => 'fa-circle-half-stroke',
                    'typography' => 'fa-font',
                    'spacing' => 'fa-ruler-combined',
                    'surface' => 'fa-layer-group',
                    'text' => 'fa-align-left',
                    'header' => 'fa-window-maximize',
                    'footer' => 'fa-window-minimize',
                    'button' => 'fa-hand-pointer',
                    'form' => 'fa-keyboard',
                    'card' => 'fa-square',
                    'badge' => 'fa-tags',
                    'message' => 'fa-comment',
                    'animation' => 'fa-wand-magic-sparkles',
                    'widget' => 'fa-puzzle-piece',
                ];

                foreach ($groups as $groupName => $data):
                    $group = $data['group'] ?? [];
                    $props = $data['properties'] ?? [];
                    $icon = $groupIcons[$groupName] ?? 'fa-cog';
                    $title = $group['title'] ?? ucfirst($groupName);
                    ?>
                    <div class="cz-group" data-group="<?= htmlspecialchars($groupName) ?>">
                        <div class="cz-group-header" onclick="this.parentElement.classList.toggle('open')">
                            <div class="cz-gh-left">
                                <i class="fas <?= $icon ?>"></i>
                                <span>
                                    <?= htmlspecialchars($title) ?>
                                </span>
                            </div>
                            <i class="fas fa-chevron-down cz-chevron"></i>
                        </div>
                        <div class="cz-group-body">
                            <?php foreach ($props as $prop):
                                $propName = $prop['property_name'];
                                $raw = $prop['property_value'];
                                $decoded = is_string($raw) ? json_decode($raw, true) : null;
                                $value = '';
                                $darkValue = '';
                                $propTitle = $propName;
                                $description = '';
                                $inputType = 'text';
                                $options = null;

                                if (is_array($decoded)) {
                                    $value = $decoded['value'] ?? '';
                                    $darkValue = $decoded['dark_value'] ?? '';
                                    $propTitle = $decoded['title'] ?? $propName;
                                    $description = $decoded['description'] ?? '';
                                    $inputType = $decoded['type'] ?? $prop['value_type'] ?? 'text';
                                    $options = $decoded['options'] ?? null;
                                } else {
                                    $value = is_string($raw) ? trim($raw, '"') : (string) $raw;
                                }

                                $vtype = $prop['value_type'] ?? 'string';
                                ?>
                                <div class="cz-prop" data-prop="<?= htmlspecialchars($propName) ?>"
                                    data-dark="<?= htmlspecialchars($darkValue) ?>">
                                    <div class="cz-prop-label">
                                        <span>
                                            <?= htmlspecialchars($propTitle) ?>
                                        </span>
                                        <span class="cz-prop-value">
                                            <?= htmlspecialchars($propName) ?>
                                        </span>
                                    </div>

                                    <?php if ($vtype === 'color' || $inputType === 'color'): ?>
                                        <!-- Color picker -->
                                        <div class="cz-color-row">
                                            <div class="cz-color-swatch"
                                                style="background: <?= htmlspecialchars($value ?: '#000000') ?>">
                                                <input type="color" value="<?= htmlspecialchars($value ?: '#000000') ?>"
                                                    onchange="czUpdateColor(this, '<?= htmlspecialchars($propName) ?>')">
                                            </div>
                                            <input type="text" class="cz-color-hex" value="<?= htmlspecialchars($value) ?>"
                                                data-prop="<?= htmlspecialchars($propName) ?>"
                                                onchange="czUpdateHex(this, '<?= htmlspecialchars($propName) ?>')"
                                                placeholder="#000000">
                                        </div>
                                        <?php if ($darkValue): ?>
                                            <div class="cz-dark-label rbs7-d4316970">Dark Mode</div>
                                            <div class="cz-color-row">
                                                <div class="cz-color-swatch" style="background: <?= htmlspecialchars($darkValue) ?>">
                                                    <input type="color" value="<?= htmlspecialchars($darkValue) ?>"
                                                        onchange="czUpdateDarkColor(this, '<?= htmlspecialchars($propName) ?>')">
                                                </div>
                                                <input type="text" class="cz-color-hex" value="<?= htmlspecialchars($darkValue) ?>"
                                                    data-dark-prop="<?= htmlspecialchars($propName) ?>"
                                                    onchange="czUpdateDarkHex(this, '<?= htmlspecialchars($propName) ?>')"
                                                    placeholder="#000000">
                                            </div>
                                        <?php endif; ?>

                                    <?php elseif (is_array($options)): ?>
                                        <!-- Select -->
                                        <select class="cz-select"
                                            onchange="czUpdateProp('<?= htmlspecialchars($propName) ?>', this.value)">
                                            <?php foreach ($options as $optVal => $optLabel): ?>
                                                <option value="<?= htmlspecialchars($optVal) ?>" <?= $value === (string) $optVal ? 'selected' : '' ?>>
                                                    <?= htmlspecialchars($optLabel) ?>
                                                </option>
                                            <?php endforeach; ?>
                                        </select>

                                    <?php elseif ($vtype === 'boolean' || $inputType === 'toggle'): ?>
                                        <!-- Toggle -->
                                        <div class="cz-toggle" onclick="czToggle(this, '<?= htmlspecialchars($propName) ?>')">
                                            <div
                                                class="cz-toggle-track <?= ($value === '1' || $value === 'true') ? 'active' : '' ?>">
                                                <div class="cz-toggle-knob"></div>
                                            </div>
                                            <span>
                                                <?= ($value === '1' || $value === 'true') ? 'Enabled' : 'Disabled' ?>
                                            </span>
                                        </div>

                                    <?php elseif ($propName === 'customCss'): ?>
                                        <!-- CSS Editor -->
                                        <textarea class="cz-textarea" data-prop="<?= htmlspecialchars($propName) ?>"
                                            oninput="czUpdateProp('<?= htmlspecialchars($propName) ?>', this.value)"
                                            placeholder="/* Custom CSS */"><?= htmlspecialchars($value) ?></textarea>

                                    <?php else: ?>
                                        <!-- Text/Unit/Number input -->
                                        <input type="text" class="cz-input" value="<?= htmlspecialchars($value) ?>"
                                            data-prop="<?= htmlspecialchars($propName) ?>"
                                            oninput="czUpdateProp('<?= htmlspecialchars($propName) ?>', this.value)"
                                            placeholder="<?= htmlspecialchars($description ?: $propName) ?>">
                                    <?php endif; ?>
                                </div>
                            <?php endforeach; ?>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>

            <div class="cz-footer">
                <button class="cz-btn cz-btn-ghost rbs7-6409b7bb" onclick="czUndo()" id="czUndoBtn" title="<?= $p('admin_cz_undo') ?>"
                   >
                    <i class="fas fa-rotate-left"></i>
                </button>
                <button class="cz-btn cz-btn-ghost rbs7-6409b7bb" onclick="czRedo()" id="czRedoBtn" title="<?= $p('admin_cz_redo') ?>"
                   >
                    <i class="fas fa-rotate-right"></i>
                </button>
                <button class="cz-btn cz-btn-ghost rbs7-e2eb09f4" onclick="czReset()">
                    <i class="fas fa-xmark"></i>
                </button>
                <button class="cz-btn cz-btn-primary" id="czPublish" onclick="czPublish()" disabled>
                    <i class="fas fa-cloud-arrow-up"></i> Publish
                    <span class="cz-unsaved" id="czUnsaved"></span>
                </button>
            </div>
        </div>

        <!-- ═══ PREVIEW ═══ -->
        <div class="cz-preview">
            <div class="cz-preview-toolbar">
                <div class="cz-device-btns">
                    <button class="cz-device-btn active" data-device="desktop" onclick="czDevice('desktop', this)"
                        title="<?= $p('admin_cz_desktop') ?>">
                        <i class="fas fa-desktop"></i>
                    </button>
                    <button class="cz-device-btn" data-device="tablet" onclick="czDevice('tablet', this)"
                        title="<?= $p('admin_cz_tablet') ?>">
                        <i class="fas fa-tablet-screen-button"></i>
                    </button>
                    <button class="cz-device-btn" data-device="mobile" onclick="czDevice('mobile', this)"
                        title="<?= $p('admin_cz_mobile') ?>">
                        <i class="fas fa-mobile-screen-button"></i>
                    </button>
                </div>
                <div class="cz-theme-btns">
                    <button class="cz-theme-btn active" data-theme="light" onclick="czThemePreview('light', this)">
                        <i class="fas fa-sun"></i> Light
                    </button>
                    <button class="cz-theme-btn" data-theme="dark" onclick="czThemePreview('dark', this)">
                        <i class="fas fa-moon"></i> Dark
                    </button>
                </div>
                <div class="cz-preview-info">
                    <span id="czPreviewSize">100%</span>
                </div>
            </div>
            <div class="cz-iframe-wrap">
                <div class="cz-iframe-container" id="czIframeContainer">
                    <iframe id="czIframe" src="/?_customizer=1" onload="czIframeReady()"></iframe>
                </div>
            </div>
        </div>
    </div>

    <!-- Toast -->
    <div class="cz-toast" id="czToast"></div>

    <script>
        // ═══ STATE ═══
        const CZ_STYLE_ID = <?= (int) $styleId ?>;
        const CZ_CSRF = '<?= htmlspecialchars($csrfToken) ?>';
        const CZ_MAPPING = <?= $mappingJson ?>;

        let czChangedProps = {};
        let czDarkProps = {};
        let czOriginalValues = {};
        let czIframeDoc = null;

        // ═══ UNDO/REDO ═══
        let czUndoStack = [];
        let czRedoStack = [];

        // ═══ PRESETS ═══
        // Only primary/accent/status colors — never override surface/background/text
        const CZ_PRESETS = [
            { name: 'Ocean Blue', primary: '#3b82f6', accent: '#0ea5e9', success: '#22c55e', danger: '#ef4444', warning: '#f59e0b', info: '#06b6d4' },
            { name: 'Forest Green', primary: '#059669', accent: '#10b981', success: '#22c55e', danger: '#ef4444', warning: '#eab308', info: '#06b6d4' },
            { name: 'Sunset Orange', primary: '#ea580c', accent: '#f97316', success: '#16a34a', danger: '#dc2626', warning: '#d97706', info: '#0284c7' },
            { name: 'Midnight Purple', primary: '#7c3aed', accent: '#8b5cf6', success: '#22c55e', danger: '#ef4444', warning: '#f59e0b', info: '#6366f1' },
            { name: 'Rose Pink', primary: '#e11d48', accent: '#f43f5e', success: '#10b981', danger: '#dc2626', warning: '#f59e0b', info: '#06b6d4' },
            { name: 'Coral Reef', primary: '#f43f5e', accent: '#fb7185', success: '#14b8a6', danger: '#e11d48', warning: '#f59e0b', info: '#0ea5e9' },
            { name: 'Slate Pro', primary: '#6366f1', accent: '#818cf8', success: '#22c55e', danger: '#ef4444', warning: '#f59e0b', info: '#38bdf8' },
            { name: 'Emerald Dark', primary: '#10b981', accent: '#34d399', success: '#22c55e', danger: '#f43f5e', warning: '#fbbf24', info: '#22d3ee' },
            { name: 'Arctic Ice', primary: '#0ea5e9', accent: '#38bdf8', success: '#2dd4bf', danger: '#f43f5e', warning: '#fbbf24', info: '#a78bfa' },
            { name: 'Amber Gold', primary: '#d97706', accent: '#f59e0b', success: '#059669', danger: '#dc2626', warning: '#ca8a04', info: '#0284c7' },
        ];

        // ═══ INIT ═══
        document.addEventListener('DOMContentLoaded', function () {
            // Store original values
            document.querySelectorAll('.cz-prop').forEach(el => {
                const prop = el.dataset.prop;
                const input = el.querySelector('.cz-color-hex, .cz-input, .cz-select, .cz-textarea');
                if (input) {
                    czOriginalValues[prop] = input.value;
                }
                const toggle = el.querySelector('.cz-toggle-track');
                if (toggle) {
                    czOriginalValues[prop] = toggle.classList.contains('active') ? '1' : '0';
                }
            });

            // Open first group by default
            const firstGroup = document.querySelector('.cz-group');
            if (firstGroup) firstGroup.classList.add('open');

            // Build preset chips
            const grid = document.getElementById('czPresetGrid');
            CZ_PRESETS.forEach((p, i) => {
                const btn = document.createElement('button');
                btn.className = 'cz-preset-chip';
                btn.innerHTML = '<span class="cz-preset-dot"></span>' + p.name;
                btn.onclick = () => czApplyPreset(i);
                grid.appendChild(btn);
            });

            // Keyboard shortcuts
            document.addEventListener('keydown', function (e) {
                if ((e.ctrlKey || e.metaKey) && e.key === 'z' && !e.shiftKey) { e.preventDefault(); czUndo(); }
                if ((e.ctrlKey || e.metaKey) && (e.key === 'y' || (e.key === 'z' && e.shiftKey))) { e.preventDefault(); czRedo(); }
            });
        });

        // ═══ IFRAME BRIDGE ═══
        function czIframeReady() {
            const iframe = document.getElementById('czIframe');
            try {
                czIframeDoc = iframe.contentDocument || iframe.contentWindow.document;
                // Re-apply any pending changes
                Object.keys(czChangedProps).forEach(prop => {
                    czApplyToIframe(prop, czChangedProps[prop]);
                });
            } catch (e) {
                console.warn('Cannot access iframe:', e);
            }
        }

        function czApplyToIframe(propName, value) {
            const iframe = document.getElementById('czIframe');
            if (!iframe.contentWindow) return;

            const vars = CZ_MAPPING[propName];
            if (!vars || !vars.length) {
                // Fallback: kebab-case --rb- prefix
                const kebab = propName.replace(/([a-z])([A-Z])/g, '$1-$2').toLowerCase();
                iframe.contentWindow.postMessage({
                    type: 'rb-customizer-css',
                    variables: [{ name: '--rb-' + kebab, value: value }]
                }, '*');
                return;
            }

            const updates = vars.map(v => ({ name: v, value: value }));
            // Also add --rb- prefix version
            const kebab = propName.replace(/([a-z])([A-Z])/g, '$1-$2').toLowerCase();
            updates.push({ name: '--rb-' + kebab, value: value });

            iframe.contentWindow.postMessage({
                type: 'rb-customizer-css',
                variables: updates
            }, '*');
        }

        function czApplyCustomCss(css) {
            const iframe = document.getElementById('czIframe');
            if (!iframe.contentWindow) return;
            iframe.contentWindow.postMessage({
                type: 'rb-customizer-custom-css',
                css: css
            }, '*');
        }

        // ═══ UNDO/REDO HELPER ═══
        function czPushUndo(propName, oldValue) {
            czUndoStack.push({ prop: propName, value: oldValue });
            czRedoStack = [];
            if (czUndoStack.length > 100) czUndoStack.shift();
        }

        function czUndo() {
            if (!czUndoStack.length) return;
            const action = czUndoStack.pop();
            czRedoStack.push({ prop: action.prop, value: czChangedProps[action.prop] || czOriginalValues[action.prop] });
            czSetPropUI(action.prop, action.value);
            czChangedProps[action.prop] = action.value;
            czApplyToIframe(action.prop, action.value);
            if (Object.keys(czChangedProps).length) czMarkDirty(); else czClearDirty();
        }

        function czRedo() {
            if (!czRedoStack.length) return;
            const action = czRedoStack.pop();
            czUndoStack.push({ prop: action.prop, value: czChangedProps[action.prop] || czOriginalValues[action.prop] });
            czSetPropUI(action.prop, action.value);
            czChangedProps[action.prop] = action.value;
            czApplyToIframe(action.prop, action.value);
            czMarkDirty();
        }

        function czSetPropUI(propName, value) {
            const el = document.querySelector(`.cz-prop[data-prop="${propName}"]`);
            if (!el) return;
            const hexInput = el.querySelector('.cz-color-hex');
            const input = el.querySelector('.cz-input, .cz-textarea');
            const select = el.querySelector('.cz-select');
            const toggle = el.querySelector('.cz-toggle-track');
            if (hexInput) {
                hexInput.value = value;
                const swatch = el.querySelector('.cz-color-swatch');
                if (swatch) swatch.style.background = value;
                const ci = swatch ? swatch.querySelector('input[type="color"]') : null;
                if (ci && value.match(/^#[0-9a-f]{6}$/i)) ci.value = value;
            } else if (input) { input.value = value; }
            else if (select) { select.value = value; }
            else if (toggle) {
                if (value === '1') toggle.classList.add('active'); else toggle.classList.remove('active');
                const lbl = toggle.parentElement.querySelector('span');
                if (lbl) lbl.textContent = value === '1' ? 'Enabled' : 'Disabled';
            }
        }

        // ═══ UPDATE HANDLERS ═══
        function czUpdateColor(colorInput, propName) {
            const value = colorInput.value;
            const row = colorInput.closest('.cz-color-row');
            const hexInput = row.querySelector('.cz-color-hex');
            const swatch = colorInput.closest('.cz-color-swatch');

            czPushUndo(propName, czChangedProps[propName] || czOriginalValues[propName] || '');
            hexInput.value = value;
            swatch.style.background = value;
            czChangedProps[propName] = value;
            czApplyToIframe(propName, value);
            czMarkDirty();
        }

        function czUpdateHex(hexInput, propName) {
            let value = hexInput.value.trim();
            if (value && !value.startsWith('#') && !value.startsWith('rgb') && !value.startsWith('hsl')) {
                value = '#' + value;
            }
            const row = hexInput.closest('.cz-color-row');
            const swatch = row.querySelector('.cz-color-swatch');
            const colorInput = swatch.querySelector('input[type="color"]');

            czPushUndo(propName, czChangedProps[propName] || czOriginalValues[propName] || '');
            swatch.style.background = value;
            if (value.match(/^#[0-9a-f]{6}$/i)) colorInput.value = value;

            czChangedProps[propName] = value;
            czApplyToIframe(propName, value);
            czMarkDirty();
        }

        function czUpdateDarkColor(colorInput, propName) {
            const value = colorInput.value;
            const row = colorInput.closest('.cz-color-row');
            const hexInput = row.querySelector('[data-dark-prop]');
            const swatch = colorInput.closest('.cz-color-swatch');

            if (hexInput) hexInput.value = value;
            swatch.style.background = value;
            czDarkProps[propName] = value;
            czMarkDirty();
        }

        function czUpdateDarkHex(hexInput, propName) {
            let value = hexInput.value.trim();
            const row = hexInput.closest('.cz-color-row');
            const swatch = row.querySelector('.cz-color-swatch');

            swatch.style.background = value;
            czDarkProps[propName] = value;
            czMarkDirty();
        }

        function czUpdateProp(propName, value) {
            czPushUndo(propName, czChangedProps[propName] || czOriginalValues[propName] || '');
            czChangedProps[propName] = value;

            if (propName === 'customCss') {
                czApplyCustomCss(value);
            } else {
                czApplyToIframe(propName, value);
            }
            czMarkDirty();
        }

        function czToggle(el, propName) {
            const track = el.querySelector('.cz-toggle-track');
            const label = el.querySelector('span');
            czPushUndo(propName, czChangedProps[propName] || czOriginalValues[propName] || '0');
            const isActive = track.classList.toggle('active');
            label.textContent = isActive ? 'Enabled' : 'Disabled';
            czChangedProps[propName] = isActive ? '1' : '0';
            czMarkDirty();
        }

        // ═══ DIRTY STATE ═══
        function czMarkDirty() {
            const btn = document.getElementById('czPublish');
            const dot = document.getElementById('czUnsaved');
            btn.disabled = false;
            dot.classList.add('show');
        }

        function czClearDirty() {
            const btn = document.getElementById('czPublish');
            const dot = document.getElementById('czUnsaved');
            btn.disabled = true;
            dot.classList.remove('show');
        }

        // ═══ PUBLISH ═══
        async function czPublish() {
            const btn = document.getElementById('czPublish');
            btn.disabled = true;
            btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';

            try {
                const res = await fetch('/admin/customizer/save', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json', 'X-CSRF-Token': CZ_CSRF },
                    body: JSON.stringify({
                        _csrf_token: CZ_CSRF,
                        style_id: CZ_STYLE_ID,
                        properties: czChangedProps,
                        dark_properties: czDarkProps,
                    })
                });
                const data = await res.json();

                if (data.success) {
                    czToast('Changes published successfully!', 'success');
                    czClearDirty();
                    czChangedProps = {};
                    czDarkProps = {};
                    // Reload iframe to show cached version
                    document.getElementById('czIframe').contentWindow.location.reload();
                } else {
                    czToast(data.error || 'Save failed', 'error');
                }
            } catch (e) {
                czToast('Network error: ' + e.message, 'error');
            }

            btn.innerHTML = '<i class="fas fa-cloud-arrow-up"></i> Publish <span class="cz-unsaved" id="czUnsaved"></span>';
        }

        // ═══ RESET ═══
        function czReset() {
            if (Object.keys(czChangedProps).length === 0) return;

            // Restore original values
            Object.keys(czOriginalValues).forEach(prop => {
                const el = document.querySelector(`.cz-prop[data-prop="${prop}"]`);
                if (!el) return;

                const value = czOriginalValues[prop];
                const hexInput = el.querySelector('.cz-color-hex');
                const input = el.querySelector('.cz-input, .cz-textarea');
                const select = el.querySelector('.cz-select');
                const toggle = el.querySelector('.cz-toggle-track');

                if (hexInput) {
                    hexInput.value = value;
                    const swatch = el.querySelector('.cz-color-swatch');
                    if (swatch) swatch.style.background = value;
                } else if (input) {
                    input.value = value;
                } else if (select) {
                    select.value = value;
                } else if (toggle) {
                    if (value === '1') toggle.classList.add('active');
                    else toggle.classList.remove('active');
                    const label = toggle.parentElement.querySelector('span');
                    if (label) label.textContent = value === '1' ? 'Enabled' : 'Disabled';
                }

                czApplyToIframe(prop, value);
            });

            czChangedProps = {};
            czDarkProps = {};
            czClearDirty();
            czToast('Changes reset', 'success');
        }

        // ═══ DEVICE PREVIEW ═══
        function czDevice(device, btn) {
            document.querySelectorAll('.cz-device-btn').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');

            const container = document.getElementById('czIframeContainer');
            const info = document.getElementById('czPreviewSize');

            switch (device) {
                case 'desktop':
                    container.style.width = '100%';
                    container.style.maxWidth = 'none';
                    info.textContent = '100%';
                    break;
                case 'tablet':
                    container.style.width = '768px';
                    container.style.maxWidth = '768px';
                    info.textContent = '768px';
                    break;
                case 'mobile':
                    container.style.width = '375px';
                    container.style.maxWidth = '375px';
                    info.textContent = '375px';
                    break;
            }
        }

        // ═══ THEME PREVIEW ═══
        function czThemePreview(theme, btn) {
            document.querySelectorAll('.cz-theme-btn').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');

            const iframe = document.getElementById('czIframe');
            if (iframe.contentWindow) {
                iframe.contentWindow.postMessage({
                    type: 'rb-customizer-theme',
                    theme: theme
                }, '*');
            }
        }

        // ═══ TOAST ═══
        function czToast(msg, type) {
            const el = document.getElementById('czToast');
            el.textContent = msg;
            el.className = 'cz-toast ' + type;
            setTimeout(() => el.classList.add('show'), 10);
            setTimeout(() => { el.classList.remove('show'); }, 3000);
        }

        // ═══ SEARCH / FILTER ═══
        function czFilterProps(query) {
            query = query.toLowerCase().trim();
            document.querySelectorAll('.cz-group').forEach(group => {
                let anyVisible = false;
                group.querySelectorAll('.cz-prop').forEach(prop => {
                    const name = (prop.dataset.prop || '').toLowerCase();
                    const label = (prop.querySelector('.cz-prop-label span')?.textContent || '').toLowerCase();
                    const match = !query || name.includes(query) || label.includes(query);
                    prop.classList.toggle('cz-hidden', !match);
                    if (match) anyVisible = true;
                });
                group.classList.toggle('cz-group-hidden', !anyVisible);
                if (query && anyVisible) group.classList.add('open');
            });
        }

        // ═══ COLOR PALETTE GENERATOR ═══
        function czHexToHsl(hex) {
            let r = parseInt(hex.slice(1, 3), 16) / 255, g = parseInt(hex.slice(3, 5), 16) / 255, b = parseInt(hex.slice(5, 7), 16) / 255;
            const max = Math.max(r, g, b), min = Math.min(r, g, b), d = max - min;
            let h = 0, s = 0, l = (max + min) / 2;
            if (d > 0) {
                s = l > 0.5 ? d / (2 - max - min) : d / (max + min);
                if (max === r) h = ((g - b) / d + (g < b ? 6 : 0)) / 6;
                else if (max === g) h = ((b - r) / d + 2) / 6;
                else h = ((r - g) / d + 4) / 6;
            }
            return [h * 360, s * 100, l * 100];
        }

        function czHslToHex(h, s, l) {
            h /= 360; s /= 100; l /= 100;
            let r, g, b;
            if (s === 0) { r = g = b = l; } else {
                const hue2rgb = (p, q, t) => { if (t < 0) t += 1; if (t > 1) t -= 1; if (t < 1 / 6) return p + (q - p) * 6 * t; if (t < 1 / 2) return q; if (t < 2 / 3) return p + (q - p) * (2 / 3 - t) * 6; return p; };
                const q = l < 0.5 ? l * (1 + s) : l + s - l * s, p = 2 * l - q;
                r = hue2rgb(p, q, h + 1 / 3); g = hue2rgb(p, q, h); b = hue2rgb(p, q, h - 1 / 3);
            }
            const toHex = x => { const hex = Math.round(x * 255).toString(16); return hex.length === 1 ? '0' + hex : hex; };
            return '#' + toHex(r) + toHex(g) + toHex(b);
        }

        function czGeneratePalette(primaryHex) {
            if (!primaryHex || !primaryHex.match(/^#[0-9a-f]{6}$/i)) return;
            const [h, s] = czHexToHsl(primaryHex);
            const shades = {
                'palettePrimary50': czHslToHex(h, Math.min(s, 100), 97),
                'palettePrimary100': czHslToHex(h, Math.min(s, 96), 93),
                'palettePrimary200': czHslToHex(h, Math.min(s, 93), 85),
                'palettePrimary300': czHslToHex(h, Math.min(s, 90), 74),
                'palettePrimary400': czHslToHex(h, Math.min(s, 85), 62),
                'palettePrimary500': primaryHex,
                'palettePrimary600': czHslToHex(h, Math.min(s, 80), 45),
                'palettePrimary700': czHslToHex(h, Math.min(s, 75), 37),
                'palettePrimary800': czHslToHex(h, Math.min(s, 70), 29),
                'palettePrimary900': czHslToHex(h, Math.min(s, 65), 21),
            };
            Object.entries(shades).forEach(([prop, val]) => {
                if (prop === 'palettePrimary500') return; // skip — already set
                czPushUndo(prop, czChangedProps[prop] || czOriginalValues[prop] || '');
                czChangedProps[prop] = val;
                czSetPropUI(prop, val);
                czApplyToIframe(prop, val);
            });
            czMarkDirty();
            czToast('Palette generated from ' + primaryHex, 'success');
        }

        // ═══ PRESETS ═══
        function czApplyPreset(index) {
            const p = CZ_PRESETS[index];
            if (!p) return;
            // Only color properties — never touch surface/bg/text/border
            const map = {
                'palettePrimary500': p.primary,
                'paletteAccent500': p.accent,
                'colorSuccess': p.success,
                'colorDanger': p.danger,
                'colorWarning': p.warning,
                'colorInfo': p.info,
                'headerBg': p.primary,
                'btnPrimaryBg': p.primary,
                'btnPrimaryHover': p.accent,
                'badgePrimaryBg': p.primary,
            };
            Object.entries(map).forEach(([prop, val]) => {
                if (!val) return;
                czPushUndo(prop, czChangedProps[prop] || czOriginalValues[prop] || '');
                czChangedProps[prop] = val;
                czSetPropUI(prop, val);
                czApplyToIframe(prop, val);
            });
            // Generate full 50-900 palette from primary
            czGeneratePalette(p.primary);
            czMarkDirty();
            czToast('Preset "' + p.name + '" applied', 'success');
        }
    </script>
</body>

</html>