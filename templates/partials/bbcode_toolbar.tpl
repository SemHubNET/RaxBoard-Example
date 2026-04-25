<?php
/**
 * BBCode WYSIWYG Editor Toolbar
 *
 * Provides a XenForo-style rich text editor with:
 * - Configurable toolbar buttons (from $toolbarConfig or defaults)
 * - contenteditable WYSIWYG area
 * - Write / BBCode view mode tabs
 * - Dialogs for Link, Image, Code, Color, Size, Media
 * - Smilie picker (from $editorSmilies)
 * - File upload for images
 *
 * Required variables:
 *   $bbcodeTextareaId — ID of the hidden textarea (set before include)
 *
 * Globals used:
 *   $toolbarConfig   — ordered button layout from admin config (array|null)
 *   $toolbarButtons  — button definitions from EditorButtonData (array|null)
 *   $editorSmilies   — smilie list for picker (array)
 *   $p               — phrase helper
 *   $e               — escape helper
 */

// Determine which buttons to show — provide defaults when admin config is not set
$__tbButtons = !empty($toolbarButtons) ? $toolbarButtons : [
    'bold' => ['fa' => 'fa-bold', 'title' => 'Bold', 'action' => "wrap('b')"],
    'italic' => ['fa' => 'fa-italic', 'title' => 'Italic', 'action' => "wrap('i')"],
    'underline' => ['fa' => 'fa-underline', 'title' => 'Underline', 'action' => "wrap('u')"],
    'strikethrough' => ['fa' => 'fa-strikethrough', 'title' => 'Strikethrough', 'action' => "wrap('s')"],
    'color' => ['fa' => 'fa-palette', 'title' => 'Text Color', 'action' => 'insertColor()'],
    'fontSize' => ['fa' => 'fa-text-height', 'title' => 'Font Size', 'action' => 'insertSize()'],
    'link' => ['fa' => 'fa-link', 'title' => 'Insert Link', 'action' => 'insertLink()'],
    'image' => ['fa' => 'fa-image', 'title' => 'Insert Image', 'action' => 'insertImage()'],
    'media' => ['fa' => 'fa-film', 'title' => 'Insert Media', 'action' => 'insertMedia()'],
    'list' => ['fa' => 'fa-list-ul', 'title' => 'List', 'action' => 'insertList()', 'type' => 'dropdown'],
    'code' => ['fa' => 'fa-code', 'title' => 'Code Block', 'action' => "openDialog('code')"],
    'quote' => ['fa' => 'fa-quote-right', 'title' => 'Quote', 'action' => "wrap('quote')"],
    'spoiler' => ['fa' => 'fa-eye-slash', 'title' => 'Spoiler', 'action' => "wrap('spoiler')"],
    'table' => ['fa' => 'fa-table', 'title' => 'Table', 'action' => 'insertTable()'],
    'hr' => ['fa' => 'fa-minus', 'title' => 'Horizontal Line', 'action' => 'insertHR()'],
    'alignLeft' => ['fa' => 'fa-align-left', 'title' => 'Align Left', 'action' => "wrap('left')"],
    'alignCenter' => ['fa' => 'fa-align-center', 'title' => 'Align Center', 'action' => "wrap('center')"],
    'alignRight' => ['fa' => 'fa-align-right', 'title' => 'Align Right', 'action' => "wrap('right')"],
    'smilies' => ['fa' => 'fa-face-smile', 'title' => 'Smilies', 'type' => 'smilie_picker'],
];
$__tbConfig = $toolbarConfig ?? null;

// Default button order if no config
$__defaultOrder = ['bold', 'italic', 'underline', 'strikethrough', 'separator', 'color', 'fontSize', 'separator', 'link', 'image', 'media', 'separator', 'list', 'code', 'quote', 'spoiler', 'table', 'hr', 'separator', 'alignLeft', 'alignCenter', 'alignRight', 'separator', 'smilies'];

// Resolve button order — DB stores as nested array [["bold","italic",...]], flatten it
if (is_array($__tbConfig) && !empty($__tbConfig)) {
    // Flatten nested arrays: [["bold","italic",...]] → ["bold","italic",...]
    $__buttonOrder = [];
    foreach ($__tbConfig as $__row) {
        if (is_array($__row)) {
            foreach ($__row as $__item) {
                if (is_string($__item))
                    $__buttonOrder[] = $__item;
            }
            // Add separator between rows
            $__buttonOrder[] = 'separator';
        } elseif (is_string($__row)) {
            $__buttonOrder[] = $__row;
        }
    }
    // Remove trailing separator
    while (!empty($__buttonOrder) && end($__buttonOrder) === 'separator') {
        array_pop($__buttonOrder);
    }
} else {
    $__buttonOrder = $__defaultOrder;
}
?>

<div class="bbcode-editor-wrapper" x-data="bbcodeEditor('<?= htmlspecialchars($bbcodeTextareaId ?? 'message') ?>')">
    <!-- Toolbar -->
    <div class="bbcode-toolbar rbs7-b8754f21"
       >
        <rax:hook name="editor_toolbar_start" />
        <?php foreach ($__buttonOrder as $__btnKey): ?>
            <?php if (!is_string($__btnKey))
                continue; ?>
            <?php if ($__btnKey === 'separator'): ?>
                <div class="rbs7-4bb1a36b"></div>
            <?php elseif (isset($__tbButtons[$__btnKey])): ?>
                <?php $__btn = $__tbButtons[$__btnKey]; ?>
                <?php if (($__btn['type'] ?? '') === 'smilie_picker'): ?>
                    <!-- Smilie Picker -->
                    <div class="relative" x-data="{ smilieOpen: false }">
                        <button type="button" @click="smilieOpen = !smilieOpen" class="bbcode-btn"
                            title="<?= htmlspecialchars($__btn['title'] ?? 'Smilies') ?>">
                            <i class="fas <?= htmlspecialchars($__btn['fa'] ?? 'fa-face-smile') ?>"></i>
                        </button>
                        <div class="rbs7-176e5c56" x-show="smilieOpen" x-cloak @click.outside="smilieOpen = false" x-transition
                           >
                            <?php if (!empty($editorSmilies)): ?>
                                <div class="rbs7-5e254dbb">
                                    <?php foreach ($editorSmilies as $__sm): ?>
                                        <button type="button"
                                            @click="insertSmilie('<?= htmlspecialchars($__sm['text'] ?? '', ENT_QUOTES) ?>', '<?= htmlspecialchars($__sm['image_url'] ?? '', ENT_QUOTES) ?>', '<?= htmlspecialchars($__sm['title'] ?? '', ENT_QUOTES) ?>'); smilieOpen = false"
                                            class="smilie-btn rbs7-98a6bc18" title="<?= htmlspecialchars($__sm['title'] ?? $__sm['text'] ?? '') ?>"
                                           
                                            onmouseover="this.style.background='var(--muted)'" onmouseout="this.style.background='none'">
                                            <?php if (!empty($__sm['image_url'])): ?>
                                                <img class="rbs7-401f0358" src="<?= htmlspecialchars($__sm['image_url']) ?>"
                                                    alt="<?= htmlspecialchars($__sm['text'] ?? '') ?>"
                                                   >
                                            <?php else: ?>
                                                <span class="rbs7-bf83cf1c">
                                                    <?= htmlspecialchars($__sm['text'] ?? '') ?>
                                                </span>
                                            <?php endif; ?>
                                        </button>
                                    <?php endforeach; ?>
                                </div>
                            <?php else: ?>
                                <p class="rbs7-97159382">
                                    <?= $p('editor_no_smilies') ?>
                                </p>
                            <?php endif; ?>
                        </div>
                    </div>
                <?php elseif (($__btn['type'] ?? '') === 'dropdown' && $__btnKey === 'list'): ?>
                    <!-- List Dropdown -->
                    <div class="relative" x-data="{ open: false }">
                        <button type="button" @click="open = !open" class="bbcode-btn"
                            title="<?= htmlspecialchars($__btn['title'] ?? 'List') ?>">
                            <i class="fas <?= htmlspecialchars($__btn['fa']) ?>"></i>
                            <i class="fas fa-caret-down rbs7-1acf8281"></i>
                        </button>
                        <div class="rbs7-8eb61720" x-show="open" x-cloak @click.outside="open = false" x-transition
                           >
                            <button class="rbs7-36ad825e" type="button" @click="insertList(); open = false"
                               
                                onmouseover="this.style.background='var(--muted)'" onmouseout="this.style.background='none'">
                                <i class="fas fa-list-ul rbs7-a041ee25"></i>
                                <?= $p('editor_unordered_list') ?>
                            </button>
                            <button class="rbs7-36ad825e" type="button" @click="insertOrderedList(); open = false"
                               
                                onmouseover="this.style.background='var(--muted)'" onmouseout="this.style.background='none'">
                                <i class="fas fa-list-ol rbs7-a041ee25"></i>
                                <?= $p('editor_ordered_list') ?>
                            </button>
                            <button class="rbs7-dc318068" type="button" @click="removeList(); open = false"
                               
                                onmouseover="this.style.background='var(--muted)'" onmouseout="this.style.background='none'">
                                <i class="fas fa-list-check rbs7-a041ee25"></i>
                                <?= $p('editor_remove_list') ?>
                            </button>
                        </div>
                    </div>
                <?php else: ?>
                    <!-- Standard Button -->
                    <button type="button" @click="<?= htmlspecialchars($__btn['action'] ?? '') ?>" class="bbcode-btn"
                        title="<?= htmlspecialchars($__btn['title'] ?? '') ?>">
                        <i class="fas <?= htmlspecialchars($__btn['fa'] ?? '') ?>"></i>
                    </button>
                <?php endif; ?>
            <?php endif; ?>
        <?php endforeach; ?>
        <rax:hook name="editor_toolbar_end" />

        <!-- View Mode Tabs (right side) -->
        <div class="rbs7-dbb1e2e3">
            <button type="button" @click="setMode('write')" class="bbcode-tab-btn"
                :class="mode === 'write' ? 'active' : ''" title="Write">
                <i class="fas fa-pen rbs7-2115502d"></i>
            </button>
            <button type="button" @click="setMode('bbcode')" class="bbcode-tab-btn"
                :class="mode === 'bbcode' ? 'active' : ''" title="BBCode">
                <i class="fas fa-code rbs7-2115502d"></i>
            </button>
        </div>
    </div>

    <!-- WYSIWYG Editor Area -->
    <div class="rbs7-c451fdb0" x-show="mode === 'write'">
        <div x-ref="wysiwygEditor" contenteditable="true" class="form-control bbcode-wysiwyg rbs7-42bb6189"
           
            data-placeholder="<?= htmlspecialchars($p('editor_placeholder') ?? 'Write your message...') ?>">
        </div>

        <!-- @Mention Autocomplete Dropdown -->
        <div x-show="mentionActive && mentionUsers.length > 0" x-cloak x-transition.opacity
            :style="'position: absolute; left: ' + mentionDropdownX + 'px; top: ' + mentionDropdownY + 'px; z-index: 9999; min-width: 240px; max-width: 320px; background: var(--surface); border: 1px solid var(--border); border-radius: 10px; box-shadow: 0 8px 32px rgba(0,0,0,.25); overflow: hidden;'">
            <template x-for="(user, idx) in mentionUsers" :key="user.id">
                <button type="button" @click="_selectMention(user)" @mouseenter="mentionIndex = idx"
                    :style="'display: flex; align-items: center; gap: 10px; width: 100%; padding: 8px 12px; border: none; cursor: pointer; text-align: left; font-size: 0.85rem; transition: background .1s;' + (idx === mentionIndex ? 'background: color-mix(in srgb, var(--primary) 12%, transparent); color: var(--primary);' : 'background: transparent; color: var(--foreground);')">

                    <!-- Avatar: image or letter-initial fallback -->
                    <template x-if="user.avatar_url && user.avatar_url.trim() !== ''">
                        <img class="rbs7-d5883738" :src="user.avatar_url" :alt="user.username"
                           >
                    </template>
                    <template x-if="!user.avatar_url || user.avatar_url.trim() === ''">
                        <div :style="'width: 28px; height: 28px; border-radius: 50%; flex-shrink: 0; display: flex; align-items: center; justify-content: center; color: #fff; font-weight: 700; font-size: 0.75rem; background: linear-gradient(135deg, ' + (['#ef4444','#f97316','#eab308','#22c55e','#14b8a6','#06b6d4','#3b82f6','#6366f1','#8b5cf6','#a855f7','#ec4899','#f43f5e'][user.id % 12]) + ', ' + (['#dc2626','#ea580c','#ca8a04','#16a34a','#0d9488','#0891b2','#2563eb','#4f46e5','#7c3aed','#9333ea','#db2777','#e11d48'][user.id % 12]) + ');'"
                            x-text="user.username.charAt(0).toUpperCase()"></div>
                    </template>

                    <span class="rbs7-e634e6da" x-text="'@' + user.username"></span>
                </button>
            </template>
        </div>
    </div>

    <!-- BBCode Preview -->
    <div class="rbs7-cd340f23" x-show="mode === 'bbcode'" x-cloak
       
        x-html="previewHtml">
    </div>

    <!-- ═══ Dialogs ═══ -->
    <template x-if="dialog">
        <div class="rbs7-dcc06e11" @click.self="closeDialog()"
            @keydown.escape.window="closeDialog()">
            <div class="rbs7-d5a31cb2">


                <!-- Link Dialog -->
                <template x-if="dialogType === 'link'">
                    <div>
                        <h3 class="rbs7-45a4a194">
                            <i class="fas fa-link mr-2 rbs7-035cc887"></i>
                            <?= $p('editor_insert_link') ?>
                        </h3>
                        <div class="rbs7-d51702bf">
                            <label class="rbs7-19392ce0"
                               >URL</label>
                            <input type="url" x-model="dialogUrl" x-ref="dialogInput" placeholder="https://..."
                                class="form-control rbs7-076e1d4d" @keydown.enter="confirmDialog()">
                        </div>
                        <div class="rbs7-fa3e1c7d">
                            <label class="rbs7-19392ce0"
                               >
                                <?= $p('editor_link_text') ?>
                            </label>
                            <input type="text" x-model="dialogText"
                                placeholder="<?= $p('editor_link_text_placeholder') ?>" class="form-control rbs7-076e1d4d"
                                @keydown.enter="confirmDialog()">
                        </div>
                        <div class="rbs7-143882ac">
                            <button type="button" @click="closeDialog()" class="btn btn-sm btn-ghost">
                                <?= $p('system_cancel') ?>
                            </button>
                            <button type="button" @click="confirmDialog()" class="btn btn-sm btn-primary">
                                <?= $p('system_insert') ?>
                            </button>
                        </div>
                    </div>
                </template>

                <!-- Image Dialog — Modern Drag & Drop -->
                <template x-if="dialogType === 'image'">
                    <div @paste="handlePasteImage($event)">
                        <h3 class="rbs7-ad15ede3">
                            <i class="fas fa-image mr-2 rbs7-035cc887"></i>
                            <?= $p('editor_insert_image') ?>
                        </h3>

                        <!-- Drag & Drop Zone -->
                        <div @drop="handleDrop($event)" @dragover="handleDragOver($event)"
                            @dragleave="handleDragLeave()"
                            :style="'border: 2px dashed ' + (dragActive ? 'var(--primary)' : 'var(--border)') + '; border-radius: 10px; padding: 24px 16px; text-align: center; transition: all .2s; cursor: pointer; margin-bottom: 12px; background: ' + (dragActive ? 'color-mix(in srgb, var(--primary) 8%, transparent)' : 'var(--muted)')"
                            @click="$refs.imageFileInput?.click()">

                            <!-- Preview Thumbnail -->
                            <template x-if="imagePreviewUrl">
                                <div class="rbs7-a7409f75">
                                    <img class="rbs7-69f9f098" :src="imagePreviewUrl"
                                       >
                                </div>
                            </template>

                            <!-- Upload Icon + Text (no preview yet) -->
                            <template x-if="!imagePreviewUrl && !uploading">
                                <div>
                                    <i class="fas fa-cloud-arrow-up rbs7-9c1d7e68"
                                       ></i>
                                    <p class="rbs7-2ca2d08d"
                                       >
                                        <?= $p('editor_drag_drop_image') ?>
                                    </p>
                                    <p class="rbs7-5e58cd0d">
                                        JPG, PNG, GIF, WebP, SVG — Max 10MB
                                    </p>
                                </div>
                            </template>

                            <!-- Progress Bar -->
                            <template x-if="uploading">
                                <div class="rbs7-6d567387">
                                    <div class="rbs7-07d87153"
                                       >
                                        <i class="fas fa-spinner fa-spin rbs7-035cc887"></i>
                                        <span class="rbs7-215e5224"
                                            x-text="uploadProgress + '%'"></span>
                                    </div>
                                    <div class="rbs7-661245a4"
                                       >
                                        <div
                                            :style="'width:' + uploadProgress + '%; height: 100%; background: var(--primary); border-radius: 3px; transition: width .2s ease;'">
                                        </div>
                                    </div>
                                </div>
                            </template>

                            <input class="rbs7-cb458930" type="file" accept="image/*" @change="uploadFile($event)" x-ref="imageFileInput"
                               >
                        </div>

                        <!-- OR divider -->
                        <div class="rbs7-9cd32e38">
                            <div class="rbs7-49d65668"></div>
                            <span class="rbs7-4c6534bf"
                               ><?= $p('editor_or') ?></span>
                            <div class="rbs7-49d65668"></div>
                        </div>

                        <!-- URL Input -->
                        <div class="rbs7-fa3e1c7d">
                            <label class="rbs7-19392ce0"
                               >
                                <?= $p('editor_image_url') ?>
                            </label>
                            <input type="url" x-model="dialogUrl" x-ref="dialogInput" placeholder="https://..."
                                class="form-control rbs7-076e1d4d" @keydown.enter="confirmDialog()">
                        </div>

                        <!-- Error -->
                        <template x-if="uploadError">
                            <div class="rbs7-ef98dad2"
                               >
                                <span class="rbs7-7c1b52fa">
                                    <i class="fas fa-exclamation-circle mr-1"></i>
                                    <span x-text="uploadError"></span>
                                </span>
                            </div>
                        </template>

                        <div class="rbs7-143882ac">
                            <button type="button" @click="closeDialog()" class="btn btn-sm btn-ghost">
                                <?= $p('system_cancel') ?>
                            </button>
                            <button type="button" @click="confirmDialog()" class="btn btn-sm btn-primary"
                                :disabled="!dialogUrl">
                                <i class="fas fa-check mr-1"></i>
                                <?= $p('system_insert') ?>
                            </button>
                        </div>
                    </div>
                </template>

                <!-- Media Dialog -->
                <template x-if="dialogType === 'media'">
                    <div>
                        <h3 class="rbs7-45a4a194">
                            <i class="fas fa-film mr-2 rbs7-035cc887"></i>
                            <?= $p('editor_insert_media') ?>
                        </h3>
                        <div class="rbs7-fa3e1c7d">
                            <label class="rbs7-19392ce0"
                               >
                                <?= $p('editor_media_url') ?>
                            </label>
                            <input type="url" x-model="dialogUrl" x-ref="dialogInput"
                                placeholder="https://youtube.com/watch?v=..." class="form-control rbs7-076e1d4d"
                                @keydown.enter="confirmDialog()">
                            <p class="rbs7-47b4f6fb">YouTube,
                                Vimeo</p>
                        </div>
                        <div class="rbs7-143882ac">
                            <button type="button" @click="closeDialog()" class="btn btn-sm btn-ghost">
                                <?= $p('system_cancel') ?>
                            </button>
                            <button type="button" @click="confirmDialog()" class="btn btn-sm btn-primary">
                                <?= $p('system_insert') ?>
                            </button>
                        </div>
                    </div>
                </template>

                <!-- Color Dialog -->
                <template x-if="dialogType === 'color'">
                    <div x-data="{
                        presetColors: [
                            '#FF0000','#FF4500','#FF6347','#FF8C00','#FFA500','#FFD700',
                            '#FFFF00','#ADFF2F','#32CD32','#00C853','#00BFA5','#00ACC1',
                            '#0288D1','#1565C0','#283593','#4A148C','#7B1FA2','#AD1457',
                            '#E91E63','#F06292','#CE93D8','#9FA8DA','#90CAF9','#80DEEA',
                            '#A5D6A7','#C5E1A5','#FFF59D','#FFE082','#FFCC80','#FFAB91',
                            '#FFFFFF','#F5F5F5','#E0E0E0','#BDBDBD','#9E9E9E','#757575',
                            '#616161','#424242','#212121','#000000','#795548','#3E2723',
                        ],
                        pickColor(c) { $data.dialogColor = c; }
                    }">
                        <h3 class="rbs7-ad15ede3">
                            <i class="fas fa-palette mr-2 rbs7-035cc887"></i>
                            <?= $p('editor_text_color') ?>
                        </h3>
                        <!-- Color Grid -->
                        <div class="rbs7-4bce8d52"
                           >
                            <template x-for="c in presetColors" :key="c">
                                <button type="button" @click="pickColor(c)"
                                    :style="'background:' + c + '; width:100%; aspect-ratio:1; border-radius:6px; border: 2px solid ' + (c === $data.dialogColor ? 'var(--primary)' : (c === '#FFFFFF' || c === '#F5F5F5' ? 'var(--border)' : 'transparent')) + '; cursor:pointer; transition: all .15s; box-shadow:' + (c === $data.dialogColor ? '0 0 0 2px var(--primary)' : 'none')"
                                    @mouseover="$el.style.transform='scale(1.15)';$el.style.zIndex=2"
                                    @mouseout="$el.style.transform='scale(1)';$el.style.zIndex=0">
                                </button>
                            </template>
                        </div>
                        <!-- Hex Input + Preview -->
                        <div class="rbs7-eecde4e2"
                           >
                            <div
                                :style="'width:32px; height:32px; border-radius:50%; border:2px solid var(--border); flex-shrink:0; background:' + $data.dialogColor">
                            </div>
                            <input type="text" x-model="$data.dialogColor" class="form-control rbs7-9b8ed8d4"
                               
                                placeholder="#FF0000" maxlength="7">
                            <input class="rbs7-27601ea7" type="color" x-model="$data.dialogColor"
                               >
                        </div>
                        <!-- Preview Text -->
                        <div class="rbs7-8d26cc5f"
                           >
                            <span :style="'color:' + $data.dialogColor + '; font-size:0.9rem;'">The quick brown fox
                                jumps over the lazy dog.</span>
                        </div>
                        <div class="rbs7-143882ac">
                            <button type="button" @click="closeDialog()" class="btn btn-sm btn-ghost">
                                <?= $p('system_cancel') ?>
                            </button>
                            <button type="button" @click="confirmDialog()" class="btn btn-sm btn-primary">
                                <?= $p('system_apply') ?>
                            </button>
                        </div>
                    </div>
                </template>

                <!-- Font Size Dialog -->
                <template x-if="dialogType === 'size'">
                    <div>
                        <h3 class="rbs7-45a4a194">
                            <i class="fas fa-text-height mr-2 rbs7-035cc887"></i>
                            <?= $p('editor_font_size') ?>
                        </h3>
                        <div class="rbs7-fa3e1c7d">
                            <input class="rbs7-6d567387" type="range" x-model="dialogSize" min="10" max="36" step="1">
                            <div class="rbs7-787b85bd"
                               >
                                <span>10px</span>
                                <span :style="'font-size:' + dialogSize + 'px'" x-text="dialogSize + 'px'"></span>
                                <span>36px</span>
                            </div>
                        </div>
                        <div class="rbs7-143882ac">
                            <button type="button" @click="closeDialog()" class="btn btn-sm btn-ghost">
                                <?= $p('system_cancel') ?>
                            </button>
                            <button type="button" @click="confirmDialog()" class="btn btn-sm btn-primary">
                                <?= $p('system_apply') ?>
                            </button>
                        </div>
                    </div>
                </template>

                <!-- Code Dialog -->
                <template x-if="dialogType === 'code'">
                    <div>
                        <h3 class="rbs7-45a4a194">
                            <i class="fas fa-code mr-2 rbs7-035cc887"></i>
                            <?= $p('editor_insert_code') ?>
                        </h3>
                        <div class="rbs7-d51702bf">
                            <label class="rbs7-19392ce0"
                               >
                                <?= $p('editor_code_language') ?>
                            </label>
                            <select x-model="dialogCodeLang" class="form-control rbs7-076e1d4d">
                                <option value="">Auto</option>
                                <option value="javascript">JavaScript</option>
                                <option value="php">PHP</option>
                                <option value="python">Python</option>
                                <option value="html">HTML</option>
                                <option value="css">CSS</option>
                                <option value="sql">SQL</option>
                                <option value="java">Java</option>
                                <option value="csharp">C#</option>
                                <option value="cpp">C++</option>
                                <option value="ruby">Ruby</option>
                                <option value="go">Go</option>
                                <option value="rust">Rust</option>
                                <option value="bash">Bash</option>
                                <option value="json">JSON</option>
                                <option value="xml">XML</option>
                            </select>
                        </div>
                        <div class="rbs7-fa3e1c7d">
                            <label class="rbs7-19392ce0"
                               >
                                <?= $p('editor_code_content') ?>
                            </label>
                            <textarea x-model="dialogCodeContent" x-ref="dialogInput" rows="6" class="form-control rbs7-10a19cca"
                               
                                placeholder="<?= $p('editor_code_placeholder') ?>"></textarea>
                        </div>
                        <div class="rbs7-143882ac">
                            <button type="button" @click="closeDialog()" class="btn btn-sm btn-ghost">
                                <?= $p('system_cancel') ?>
                            </button>
                            <button type="button" @click="confirmDialog()" class="btn btn-sm btn-primary">
                                <?= $p('system_insert') ?>
                            </button>
                        </div>
                    </div>
                </template>

                <!-- Table Dialog — Interactive Grid Selector -->
                <template x-if="dialogType === 'table'">
                    <div>
                        <h3 class="rbs7-ad15ede3">
                            <i class="fas fa-table mr-2 rbs7-035cc887"></i>
                            <?= $p('editor_insert_table') ?>
                        </h3>

                        <!-- Interactive Grid Picker -->
                        <div class="rbs7-898c575a">
                            <div class="rbs7-e43e917e"
                               >
                                <span class="rbs7-af1b8373">
                                    <?= $p('editor_table_pick_size') ?>
                                </span>
                                <span class="rbs7-e17c7848"
                                   
                                    x-text="(tableHoverRows || dialogTableRows) + ' × ' + (tableHoverCols || dialogTableCols)"></span>
                            </div>
                            <!-- 8×10 clickable grid -->
                            <div class="rbs7-76698220">
                                <?php for ($__r = 1; $__r <= 8; $__r++): ?>
                                    <?php for ($__c = 1; $__c <= 10; $__c++): ?>
                                        <div @mouseenter="tableHoverRows = <?= $__r ?>; tableHoverCols = <?= $__c ?>"
                                            @click="tableGridConfirm(<?= $__r ?>, <?= $__c ?>)" :style="'width:22px;height:22px;border-radius:3px;cursor:pointer;border:1px solid;transition:all .1s;' +
                                                (<?= $__r ?> <= tableHoverRows && <?= $__c ?> <= tableHoverCols
                                                    ? 'background:color-mix(in srgb,var(--primary) 30%,transparent);border-color:var(--primary);'
                                                    : 'background:var(--surface);border-color:var(--border);')"></div>
                                    <?php endfor; ?>
                                <?php endfor; ?>
                            </div>
                        </div>

                        <!-- Manual Size Input (for larger tables) -->
                        <div class="rbs7-5f047498">
                            <div class="rbs7-da5cd676">
                                <label class="rbs7-ee2570eb"
                                   >
                                    <?= $p('editor_table_rows') ?>
                                </label>
                                <input type="number" x-model="dialogTableRows" min="1" max="20" class="form-control rbs7-6863e789"
                                    @keydown.enter="confirmDialog()">
                            </div>
                            <div class="rbs7-da5cd676">
                                <label class="rbs7-ee2570eb"
                                   >
                                    <?= $p('editor_table_cols') ?>
                                </label>
                                <input type="number" x-model="dialogTableCols" min="1" max="10" class="form-control rbs7-6863e789"
                                    @keydown.enter="confirmDialog()">
                            </div>
                        </div>

                        <!-- Header Row Toggle -->
                        <label class="rbs7-3567a1c2"
                           >
                            <input class="rbs7-2ab39b15" type="checkbox" x-model="tableHasHeader"
                               >
                            <span class="rbs7-93a279e2">
                                <?= $p('editor_table_header_row') ?>
                            </span>
                        </label>

                        <div class="rbs7-143882ac">
                            <button type="button" @click="closeDialog()" class="btn btn-sm btn-ghost">
                                <?= $p('system_cancel') ?>
                            </button>
                            <button type="button" @click="confirmDialog()" class="btn btn-sm btn-primary">
                                <i class="fas fa-table mr-1"></i>
                                <?= $p('system_insert') ?>
                            </button>
                        </div>
                    </div>
                </template>

            </div>
        </div>
    </template>
</div>

<!-- Editor Styles -->
<style>
    .bbcode-btn {
        display: flex;
        align-items: center;
        justify-content: center;
        width: 30px;
        height: 28px;
        border: none;
        background: none;
        color: var(--muted-foreground);
        cursor: pointer;
        border-radius: 4px;
        font-size: 0.82rem;
        transition: all .15s;
    }

    .bbcode-btn:hover {
        background: var(--muted);
        color: var(--foreground);
    }

    .bbcode-tab-btn {
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 4px 8px;
        border: none;
        background: none;
        color: var(--muted-foreground);
        cursor: pointer;
        border-radius: 4px;
        font-size: 0.75rem;
        transition: all .15s;
    }

    .bbcode-tab-btn:hover {
        background: var(--muted);
        color: var(--foreground);
    }

    .bbcode-tab-btn.active {
        background: var(--primary);
        color: #fff;
    }

    .bbcode-wysiwyg:empty:before {
        content: attr(data-placeholder);
        color: var(--muted-foreground);
        pointer-events: none;
        font-style: italic;
    }

    .bbcode-wysiwyg:focus {
        border-color: var(--primary);
        box-shadow: 0 0 0 2px color-mix(in srgb, var(--primary) 20%, transparent);
    }

    .bbcode-wysiwyg blockquote.bbcode-quote {
        border-left: 3px solid var(--border);
        padding: 8px 12px;
        margin: 8px 0;
        background: var(--muted);
        border-radius: 4px;
        font-style: italic;
    }

    .bbcode-wysiwyg details.bbcode-spoiler {
        border: 1px solid var(--border);
        border-radius: 6px;
        padding: 8px 12px;
        margin: 8px 0;
    }

    .bbcode-wysiwyg details.bbcode-spoiler summary {
        cursor: pointer;
        font-weight: 600;
        padding: 4px 0;
    }

    .bbcode-wysiwyg .bbcode-code-wrap {
        border: 1px solid #374151;
        border-radius: 8px;
        margin: 8px 0;
        overflow: hidden;
    }

    .bbcode-wysiwyg img {
        max-width: 100%;
        border-radius: 6px;
        margin: 4px 0;
    }

    .bbcode-wysiwyg img.smilie {
        width: 20px;
        height: 20px;
        vertical-align: text-bottom;
        display: inline;
        border: none;
        margin: 0 1px;
    }

    .bbcode-wysiwyg a {
        color: var(--primary);
        text-decoration: underline;
    }

    .bbcode-wysiwyg ul {
        padding-left: 1.8rem;
        margin: 0.4rem 0;
        list-style-type: disc;
    }

    .bbcode-wysiwyg ul ul {
        list-style-type: circle;
    }

    .bbcode-wysiwyg ul ul ul {
        list-style-type: square;
    }

    .bbcode-wysiwyg ol {
        padding-left: 1.8rem;
        margin: 0.4rem 0;
        list-style-type: decimal;
    }

    .bbcode-wysiwyg ol ol {
        list-style-type: lower-alpha;
    }

    .bbcode-wysiwyg li {
        padding: 1px 0;
    }

    .bbcode-wysiwyg table.bbcode-table {
        border-collapse: collapse;
        width: 100%;
        margin: 8px 0;
        border: 1px solid var(--border);
        border-radius: 6px;
        overflow: hidden;
    }

    .bbcode-wysiwyg table.bbcode-table th,
    .bbcode-wysiwyg table.bbcode-table td {
        border: 1px solid var(--border);
        padding: 6px 10px;
        min-width: 60px;
    }

    .bbcode-wysiwyg table.bbcode-table th {
        background: var(--muted);
        font-weight: 600;
    }

    .bbcode-wysiwyg hr {
        border: 0;
        border-top: 2px solid var(--border);
        margin: 12px 0;
    }
</style>