<rax:extends template="admin/layout" />

<rax:block name="content">

    <?php if (!empty($flash_saved)): ?>
        <div class="alert alert-success mb-4">
            <?= $p('admin_button_manager_saved') ?>
        </div>
    <?php endif; ?>
    <?php if (!empty($flash_error)): ?>
        <div class="alert alert-danger mb-4">
            <?= htmlspecialchars($flash_error) ?>
        </div>
    <?php endif; ?>

    <div class="flex items-center justify-between mb-6">
        <div>
            <div class="text-xs text-dim mb-1">
                <a href="/admin/bb-codes" class="text-primary hover:underline">
                    <?= $p('admin_bbcodes_title') ?>
                </a>
                <span class="mx-1">›</span>
            </div>
            <h1 class="text-xl font-bold">
                <?= $p('admin_button_manager_title') ?>
            </h1>
        </div>
        <form method="post" action="/admin/bb-codes/button-manager/reset" class="inline">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>" />
            <button type="submit" class="btn btn-sm btn-outlined"
                onclick="return confirm('<?= $p('admin_button_manager_reset_confirm') ?>')">
                <i class="fas fa-undo text-xs mr-1"></i>
                <?= $p('admin_button_manager_reset') ?>
            </button>
        </form>
    </div>

    <div x-data="buttonManager()" x-init="init()">
        <!-- Available Buttons Pool -->
        <div class="card mb-6">
            <div class="card-header">
                <h3 class="text-sm font-semibold">
                    <?= $p('admin_button_manager_available') ?>
                </h3>
            </div>
            <div class="card-body">
                <p class="text-xs text-dim mb-3">
                    <?= $p('admin_button_manager_available_desc') ?>
                </p>
                <div id="available-pool"
                    class="flex flex-wrap gap-2 p-3 rounded-lg border-2 border-dashed min-h-[52px] transition-colors rbs7-01c44b18"
                   
                    @dragover.prevent="$event.currentTarget.classList.add('ring-2', 'ring-primary-500')"
                    @dragleave="$event.currentTarget.classList.remove('ring-2', 'ring-primary-500')"
                    @drop.prevent="dropToPool($event)">
                    <!-- Permanent draggable Separator item -->
                    <div draggable="true"
                        class="flex items-center gap-1.5 px-2.5 py-1.5 rounded-lg cursor-move select-none text-xs font-medium transition-all hover:scale-105 rbs7-7369ce2f"
                       
                        @dragstart="dragStart($event, 'separator', -1, -1)" @dragend="dragEnd($event)">
                        <i class="fas fa-grip-lines-vertical text-xs rbs7-8c2f1735"></i>
                        <span><?= $p('admin_button_manager_separator') ?></span>
                    </div>
                    <template x-for="key in availableKeys" :key="key">
                        <div :draggable="true"
                            class="flex items-center gap-1.5 px-2.5 py-1.5 rounded-lg cursor-move select-none text-xs font-medium transition-all hover:scale-105 rbs7-ca6dcada"
                           
                            @dragstart="dragStart($event, key, -1, -1)" @dragend="dragEnd($event)">
                            <i :class="'fas ' + allButtons[key].fa + ' text-xs'" x-show="allButtons[key].fa"></i>
                            <span x-text="allButtons[key].title"></span>
                        </div>
                    </template>
                    <div x-show="availableKeys.length === 0" class="text-xs text-dim italic py-1">
                        <?= $p('admin_button_manager_all_used') ?>
                    </div>
                </div>
            </div>
        </div>

        <!-- Toolbar Configuration -->
        <div class="card mb-6">
            <div class="card-header flex items-center justify-between">
                <h3 class="text-sm font-semibold">
                    <?= $p('admin_button_manager_toolbar') ?>
                </h3>
                <button type="button" @click="addRow()" class="btn btn-xs btn-primary-outlined">
                    <i class="fas fa-plus text-xs mr-1"></i>
                    <?= $p('admin_button_manager_add_row') ?>
                </button>
            </div>
            <div class="card-body space-y-3">
                <template x-for="(row, rowIdx) in toolbarConfig" :key="'row-' + rowIdx">
                    <div class="flex items-stretch gap-2">
                        <!-- Row label -->
                        <div class="flex items-center text-xs text-dim font-mono w-8 shrink-0 justify-center"
                            x-text="'R' + (rowIdx + 1)"></div>

                        <!-- Drop zone row -->
                        <div class="flex flex-wrap gap-0 p-2.5 rounded-lg border-2 border-dashed flex-1 min-h-[44px] transition-colors rbs7-3dd737ea"
                            :data-row="rowIdx"
                            @dragover.prevent="handleDragOver($event, rowIdx)"
                            @dragleave="clearDropIndicators($event.currentTarget)"
                            @drop.prevent="dropToRow($event, rowIdx)">
                            <template x-for="(btnKey, colIdx) in row" :key="'r' + rowIdx + 'c' + colIdx + '-' + btnKey">
                                <div class="flex items-center rbs7-c451fdb0">
                                    <!-- Drop indicator (left side) -->
                                    <div class="drop-indicator rbs7-df4e86da" :data-row="rowIdx" :data-col="colIdx"
                                       
                                        @dragover.prevent.stop="showDropIndicator($event, rowIdx, colIdx)"
                                        @dragleave="$event.currentTarget.style.background='transparent'"
                                        @drop.prevent.stop="dropAtPosition($event, rowIdx, colIdx)"></div>
                                    <!-- The button -->
                                    <div :draggable="true"
                                        class="flex items-center gap-1 px-2 py-1 rounded cursor-move select-none text-xs transition-all hover:scale-105 group relative mx-0.5"
                                        :class="btnKey === 'separator' ? 'bg-transparent border-0' : ''"
                                        :style="btnKey !== 'separator' ? 'background: var(--surface); border: 1px solid var(--border); box-shadow: 0 1px 2px rgba(0,0,0,0.06);' : ''"
                                        @dragstart="dragStart($event, btnKey, rowIdx, colIdx)"
                                        @dragend="dragEnd($event)"
                                        @dragover.prevent.stop="showDropIndicatorAfter($event, rowIdx, colIdx)"
                                        @drop.prevent.stop="dropAtPosition($event, rowIdx, colIdx + 1)">

                                        <!-- Separator visual -->
                                        <template x-if="btnKey === 'separator'">
                                            <div class="flex items-center gap-1 rbs7-8c2f1735"
                                               >
                                                <div class="w-px h-5 mx-0.5 rbs7-8438768a"></div>
                                                <i class="fas fa-grip-lines-vertical text-[0.5rem] opacity-50"></i>
                                            </div>
                                        </template>

                                        <!-- Button visual -->
                                        <template x-if="btnKey !== 'separator' && allButtons[btnKey]">
                                            <div class="flex items-center gap-1">
                                                <i
                                                    :class="'fas ' + (allButtons[btnKey]?.fa || 'fa-puzzle-piece') + ' text-xs'"></i>
                                                <span x-text="allButtons[btnKey]?.title || btnKey"
                                                    class="hidden sm:inline"></span>
                                            </div>
                                        </template>

                                        <!-- Remove button -->
                                        <button type="button" @click="removeButton(rowIdx, colIdx)"
                                            class="hidden group-hover:flex absolute -top-1.5 -right-1.5 w-4 h-4 items-center justify-center rounded-full text-white text-[8px] rbs7-d52eecca"
                                           >
                                            <i class="fas fa-times"></i>
                                        </button>
                                    </div>
                                </div>
                            </template>
                            <!-- Drop indicator for appending at end -->
                            <div class="drop-indicator-end rbs7-3bb03cd5" :data-row="rowIdx"
                               
                                @dragover.prevent.stop="$event.currentTarget.style.background='var(--primary)'"
                                @dragleave="$event.currentTarget.style.background='transparent'"
                                @drop.prevent.stop="dropAtPosition($event, rowIdx, row.length)"></div>
                        </div>

                        <!-- Remove row -->
                        <div class="flex items-center gap-1 shrink-0">
                            <button type="button" @click="removeRow(rowIdx)"
                                class="btn btn-icon btn-ghost btn-xs text-danger" title="<?= $p('admin_remove_row') ?>"
                                x-show="toolbarConfig.length > 1">
                                <i class="fas fa-trash text-xs"></i>
                            </button>
                        </div>
                    </div>
                </template>
            </div>
        </div>

        <!-- Preview -->
        <div class="card mb-6">
            <div class="card-header">
                <h3 class="text-sm font-semibold">
                    <?= $p('admin_button_manager_preview') ?>
                </h3>
            </div>
            <div class="card-body">
                <div class="bbcode-toolbar flex flex-wrap items-center gap-1 p-2 rounded-lg rbs7-b0026d7a"
                   >
                    <template x-for="(row, ri) in toolbarConfig" :key="'prev-row-' + ri">
                        <div class="flex items-center gap-1 flex-wrap w-full" x-show="row.length > 0">
                            <template x-for="(key, ci) in row" :key="'prev-' + ri + '-' + ci + '-' + key">
                                <div>
                                    <template x-if="key === 'separator'">
                                        <div class="w-px h-5 self-center mx-0.5 rbs7-8438768a">
                                        </div>
                                    </template>
                                    <template x-if="key !== 'separator' && allButtons[key]">
                                        <button type="button" class="btn btn-icon btn-ghost btn-sm" disabled
                                            :title="allButtons[key]?.title || key">
                                            <i
                                                :class="'fas ' + (allButtons[key]?.fa || 'fa-puzzle-piece') + ' text-xs'"></i>
                                        </button>
                                    </template>
                                </div>
                            </template>
                        </div>
                    </template>
                </div>
            </div>
        </div>

        <!-- Save -->
        <form method="post" action="/admin/bb-codes/button-manager/save">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>" />
            <input type="hidden" name="toolbar_config" :value="JSON.stringify(toolbarConfig)" />
            <div class="flex justify-end">
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-save text-xs mr-1"></i>
                    <?= $p('admin_button_manager_save') ?>
                </button>
            </div>
        </form>
    </div>

    <script>
        document.addEventListener('alpine:init', () => {
            Alpine.data('buttonManager', () => ({
                allButtons: <?= json_encode($allButtons, JSON_UNESCAPED_UNICODE) ?>,
                toolbarConfig: <?= json_encode($toolbarConfig, JSON_UNESCAPED_UNICODE) ?>,
                availableKeys: [],
                dragData: null,

                init() {
                    this.rebuildAvailable();
                },

                rebuildAvailable() {
                    const used = new Set();
                    for (const row of this.toolbarConfig) {
                        for (const k of row) {
                            if (k !== 'separator') used.add(k);
                        }
                    }
                    this.availableKeys = Object.keys(this.allButtons).filter(k => k !== 'separator' && !used.has(k));
                },

                dragStart(e, key, fromRow, fromCol) {
                    this.dragData = { key, fromRow, fromCol };
                    e.dataTransfer.effectAllowed = 'move';
                    e.dataTransfer.setData('text/plain', key);
                    e.target.style.opacity = '0.5';
                },

                dragEnd(e) {
                    e.target.style.opacity = '1';
                    this.clearAllDropIndicators();
                },

                handleDragOver(e, rowIdx) {
                    e.currentTarget.classList.add('ring-2', 'ring-primary-500');
                },

                clearDropIndicators(container) {
                    if (!container) return;
                    container.classList.remove('ring-2', 'ring-primary-500');
                    container.querySelectorAll('.drop-indicator, .drop-indicator-end').forEach(el => {
                        el.style.background = 'transparent';
                    });
                },

                clearAllDropIndicators() {
                    document.querySelectorAll('.ring-2').forEach(el => el.classList.remove('ring-2', 'ring-primary-500'));
                    document.querySelectorAll('.drop-indicator, .drop-indicator-end').forEach(el => {
                        el.style.background = 'transparent';
                    });
                },

                showDropIndicator(e, rowIdx, colIdx) {
                    this.clearAllDropIndicators();
                    e.currentTarget.style.background = 'var(--primary)';
                },

                showDropIndicatorAfter(e, rowIdx, colIdx) {
                    // Show indicator on the right side of the hovered button
                    const rect = e.currentTarget.getBoundingClientRect();
                    const midX = rect.left + rect.width / 2;
                    // If cursor is on the left half, insert before; right half, insert after
                    // But since we handle this via separate drop zones, just highlight
                },

                dropAtPosition(e, targetRow, targetCol) {
                    this.clearAllDropIndicators();
                    if (!this.dragData) return;
                    const { key, fromRow, fromCol } = this.dragData;

                    // Remove from source first
                    if (fromRow >= 0 && fromCol >= 0) {
                        this.toolbarConfig[fromRow].splice(fromCol, 1);
                        // Adjust target col if removing from same row before the target
                        if (fromRow === targetRow && fromCol < targetCol) {
                            targetCol--;
                        }
                    }

                    // Insert at position (clone for separator since it can be reused)
                    this.toolbarConfig[targetRow].splice(targetCol, 0, key);
                    this.dragData = null;
                    this.rebuildAvailable();
                },

                dropToRow(e, targetRow) {
                    // Fallback: drop on the row container itself → append to end
                    this.clearDropIndicators(e.currentTarget);
                    if (!this.dragData) return;
                    const { key, fromRow, fromCol } = this.dragData;

                    if (fromRow >= 0 && fromCol >= 0) {
                        this.toolbarConfig[fromRow].splice(fromCol, 1);
                    }

                    this.toolbarConfig[targetRow].push(key);
                    this.dragData = null;
                    this.rebuildAvailable();
                },

                dropToPool(e) {
                    e.currentTarget.classList.remove('ring-2', 'ring-primary-500');
                    if (!this.dragData) return;
                    const { key, fromRow, fromCol } = this.dragData;

                    // Don't remove separators from pool (they are permanent)
                    if (fromRow >= 0 && fromCol >= 0) {
                        this.toolbarConfig[fromRow].splice(fromCol, 1);
                    }
                    this.dragData = null;
                    this.rebuildAvailable();
                },

                removeButton(rowIdx, colIdx) {
                    this.toolbarConfig[rowIdx].splice(colIdx, 1);
                    this.rebuildAvailable();
                },

                addRow() {
                    this.toolbarConfig.push([]);
                },

                removeRow(rowIdx) {
                    this.toolbarConfig.splice(rowIdx, 1);
                    this.rebuildAvailable();
                },
            }));
        });
    </script>

</rax:block>