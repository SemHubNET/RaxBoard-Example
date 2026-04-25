<?php
/**
 * Inline Moderation Bar — XenForo-style floating action bar
 *
 * Uses Alpine.js $store.inlineMod + inlineModBar() component.
 * Modals use x-teleport to escape stacking context.
 * Centering uses absolute positioning (not flex) to avoid Alpine x-show display override.
 */
$perms = $permissions ?? $perms ?? [];
$hasMod = !empty($perms['canSticky']) || !empty($perms['canLock'])
    || !empty($perms['canHardDelete']) || !empty($perms['canDeleteAny'])
    || !empty($perms['canEditAny']) || !empty($perms['canApprove'])
    || !empty($perms['canInlineMod']);
?>

<?php if (!empty($currentUser) && $hasMod): ?>
    <div class="rbs7-8ce94146" x-data="inlineModBar()" x-show="$store.inlineMod.showBar" x-cloak
        x-transition:enter="transition ease-out duration-200" x-transition:enter-start="translate-y-full opacity-0"
        x-transition:enter-end="translate-y-0 opacity-100" x-transition:leave="transition ease-in duration-150"
        x-transition:leave-start="translate-y-0 opacity-100" x-transition:leave-end="translate-y-full opacity-0">

        <div class="max-w-7xl mx-auto flex items-center justify-between gap-4 flex-wrap">
            <div class="flex items-center gap-3">
                <span class="inline-flex items-center gap-2 text-sm font-semibold rbs7-7bb0102d">
                    <i class="fas fa-check-square rbs7-035cc887"></i>
                    <span x-text="$store.inlineMod.selectedCount"></span>
                    <?= $p('mod_selected') ?>
                </span>
                <button type="button" @click="$store.inlineMod.clear()" class="text-xs rbs7-ec833a8a"
                   >
                    <?= $p('mod_deselect_all') ?>
                </button>
            </div>
            <div class="flex items-center gap-2 flex-wrap">
                <?php if (!empty($perms['canApprove'])): ?>
                    <button type="button" @click="quickAction('approve')" class="btn btn-sm rbs7-159d4623"
                       >
                        <i class="fas fa-check-circle mr-1"></i><?= $p('mod_approve') ?>
                    </button>
                    <button type="button" @click="quickAction('unapprove')" class="btn btn-sm rbs7-5144f4dc"
                       >
                        <i class="fas fa-eye-slash mr-1"></i><?= $p('mod_unapprove') ?>
                    </button>
                <?php endif; ?>
                <div class="rbs7-ae5d34d0"></div>
                <?php if (!empty($perms['canDeleteAny']) || !empty($perms['canSoftDeletePost'])): ?>
                    <button type="button" @click="activeModal = 'delete'; deleteType = 'soft'" class="btn btn-sm rbs7-5144f4dc"
                       >
                        <i class="fas fa-trash mr-1"></i><?= $p('mod_soft_delete') ?>
                    </button>
                <?php endif; ?>
                <?php if (!empty($perms['canHardDelete']) || !empty($perms['canHardDeletePost'])): ?>
                    <button type="button" @click="activeModal = 'delete'; deleteType = 'hard'" class="btn btn-sm rbs7-1a54f9fb"
                       >
                        <i class="fas fa-skull-crossbones mr-1"></i><?= $p('mod_hard_delete') ?>
                    </button>
                <?php endif; ?>
                <?php if (!empty($perms['canUndelete'])): ?>
                    <button type="button" @click="quickAction('restore')" class="btn btn-sm rbs7-87b7d543"
                       >
                        <i class="fas fa-undo mr-1"></i><?= $p('mod_restore') ?>
                    </button>
                <?php endif; ?>
                <div class="rbs7-ae5d34d0"></div>
                <?php if (!empty($perms['canMove'])): ?>
                    <button type="button" @click="activeModal = 'move'; loadForums()" class="btn btn-sm btn-ghost rbs7-4dc05622"
                       >
                        <i class="fas fa-arrows-alt mr-1"></i><?= $p('mod_move') ?>
                    </button>
                <?php endif; ?>
                <?php if (!empty($perms['canMerge'])): ?>
                    <button type="button" @click="activeModal = 'merge'" class="btn btn-sm btn-ghost rbs7-4dc05622"
                       >
                        <i class="fas fa-compress-arrows-alt mr-1"></i><?= $p('mod_merge') ?>
                    </button>
                <?php endif; ?>
            </div>
        </div>

        <!-- ═══ MODALS (teleported to body, centered with transform) ═══ -->

        <!-- Delete Modal -->
        <template x-teleport="body">
            <div class="rbs7-f4563a17" x-show="activeModal === 'delete'" x-cloak
                @click.self="activeModal = ''"
                @keydown.escape.window="activeModal === 'delete' && (activeModal = '')">
                <div class="rbs7-728b2aac" @click.stop>
                    <h3 class="rbs7-6eeb363a">
                        <i class="fas fa-trash mr-2"
                            :style="deleteType==='hard'?'color:var(--destructive)':'color:var(--warning)'"></i>
                        <span
                            x-text="deleteType==='hard'?'<?= $p('mod_hard_delete') ?>':'<?= $p('mod_soft_delete') ?>'"></span>
                    </h3>
                    <template x-if="deleteType==='soft'">
                        <div class="rbs7-fa3e1c7d">
                            <label class="rbs7-4043f521"
                               ><?= $p('mod_delete_reason') ?></label>
                            <textarea x-model="deleteReason" rows="2" class="form-control rbs7-10be22a0"
                                placeholder="<?= $p('mod_delete_reason_placeholder') ?>"></textarea>
                        </div>
                    </template>
                    <template x-if="deleteType==='hard'">
                        <div class="rbs7-a13050f4"
                           >
                            <p class="rbs7-f9fc0a33"><i
                                    class="fas fa-exclamation-triangle mr-1"></i><?= $p('mod_hard_delete_warning') ?></p>
                        </div>
                    </template>
                    <div class="rbs7-143882ac">
                        <button type="button" @click="activeModal=''"
                            class="btn btn-sm btn-ghost"><?= $p('system_cancel') ?></button>
                        <button type="button" @click="doDelete()" class="btn btn-sm"
                            :style="deleteType==='hard'?'background:var(--destructive);color:#fff;':'background:var(--warning);color:#000;'">
                            <i class="fas fa-trash mr-1"></i><span
                                x-text="deleteType==='hard'?'<?= $p('mod_hard_delete') ?>':'<?= $p('mod_soft_delete') ?>'"></span>
                        </button>
                    </div>
                </div>
            </div>
        </template>

        <!-- Move Modal -->
        <template x-teleport="body">
            <div class="rbs7-f4563a17" x-show="activeModal === 'move'" x-cloak
                @click.self="activeModal = ''"
                @keydown.escape.window="activeModal === 'move' && (activeModal = '')">
                <div class="rbs7-728b2aac" @click.stop>
                    <h3 class="rbs7-6eeb363a">
                        <i class="fas fa-arrows-alt mr-2 rbs7-035cc887"></i><?= $p('mod_move') ?>
                    </h3>
                    <select x-model="moveTargetNodeId" class="form-control rbs7-924ca6ed">
                        <option value=""><?= $p('mod_select_forum') ?></option>
                        <template x-for="f in forumOptions" :key="f.id">
                            <option :value="f.id" x-text="f.title"></option>
                        </template>
                    </select>
                    <div class="rbs7-143882ac">
                        <button type="button" @click="activeModal=''"
                            class="btn btn-sm btn-ghost"><?= $p('system_cancel') ?></button>
                        <button type="button" @click="doMove()" class="btn btn-sm btn-primary"
                            :disabled="!moveTargetNodeId">
                            <i class="fas fa-arrows-alt mr-1"></i><?= $p('mod_move') ?>
                        </button>
                    </div>
                </div>
            </div>
        </template>

        <!-- Merge Modal -->
        <template x-teleport="body">
            <div class="rbs7-f4563a17" x-show="activeModal === 'merge'" x-cloak
                @click.self="activeModal = ''"
                @keydown.escape.window="activeModal === 'merge' && (activeModal = '')">
                <div class="rbs7-e8de5e88" @click.stop>
                    <h3 class="rbs7-6eeb363a">
                        <i class="fas fa-compress-arrows-alt mr-2 rbs7-035cc887"></i><?= $p('mod_merge') ?>
                    </h3>
                    <div class="rbs7-d86773de">
                        <input type="text" x-model="mergeQuery" @input.debounce.300ms="searchThreads()" class="form-control rbs7-6d567387"
                            placeholder="<?= $p('mod_merge_search_placeholder') ?>">
                        <template x-if="showMergeDropdown && mergeResults.length > 0">
                            <div class="rbs7-4863f1f9"
                               >
                                <template x-for="r in mergeResults" :key="r.id">
                                    <button class="rbs7-36b61923" type="button" @click="selectMergeTarget(r)"
                                       
                                        x-text="r.title"></button>
                                </template>
                            </div>
                        </template>
                    </div>
                    <template x-if="mergeTargetId > 0">
                        <div class="rbs7-7281b301"
                           >
                            <span class="rbs7-4e6802c0">
                                <i class="fas fa-check-circle mr-1"></i><?= $p('mod_merge_target') ?>: <span
                                    x-text="mergeTargetTitle"></span>
                            </span>
                        </div>
                    </template>
                    <div class="rbs7-143882ac">
                        <button type="button" @click="activeModal=''"
                            class="btn btn-sm btn-ghost"><?= $p('system_cancel') ?></button>
                        <button type="button" @click="doMerge()" class="btn btn-sm btn-primary" :disabled="!mergeTargetId">
                            <i class="fas fa-compress-arrows-alt mr-1"></i><?= $p('mod_merge') ?>
                        </button>
                    </div>
                </div>
            </div>
        </template>
    </div>
<?php endif; ?>