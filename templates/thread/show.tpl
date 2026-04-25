<rax:extends template="layouts/main" />

<rax:php> $pageTitle = $thread['title'] ?? 'Thread'; </rax:php>

<!-- Reading Progress Bar -->
<div class="rbs7-d3320cd4" id="rb-reading-progress"></div>
<script>
    (function () {
        var bar = document.getElementById('rb-reading-progress');
        if (!bar) return;
        var ticking = false;
        window.addEventListener('scroll', function () {
            if (!ticking) {
                requestAnimationFrame(function () {
                    var h = document.documentElement.scrollHeight - window.innerHeight;
                    var pct = h > 0 ? Math.min(100, (window.scrollY / h) * 100) : 0;
                    bar.style.width = pct + '%';
                    ticking = false;
                });
                ticking = true;
            }
        });
    })();
</script>

<div class="px-0 py-3 space-y-3">
    <!-- Breadcrumb -->
    <nav class="flex items-center gap-2 flex-wrap text-sm rbs7-8c2f1735">
        <a href="/" class="no-underline transition-colors rbs7-8c2f1735"
            onmouseover="this.style.color='var(--foreground)'" onmouseout="this.style.color='var(--muted-foreground)'">
            <i class="fas fa-house"></i> <?= $p('breadcrumb_home') ?>
        </a>
        <i class="fas fa-chevron-right rbs7-de2b1fff"></i>
        <rax:if is="isset($forum)">
            <a href="/forums/<?= $e($forum['slug'] ?? '') ?>.<?= $e($forum['id'] ?? '') ?>"
                class="no-underline transition-colors rbs7-8c2f1735"
                onmouseover="this.style.color='var(--foreground)'"
                onmouseout="this.style.color='var(--muted-foreground)'">
                <?= $e($forum['title'] ?? 'Forum') ?>
            </a>
            <i class="fas fa-chevron-right rbs7-de2b1fff"></i>
        </rax:if>
        <span class="truncate max-w-xs font-medium rbs7-7bb0102d">
            <?= $e($thread['title'] ?? '') ?>
        </span>
    </nav>

    <!-- Thread Header -->
    <div class="rounded-xl p-5 rbs7-b2d3daea">
        <div class="flex items-start gap-3">
            <rax:if is="!empty($thread['is_sticky'])">
                <i class="fas fa-thumbtack shrink-0 mt-1 rbs7-035cc887"></i>
            </rax:if>
            <rax:if is="!empty($thread['is_locked'])">
                <i class="fas fa-lock shrink-0 mt-1 rbs7-65d174f2"></i>
            </rax:if>
            <div class="flex-1">
                <h1 class="text-2xl font-semibold mb-2 rbs7-7bb0102d">
                    <?= $e($thread['title'] ?? '') ?>
                </h1>

                <!-- Tags + Prefix -->
                <div class="flex items-center gap-2 flex-wrap mb-3">
                    <rax:if is="isset($thread['prefix']) && $thread['prefix']">
                        <?= $__callMacro('partials/thread_prefix_badge::prefix_badge', [
                            'prefix' => $thread['prefix'],
                            'bgColor' => $thread['prefix_bg_color'] ?? '',
                            'textColor' => $thread['prefix_text_color'] ?? '',
                            'designStyle' => $thread['prefix_design_style'] ?? 'flat',
                            'iconClass' => $thread['prefix_icon_class'] ?? '',
                            'fontSize' => $thread['prefix_font_size'] ?? '0.75rem',
                            'padding' => $thread['prefix_padding'] ?? '3px 10px',
                            'borderRadius' => $thread['prefix_border_radius'] ?? '4px',
                            'fontWeight' => $thread['prefix_font_weight'] ?? '700',
                            'letterSpacing' => $thread['prefix_letter_spacing'] ?? '0.02em',
                        ], '') ?>
                    </rax:if>
                    <rax:if is="isset($thread['tags']) && count($thread['tags']) > 0">
                        <?php foreach ($thread['tags'] as $tag): ?>
                            <a href="/tags/<?= $e($tag['slug'] ?? '') ?>"
                                class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium no-underline rbs7-30578d46"
                               >
                                <?= $e($tag['tag'] ?? '') ?>
                            </a>
                        <?php endforeach; ?>
                    </rax:if>
                </div>

                <!-- Stats Row -->
                <div class="flex items-center gap-4 flex-wrap text-sm rbs7-8c2f1735">
                    <div class="flex items-center gap-1.5">
                        <i class="fas fa-comments rbs7-4dc05622"></i>
                        <span>
                            <?= number_format(max(0, count($posts ?? []) - 1)) ?> <?= $p('thread_replies') ?>
                        </span>
                    </div>
                    <div class="flex items-center gap-1.5">
                        <i class="fas fa-eye rbs7-4dc05622"></i>
                        <span>
                            <?= number_format($thread['view_count'] ?? 0) ?> <?= $p('thread_views') ?>
                        </span>
                    </div>
                    <div class="flex items-center gap-1.5">
                        <i class="fas fa-calendar rbs7-4dc05622"></i>
                        <span>
                            <?= $e($thread['created_at'] ?? '') ?>
                        </span>
                    </div>

                    <!-- Spacer -->
                    <div class="flex-1"></div>

                    <!-- Thread Tools -->
                    <div class="flex items-center gap-1">
                        <?php if (!empty($currentUser)): ?>
                            <div x-data="{ watching: <?= !empty($thread['is_watching']) ? 'true' : 'false' ?>, loading: false }"
                                class="relative">
                                <button
                                    @click="if(loading)return; loading=true;
                                    fetch('/threads/<?= $e($thread['id'] ?? 0) ?>/watch', {
                                        method:'POST',
                                        headers:{'X-Requested-With':'XMLHttpRequest','X-CSRF-TOKEN': document.querySelector('meta[name=csrf-token]')?.content||''}
                                    }).then(r=>r.json()).then(d=>{watching=d.watching??!watching; showToast(watching?'<?= $p('thread_now_watching') ?>':'<?= $p('thread_stopped_watching') ?>','success');}).catch(()=>{showToast('Error','error');}).finally(()=>{loading=false});"
                                    class="w-8 h-8 rounded-lg flex items-center justify-center transition-colors"
                                    :style="watching ? 'color: var(--primary); background: color-mix(in srgb, var(--primary) 12%, transparent);' : 'color: var(--muted-foreground);'"
                                    :title="watching ? '<?= $p('thread_unwatch') ?>' : '<?= $p('thread_watch') ?>'"
                                    onmouseover="if(!this.__x) this.style.background='var(--muted)'"
                                    onmouseout="if(!this.__x) this.style.background='transparent'">
                                    <i class="rbs7-4dc05622" :class="watching ? 'fas fa-bell' : 'fas fa-bell-slash'"
                                       ></i>
                                </button>
                            </div>
                        <?php endif; ?>
                        <button class="w-8 h-8 rounded-lg flex items-center justify-center transition-colors rbs7-8c2f1735"
                            title="<?= $p('thread_share') ?>"
                            onmouseover="this.style.background='var(--muted)'"
                            onmouseout="this.style.background='transparent'"
                            onclick="(function(){var url=window.location.href; if(navigator.share){navigator.share({title:document.title,url:url}).catch(function(){});}else{navigator.clipboard.writeText(url).then(function(){showToast('<?= $p('thread_link_copied') ?>','success');}).catch(function(){showToast('Error','error');});}})()">
                            <i class="fas fa-share rbs7-4dc05622"></i>
                        </button>
                        <?php if (!empty($perms['canReport'])): ?>
                            <button
                                @click="$dispatch('report-open', {type: 'thread', id: <?= (int) ($thread['id'] ?? 0) ?>})"
                                class="w-8 h-8 rounded-lg flex items-center justify-center transition-colors rbs7-8c2f1735"
                                title="<?= $p('thread_report') ?>"
                                onmouseover="this.style.background='var(--muted)'"
                                onmouseout="this.style.background='transparent'">
                                <i class="fas fa-flag rbs7-4dc05622"></i>
                            </button>
                        <?php endif; ?>
                    </div>
                </div>

                <rax:hook name="thread_view_header_after" />

                <!-- Thread Status Custom Fields (inline in header) -->
                <?php
                $__hasStatusFields = !empty($threadCustomFields['thread_status']);
                if ($__hasStatusFields) {
                    $__statusHasValues = false;
                    foreach ($threadCustomFields['thread_status'] as $__sd) {
                        $__sv = $__sd['value'] ?? null;
                        if ($__sv !== null && $__sv !== '' && !(is_array($__sv) && empty($__sv))) {
                            $__statusHasValues = true;
                            break;
                        }
                    }
                }
                ?>
                <?php if ($__hasStatusFields && ($__statusHasValues ?? false)): ?>
                    <div class="flex items-center gap-3 flex-wrap mt-2 pt-2 rbs7-63de2a81"
                       >
                        <?php foreach ($threadCustomFields['thread_status'] as $__sfId => $__sfData):
                            $__sfField = $__sfData['field'];
                            $__sfValue = $__sfData['value'] ?? null;
                            if ($__sfValue === null || $__sfValue === '' || (is_array($__sfValue) && empty($__sfValue)))
                                continue;
                            $__sfDisplay = $customFieldValueService->getDisplayValue($__sfField, $__sfValue);
                            if ($__sfDisplay === '')
                                continue;
                            ?>
                            <div class="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-lg text-xs rbs7-039dedda"
                               >
                                <span class="font-medium rbs7-8c2f1735">
                                    <?= htmlspecialchars($__sfField->title) ?>:
                                </span>
                                <?php if ($__sfField->field_type === \App\Domain\CustomField\Entity\CustomField::TYPE_STARS): ?>
                                    <span class="rbs7-4086f855">
                                        <?= $__sfDisplay ?>
                                    </span>
                                <?php else: ?>
                                    <span class="font-semibold rbs7-7bb0102d">
                                        <?= htmlspecialchars($__sfDisplay) ?>
                                    </span>
                                <?php endif; ?>
                            </div>
                        <?php endforeach; ?>
                    </div>
                <?php endif; ?>

                <!-- Participants Inline -->
                <rax:if is="isset($posts) && count($posts) > 0">
                    <div class="flex items-center gap-2 mt-3 pt-3 rbs7-accfabec">
                        <span class="text-xs font-medium rbs7-8c2f1735"
                           ><?= $p('thread_participants') ?>:</span>
                        <div class="flex -space-x-2">
                            <?php
                            $seen = [];
                            foreach ($posts as $__p) {
                                $uid = $__p['user_id'] ?? 0;
                                if (isset($seen[$uid]))
                                    continue;
                                $seen[$uid] = true;
                                if (count($seen) > 6)
                                    break;
                                ?>
                                <a href="/profile/<?= $e(strtolower($__p['username'] ?? 'user')) ?>.<?= $e($__p['user_id'] ?? '') ?>"
                                    class="no-underline" title="<?= $e($__p['username'] ?? '') ?>">
                                    <?= $__callMacro('partials/user_identity::user_avatar', [
                                        'username' => $__p['username'] ?? '',
                                        'userId' => (string) ($__p['user_id'] ?? 0),
                                        'avatarUrl' => $__p['avatar_url'] ?? '',
                                        'size' => 'xs',
                                        'extraClass' => 'ring-2',
                                    ], '') ?>
                                </a>
                            <?php } ?>
                        </div>
                        <?php if (count($seen) > 6): ?>
                            <span class="text-xs rbs7-8c2f1735">+
                                <?= count($seen) - 6 ?>
                                more
                            </span>
                        <?php endif; ?>
                    </div>
                </rax:if>
            </div>
        </div>
    </div>

    <?php
    $perms = $permissions ?? [];
    $hasMod = !empty($perms['canSticky']) || !empty($perms['canLock']) || !empty($perms['canHardDelete']) || !empty($perms['canDeleteAny']) || !empty($perms['canEditAny']) || !empty($perms['canWarn']);
    ?>

    <!-- Thread Action Bar -->
    <div class="flex items-center justify-between gap-3 px-4 py-2.5 rounded-xl rbs7-b2d3daea"
       >

        <!-- Left: Mod Tools Dropdown + Thread Info -->
        <div class="flex items-center gap-2">
            <?php if ($hasMod): ?>
                <div x-data="{ open: false }" class="relative">
                    <button @click="open = !open" @click.outside="open = false" class="btn btn-sm rbs7-a11206a9"
                       >
                        <i class="fas fa-shield-halved mr-1"></i>
                        <?= $p('mod_tools') ?>
                        <i class="fas fa-chevron-down ml-1 text-xs rbs7-0d8bc915" :class="open && 'transform rotate-180'"
                           ></i>
                    </button>
                    <div x-show="open" x-transition:enter="transition ease-out duration-200"
                        x-transition:enter-start="opacity-0 scale-95 -translate-y-1"
                        x-transition:enter-end="opacity-100 scale-100 translate-y-0"
                        x-transition:leave="transition ease-in duration-100"
                        x-transition:leave-start="opacity-100 scale-100" x-transition:leave-end="opacity-0 scale-95" x-cloak
                        class="absolute left-0 mt-2 mod-dropdown rbs7-f4a53bda">

                        <!-- Section: Thread Actions -->
                        <div class="mod-dropdown-section">
                            <?= $p('mod_section_thread') ?>
                        </div>

                        <?php if (!empty($perms['canSticky'])): ?>
                            <form method="POST"
                                action="/threads/<?= $e($thread['slug'] ?? '') ?>.<?= $e($thread['id'] ?? '') ?>/sticky">
                                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                <button type="submit" class="mod-dropdown-item">
                                    <i class="fas fa-thumbtack rbs7-65d174f2"></i>
                                    <?= !empty($thread['is_sticky']) ? $p('mod_unstick') : $p('mod_stick') ?>
                                </button>
                            </form>
                        <?php endif; ?>

                        <?php if (!empty($perms['canLock'])): ?>
                            <form method="POST"
                                action="/threads/<?= $e($thread['slug'] ?? '') ?>.<?= $e($thread['id'] ?? '') ?>/lock">
                                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                <button type="submit" class="mod-dropdown-item">
                                    <i class="fas fa-lock rbs7-65d174f2"></i>
                                    <?= !empty($thread['is_locked']) ? $p('mod_unlock') : $p('mod_lock_thread') ?>
                                </button>
                            </form>
                        <?php endif; ?>

                        <?php if (!empty($perms['canEditAny'])): ?>
                            <a href="/threads/<?= $e($thread['slug'] ?? '') ?>.<?= $e($thread['id'] ?? '') ?>/edit"
                                class="mod-dropdown-item">
                                <i class="fas fa-pen rbs7-035cc887"></i>
                                <?= $p('mod_edit_thread') ?>
                            </a>
                        <?php endif; ?>

                        <?php if (!empty($perms['canMove'])): ?>
                            <button type="button" @click="open = false; $dispatch('open-move-modal')" class="mod-dropdown-item">
                                <i class="fas fa-arrows-alt rbs7-035cc887"></i>
                                <?= $p('mod_move_thread') ?>
                            </button>
                        <?php endif; ?>

                        <!-- Section: Moderation -->
                        <?php if (!empty($perms['canApprove']) || !empty($perms['canDeleteAny']) || !empty($perms['canHardDelete'])): ?>
                            <div class="mod-dropdown-divider"></div>
                            <div class="mod-dropdown-section">
                                <?= $p('mod_section_moderation') ?>
                            </div>
                        <?php endif; ?>

                        <?php if (!empty($perms['canApprove'])): ?>
                            <?php
                            $__threadState = $thread['discussion_state'] ?? 'visible';
                            if ($__threadState === 'moderated'): ?>
                                <form method="POST"
                                    action="/threads/<?= $e($thread['slug'] ?? '') ?>.<?= $e($thread['id'] ?? '') ?>/approve">
                                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                    <button type="submit" class="mod-dropdown-item">
                                        <i class="fas fa-check-circle rbs7-42a7966d"></i>
                                        <?= $p('mod_approve_thread') ?>
                                    </button>
                                </form>
                            <?php elseif ($__threadState === 'visible'): ?>
                                <form method="POST"
                                    action="/threads/<?= $e($thread['slug'] ?? '') ?>.<?= $e($thread['id'] ?? '') ?>/unapprove">
                                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                    <button type="submit" class="mod-dropdown-item">
                                        <i class="fas fa-eye-slash rbs7-2a4cda41"></i>
                                        <?= $p('mod_unapprove_thread') ?>
                                    </button>
                                </form>
                            <?php endif; ?>
                        <?php endif; ?>

                        <?php if (!empty($perms['canDeleteAny'])): ?>
                            <?php
                            $__isDeletedThread = ($thread['discussion_state'] ?? '') === 'deleted';
                            if ($__isDeletedThread): ?>
                                <form method="POST"
                                    action="/threads/<?= $e($thread['slug'] ?? '') ?>.<?= $e($thread['id'] ?? '') ?>/restore">
                                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                    <button type="submit" class="mod-dropdown-item">
                                        <i class="fas fa-undo rbs7-bcd9f448"></i>
                                        <?= $p('mod_restore_thread') ?>
                                    </button>
                                </form>
                            <?php else: ?>
                                <button type="button" @click="open = false; $dispatch('open-delete-modal', { type: 'soft' })"
                                    class="mod-dropdown-item">
                                    <i class="fas fa-eye-slash rbs7-65d174f2"></i>
                                    <?= $p('mod_soft_delete') ?>
                                </button>
                            <?php endif; ?>
                        <?php endif; ?>

                        <?php if (!empty($perms['canHardDelete'])): ?>
                            <button type="button" @click="open = false; $dispatch('open-delete-modal', { type: 'hard' })"
                                class="mod-dropdown-item rbs7-a7ceb264">
                                <i class="fas fa-skull-crossbones"></i>
                                <?= $p('mod_hard_delete') ?>
                            </button>
                        <?php endif; ?>
                    </div>
                </div>

                <!-- Delete Modal (Native Alpine) -->
                <?php if (!empty($perms['canDeleteAny']) || !empty($perms['canHardDelete'])): ?>
                    <div x-data="{ showDeleteModal: false, deleteType: 'soft', deleteReason: '', confirmText: '' }"
                        @open-delete-modal.window="showDeleteModal = true; deleteType = $event.detail.type; deleteReason = ''; confirmText = ''"
                        x-show="showDeleteModal" x-transition:enter="transition ease-out duration-200"
                        x-transition:enter-start="opacity-0" x-transition:enter-end="opacity-100"
                        x-transition:leave="transition ease-in duration-150" x-transition:leave-start="opacity-100"
                        x-transition:leave-end="opacity-0" x-cloak class="fixed inset-0 flex items-center justify-center p-4 rbs7-49753f22"
                       >

                        <div @click.outside="showDeleteModal = false" x-transition:enter="transition ease-out duration-200"
                            x-transition:enter-start="opacity-0 scale-95 translate-y-4"
                            x-transition:enter-end="opacity-100 scale-100 translate-y-0"
                            class="w-full max-w-md rounded-2xl shadow-2xl overflow-hidden rbs7-b2d3daea"
                           >

                            <!-- Modal Header -->
                            <div class="flex items-center justify-between px-5 py-4"
                                :style="deleteType === 'hard' ? 'background: color-mix(in srgb, var(--danger) 8%, transparent); border-bottom: 1px solid color-mix(in srgb, var(--danger) 20%, transparent)' : 'background: color-mix(in srgb, var(--warning) 8%, transparent); border-bottom: 1px solid color-mix(in srgb, var(--warning) 20%, transparent)'">
                                <div class="flex items-center gap-3">
                                    <div class="w-10 h-10 rounded-xl flex items-center justify-center"
                                        :style="deleteType === 'hard' ? 'background: color-mix(in srgb, var(--danger) 15%, transparent); color: var(--danger)' : 'background: color-mix(in srgb, var(--warning) 15%, transparent); color: var(--warning)'">
                                        <i :class="deleteType === 'hard' ? 'fas fa-skull-crossbones' : 'fas fa-eye-slash'"
                                            class="text-lg"></i>
                                    </div>
                                    <div>
                                        <h3 class="font-semibold text-sm rbs7-7bb0102d"
                                            x-text="deleteType === 'hard' ? '<?= $p('mod_hard_delete_title') ?? 'Permanently Delete' ?>' : '<?= $p('mod_soft_delete_title') ?? 'Soft Delete' ?>'">
                                        </h3>
                                        <p class="text-xs rbs7-8c2f1735"
                                            x-text="deleteType === 'hard' ? '<?= $p('mod_hard_delete_desc') ?? 'This action cannot be undone!' ?>' : '<?= $p('mod_soft_delete_desc') ?? 'The topic will be hidden from listings and can be restored.' ?>'">
                                        </p>
                                    </div>
                                </div>
                                <button @click="showDeleteModal = false"
                                    class="w-8 h-8 rounded-lg flex items-center justify-center transition-colors rbs7-8c2f1735"
                                    onmouseover="this.style.background='var(--muted)'"
                                    onmouseout="this.style.background='transparent'">
                                    <i class="fas fa-times"></i>
                                </button>
                            </div>

                            <!-- Modal Body -->
                            <div class="px-5 py-4 space-y-4">
                                <!-- Delete Reason -->
                                <div>
                                    <label class="block text-xs font-medium mb-1.5 rbs7-7bb0102d">
                                        <i class="fas fa-pencil mr-1 rbs7-8c2f1735"></i>
                                        <?= $p('mod_delete_reason') ?? 'Delete Reason' ?>
                                    </label>
                                    <textarea x-model="deleteReason"
                                        class="w-full rounded-lg px-3 py-2.5 text-sm transition-all rbs7-1193cd01"
                                       
                                        onfocus="this.style.borderColor='var(--primary)'; this.style.boxShadow='0 0 0 3px color-mix(in srgb, var(--primary) 15%, transparent)'"
                                        onblur="this.style.borderColor='var(--border)'; this.style.boxShadow='none'"
                                        placeholder="<?= $p('mod_delete_reason_placeholder') ?? 'Optional — specify the reason for deletion...' ?>"></textarea>
                                </div>

                                <!-- Hard Delete Confirmation -->
                                <template x-if="deleteType === 'hard'">
                                    <div class="rounded-lg p-3 rbs7-a8615017"
                                       >
                                        <p class="text-xs mb-2 rbs7-a7ceb264">
                                            <i class="fas fa-exclamation-triangle mr-1"></i>
                                            <?= $p('mod_hard_delete_warning') ?? 'Are you sure you want to permanently delete this topic? This action cannot be undone.' ?>
                                        </p>
                                        <label class="block text-xs font-medium mb-1 rbs7-7bb0102d">
                                            <?= $p('mod_hard_delete_confirm_label') ?? 'Type "DELETE" to confirm:' ?>
                                        </label>
                                        <input type="text" x-model="confirmText" class="w-full rounded-lg px-3 py-2 text-sm rbs7-9aa94ed9"
                                           
                                            placeholder="DELETE">
                                    </div>
                                </template>
                            </div>

                            <!-- Modal Footer -->
                            <div class="flex items-center justify-end gap-2 px-5 py-3.5 rbs7-46ef6209"
                               >
                                <button @click="showDeleteModal = false" class="btn btn-sm rbs7-b79cdc33"
                                   >
                                    <?= $p('cancel') ?? 'Cancel' ?>
                                </button>

                                <!-- Soft Delete Submit -->
                                <template x-if="deleteType === 'soft'">
                                    <form method="POST"
                                        action="/threads/<?= $e($thread['slug'] ?? '') ?>.<?= $e($thread['id'] ?? '') ?>/delete"
                                        class="inline">
                                        <input type="hidden" name="_csrf_token"
                                            value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                        <input type="hidden" name="reason" :value="deleteReason">
                                        <button type="submit" class="btn btn-sm rbs7-4ad5e9e1"
                                           >
                                            <i class="fas fa-eye-slash mr-1"></i>
                                            <?= $p('mod_soft_delete_btn') ?? 'Soft Delete' ?>
                                        </button>
                                    </form>
                                </template>

                                <!-- Hard Delete Submit -->
                                <template x-if="deleteType === 'hard'">
                                    <form method="POST"
                                        action="/threads/<?= $e($thread['slug'] ?? '') ?>.<?= $e($thread['id'] ?? '') ?>/hard-delete"
                                        class="inline">
                                        <input type="hidden" name="_csrf_token"
                                            value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                        <input type="hidden" name="reason" :value="deleteReason">
                                        <button type="submit" :disabled="confirmText !== 'DELETE'"
                                            class="btn btn-sm transition-opacity"
                                            :style="confirmText === 'DELETE' ? 'background: var(--danger); color: white; font-size: 0.8rem;' : 'background: var(--muted); color: var(--muted-foreground); font-size: 0.8rem; cursor: not-allowed; opacity: 0.5;'">
                                            <i class="fas fa-skull-crossbones mr-1"></i>
                                            <?= $p('mod_hard_delete_btn') ?? 'Permanently Delete' ?>
                                        </button>
                                    </form>
                                </template>
                            </div>
                        </div>
                    </div>
                <?php endif; ?>
            <?php endif; ?>

            <!-- Thread Status Badges -->
            <?php if (!empty($thread['is_sticky'])): ?>
                <span class="btn btn-sm rbs7-7dc4f469"
                   >
                    <i class="fas fa-thumbtack mr-1"></i>
                    <?= $p('thread_sticky') ?>
                </span>
            <?php endif; ?>
            <?php if (!empty($thread['is_locked'])): ?>
                <span class="btn btn-sm rbs7-2e565e4a"
                   >
                    <i class="fas fa-lock mr-1"></i>
                    <?= $p('thread_locked') ?>
                </span>
            <?php endif; ?>
        </div>

        <!-- Right: Bookmark + Rating -->
        <div class="flex items-center gap-3">
            <!-- Thread Bookmark -->
            <?php if (!empty($currentUser)): ?>
                <div x-data="bookmark('thread', <?= $e($thread['id'] ?? 0) ?>)">
                    <button @click="toggle()" class="btn btn-sm btn-ghost btn-icon transition-all"
                        :style="bookmarked ? 'color: #f59e0b; background: color-mix(in srgb, #f59e0b 15%, transparent); border-radius: 6px;' : 'color: var(--muted-foreground);'"
                        :title="bookmarked ? '<?= $p('post_remove_bookmark') ?>' : '<?= $p('thread_bookmark') ?>'">
                        <i class="fas fa-bookmark text-sm"></i>
                    </button>
                </div>
            <?php endif; ?>

            <!-- Thread Rating -->
            <?php if (($options['enable_thread_rating'] ?? '1') === '1'): ?>
                <div x-data="{
                    rating: <?= (int) ($thread['avg_rating'] ?? 0) ?>,
                    userRating: <?= (int) ($thread['user_rating'] ?? 0) ?>,
                    hoverRating: 0,
                    loading: false,
                    async rate(stars) {
                        <?php if (empty($currentUser)): ?>return;<?php endif; ?>
                        if (this.loading) return;
                        this.loading = true;
                        this.userRating = stars;
                        try {
                            const csrf = document.querySelector('meta[name=&quot;csrf-token&quot;]')?.content || '';
                            const res = await fetch('/threads/<?= $e($thread['id'] ?? 0) ?>/rate', {
                                method: 'POST',
                                headers: { 'Content-Type': 'application/x-www-form-urlencoded', 'X-Requested-With': 'XMLHttpRequest', 'X-CSRF-TOKEN': csrf },
                                body: 'rating=' + stars
                            });
                            if (res.ok) {
                                const d = await res.json();
                                this.rating = d.avg_rating ?? stars;
                            }
                        } catch(e) {}
                        finally { this.loading = false; }
                    }
                 }" class="flex items-center gap-0.5">
                    <template x-for="star in [1,2,3,4,5]" :key="star">
                        <button @click="rate(star)" @mouseenter="hoverRating = star" @mouseleave="hoverRating = 0"
                            class="text-sm transition-colors p-0 border-0 bg-transparent cursor-pointer" :style="(hoverRating >= star || (hoverRating === 0 && (userRating >= star || rating >= star)))
                                ? 'color: #f59e0b;' : 'color: var(--muted-foreground); opacity: 0.4;'" <?php if (empty($currentUser)): ?>disabled title="<?= $p('thread_login_to_rate') ?>" <?php endif; ?>>
                            <i class="fas fa-star"></i>
                        </button>
                    </template>
                    <?php if (($thread['rating_count'] ?? 0) > 0): ?>
                        <span class="text-xs ml-1 rbs7-8c2f1735">
                            (
                            <?= $e($thread['rating_count'] ?? 0) ?>)
                        </span>
                    <?php endif; ?>
                </div>
            <?php endif; /* enable_thread_rating */ ?>
        </div>
    </div>

    <?php if (!empty($isPollThread) && !empty($pollData)): ?>
        <!-- ═══ ENHANCED POLL CARD WIDGET ═══ -->
        <style>
            .poll-color-0 {
                --pc: #6366f1;
            }

            .poll-color-1 {
                --pc: #f43f5e;
            }

            .poll-color-2 {
                --pc: #10b981;
            }

            .poll-color-3 {
                --pc: #f59e0b;
            }

            .poll-color-4 {
                --pc: #8b5cf6;
            }

            .poll-color-5 {
                --pc: #06b6d4;
            }

            .poll-color-6 {
                --pc: #ec4899;
            }

            .poll-color-7 {
                --pc: #84cc16;
            }

            .poll-color-8 {
                --pc: #ef4444;
            }

            .poll-color-9 {
                --pc: #14b8a6;
            }

            .poll-bar-fill {
                transition: width 0.8s cubic-bezier(0.22, 1, 0.36, 1);
            }

            .poll-donut {
                width: 80px;
                height: 80px;
                border-radius: 50%;
                position: relative;
            }

            .poll-donut-hole {
                width: 50px;
                height: 50px;
                border-radius: 50%;
                background: var(--surface);
                position: absolute;
                top: 15px;
                left: 15px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 0.7rem;
                font-weight: 700;
                color: var(--muted-foreground);
            }

            .poll-voters-modal {
                position: fixed;
                inset: 0;
                z-index: 999;
                display: flex;
                align-items: center;
                justify-content: center;
            }

            .poll-voters-backdrop {
                position: absolute;
                inset: 0;
                background: rgba(0, 0, 0, 0.5);
            }

            .poll-voters-content {
                position: relative;
                background: var(--surface);
                border-radius: 1rem;
                max-width: 460px;
                width: 90vw;
                max-height: 70vh;
                overflow-y: auto;
                border: 1px solid var(--border);
                box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
            }
        </style>

        <div class="rounded-xl overflow-hidden mb-4 rbs7-b2d3daea"
            x-data="pollWidget(<?= $e($pollData['poll']['poll_id'] ?? 0) ?>, <?= htmlspecialchars(json_encode($pollData), ENT_QUOTES, 'UTF-8') ?>)">

            <!-- Poll Header -->
            <div class="px-5 py-4 flex items-center gap-3 rbs7-3b46e3fe"
               >
                <div class="flex items-center justify-center rounded-lg rbs7-5cfce7ff"
                   >
                    <i class="fas fa-chart-bar text-lg rbs7-035cc887"></i>
                </div>
                <div class="flex-1">
                    <!-- Question (view mode) -->
                    <template x-if="!editMode">
                        <h3 class="font-bold text-base rbs7-7bb0102d" x-text="pollData.poll.question">
                        </h3>
                    </template>
                    <!-- Question (edit mode) -->
                    <template x-if="editMode">
                        <input type="text" x-model="editQuestion" class="w-full px-3 py-1 rounded-lg text-sm font-bold rbs7-c8793664"
                           >
                    </template>
                    <div class="flex items-center gap-3 text-xs mt-0.5 rbs7-8c2f1735">
                        <span><i class="fas fa-users mr-1"></i> <span x-text="totalVoters"></span> votes</span>
                        <template x-if="pollData.poll.max_votes > 1">
                            <span><i class="fas fa-check-double mr-1"></i> Max <span
                                    x-text="pollData.poll.max_votes"></span> choices</span>
                        </template>
                        <template x-if="isClosed">
                            <span class="font-semibold rbs7-a7ceb264"><i class="fas fa-lock mr-1"></i>
                                Closed</span>
                        </template>
                        <!-- Countdown -->
                        <template x-if="!isClosed && pollData.poll.close_date > 0">
                            <span><i class="fas fa-hourglass-half mr-1"></i> <span x-text="countdown"></span></span>
                        </template>
                    </div>
                </div>
                <div class="flex items-center gap-2">
                    <?php if (!empty($pollData['poll']['is_public'])): ?>
                        <span class="text-[0.6rem] font-semibold px-2 py-0.5 rounded-full rbs7-30578d46"
                           >
                            Public
                        </span>
                    <?php endif; ?>
                    <!-- Share Button -->
                    <button @click="copyShareLink()" class="p-1.5 rounded-lg transition-colors rbs7-8c2f1735"
                        @mouseenter="$el.style.color='var(--primary)'"
                        @mouseleave="$el.style.color='var(--muted-foreground)'" title="<?= $p('poll_share') ?>">
                        <i :class="shareIcon"></i>
                    </button>
                    <!-- Edit Toggle (owner/admin) -->
                    <?php if (isset($currentUser) && $currentUser): ?>
                        <button @click="toggleEdit()" class="p-1.5 rounded-lg transition-colors rbs7-8c2f1735"
                            @mouseenter="$el.style.color='var(--primary)'"
                            @mouseleave="$el.style.color='var(--muted-foreground)'" title="<?= $p('poll_edit') ?>">
                            <i :class="editMode ? 'fas fa-times' : 'fas fa-pencil-alt'" class="text-xs"></i>
                        </button>
                        <button @click="deletePoll()" class="p-1.5 rounded-lg transition-colors rbs7-8c2f1735"
                            @mouseenter="$el.style.color='var(--danger)'"
                            @mouseleave="$el.style.color='var(--muted-foreground)'" title="<?= $p('poll_delete') ?>">
                            <i class="fas fa-trash-alt text-xs"></i>
                        </button>
                    <?php endif; ?>
                </div>
            </div>

            <!-- Poll Body: Chart + Options -->
            <div class="flex gap-4 px-5 py-4">
                <!-- Donut Chart (only when results visible) -->
                <template x-if="showResults && responses.length > 0 && totalVoters > 0">
                    <div class="shrink-0 flex flex-col items-center gap-1">
                        <div class="poll-donut" :style="'background: conic-gradient(' + donutGradient + ')'">
                            <div class="poll-donut-hole" x-text="totalVoters + ' votes'"></div>
                        </div>
                    </div>
                </template>

                <!-- Options List -->
                <div class="flex-1 space-y-2">
                    <template x-for="(resp, index) in responses" :key="resp.poll_response_id">
                        <div :class="'poll-color-' + (index % 10)">
                            <!-- Voting Mode -->
                            <template x-if="canVote && !editMode">
                                <label class="flex items-center gap-3 px-4 py-3 rounded-lg cursor-pointer transition-all"
                                    :style="isSelected(resp.poll_response_id)
                                       ? 'background: color-mix(in srgb, var(--pc) 10%, transparent); border: 1.5px solid var(--pc);'
                                       : 'background: color-mix(in srgb, var(--foreground) 3%, transparent); border: 1.5px solid transparent;'"
                                    @click="toggleSelection(resp.poll_response_id)">
                                    <div class="shrink-0 w-5 h-5 rounded-md flex items-center justify-center transition-all"
                                        :style="isSelected(resp.poll_response_id)
                                         ? 'background: var(--pc); color: white;'
                                         : 'border: 2px solid var(--border);'">
                                        <template x-if="isSelected(resp.poll_response_id)">
                                            <i class="fas fa-check text-xs"></i>
                                        </template>
                                    </div>
                                    <span class="flex-1 text-sm font-medium rbs7-7bb0102d" x-text="resp.response_text"
                                       ></span>
                                </label>
                                <!-- Other: custom text input -->
                                <template x-if="resp.is_other && isSelected(resp.poll_response_id)">
                                    <div class="mt-1 ml-12">
                                        <input type="text" x-model="customText" placeholder="<?= $p('poll_type_answer') ?>"
                                            class="w-full px-3 py-2 rounded-lg text-sm rbs7-c8793664"
                                           >
                                    </div>
                                </template>
                            </template>

                            <!-- Results Mode -->
                            <template x-if="showResults && !canVote && !editMode">
                                <div class="px-4 py-3 rounded-lg relative overflow-hidden rbs7-44315844"
                                   >
                                    <div class="absolute inset-y-0 left-0 rounded-lg poll-bar-fill"
                                        :style="'width: ' + resp.percentage + '%; background: color-mix(in srgb, var(--pc) ' + (resp.user_voted ? '20' : '10') + '%, transparent); border-right: 2px solid ' + (resp.user_voted ? 'var(--pc)' : 'transparent')">
                                    </div>
                                    <div class="relative flex items-center gap-3">
                                        <template x-if="resp.user_voted">
                                            <i class="fas fa-check-circle text-xs" :style="'color: var(--pc);'"></i>
                                        </template>
                                        <span class="flex-1 text-sm font-medium rbs7-7bb0102d" x-text="resp.response_text"
                                           ></span>
                                        <div class="flex items-center gap-2 text-xs tabular-nums">
                                            <span class="font-bold" x-text="resp.percentage + '%'"
                                                :style="resp.user_voted ? 'color: var(--pc);' : 'color: var(--muted-foreground);'"></span>
                                            <span class="rbs7-8c2f1735">(<span
                                                    x-text="resp.vote_count"></span>)</span>
                                        </div>
                                    </div>
                                </div>
                                <!-- Other: show custom texts -->
                                <template x-if="resp.is_other && otherTexts[resp.poll_response_id]">
                                    <div class="mt-1 ml-4 space-y-1">
                                        <template x-for="ot in otherTexts[resp.poll_response_id]" :key="ot.text">
                                            <div class="flex items-center gap-2 text-xs px-3 py-1.5 rounded-lg rbs7-0199fa6b"
                                               >
                                                <span class="font-medium rbs7-035cc887"
                                                    x-text="ot.username"></span>
                                                <span class="rbs7-8c2f1735">—</span>
                                                <span class="rbs7-7bb0102d" x-text="ot.text"></span>
                                            </div>
                                        </template>
                                    </div>
                                </template>
                            </template>

                            <!-- Hidden Results Mode (not voted + results hidden) -->
                            <template x-if="!showResults && !canVote && !editMode">
                                <div class="px-4 py-3 rounded-lg rbs7-44315844"
                                   >
                                    <span class="text-sm font-medium rbs7-7bb0102d" x-text="resp.response_text"
                                       ></span>
                                </div>
                            </template>

                            <!-- Edit Mode -->
                            <template x-if="editMode">
                                <div class="flex items-center gap-2 px-2 py-1.5">
                                    <div class="relative flex-1" x-data="{ showEmoji: false }">
                                        <input type="text" :value="resp.response_text"
                                            @input="editResponses[resp.poll_response_id] = $event.target.value"
                                            class="w-full px-3 py-2 rounded-lg text-sm rbs7-e81c90b7"
                                           >
                                        <button type="button" @click.stop="showEmoji = !showEmoji"
                                            class="absolute right-2 top-1/2 -translate-y-1/2 text-sm opacity-50 hover:opacity-100 transition-opacity rbs7-a8fb4539"
                                           >
                                            😊
                                        </button>
                                        <div x-show="showEmoji" @click.outside="showEmoji = false" x-transition
                                            class="absolute right-0 top-full mt-1 z-50 rounded-lg p-2 grid grid-cols-8 gap-1 rbs7-ea6c7b32"
                                           >
                                            <?php
                                            $editEmojis = ['👍', '👎', '❤️', '🔥', '⭐', '🎉', '😂', '😢', '😡', '🤔', '💯', '🚀', '✅', '❌', '📊', '🎯', '💡', '⚡', '🏆', '🎨', '🎵', '📌', '🔔', '🌟', '💰', '🎁', '🗳️', '📢', '🌍', '🎭', '🤝', '💪'];
                                            foreach ($editEmojis as $ej): ?>
                                                <button type="button"
                                                    @click="let cur = editResponses[resp.poll_response_id] || resp.response_text; editResponses[resp.poll_response_id] = cur + '<?= $ej ?>'; $el.closest('.relative').querySelector('input').value = editResponses[resp.poll_response_id]; showEmoji = false"
                                                    class="text-lg hover:scale-125 transition-transform cursor-pointer text-center p-1 rounded rbs7-7f4c9041"
                                                   
                                                    onmouseover="this.style.background='var(--muted)'"
                                                    onmouseout="this.style.background='none'">
                                                    <?= $ej ?>
                                                </button>
                                            <?php endforeach; ?>
                                        </div>
                                    </div>
                                    <button @click="markDeleteResponse(resp.poll_response_id)" class="p-1.5 rounded text-xs rbs7-a7ceb264"
                                        title="<?= $p('poll_remove_option') ?>">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </div>
                            </template>
                        </div>
                    </template>

                    <!-- Add new option (edit mode) -->
                    <template x-if="editMode">
                        <div class="flex items-center gap-2 px-2 pt-1">
                            <input type="text" x-model="newOptionText" placeholder="<?= $p('poll_add_option') ?>"
                                class="flex-1 px-3 py-2 rounded-lg text-sm rbs7-c8793664"
                               >
                            <button @click="addNewOption()" class="btn btn-sm btn-primary"
                                :disabled="!newOptionText.trim()">
                                <i class="fas fa-plus mr-1"></i> <?= $p('poll_add') ?>
                            </button>
                        </div>
                    </template>
                </div>
            </div>

            <!-- Poll Actions -->
            <div class="px-5 py-3 flex items-center justify-between rbs7-accfabec">
                <div class="flex items-center gap-2">
                    <?php if (isset($currentUser) && $currentUser): ?>
                        <!-- Vote / Change Vote -->
                        <template x-if="canVote && !isClosed && !editMode">
                            <button @click="submitVote()" class="btn btn-sm btn-primary"
                                :disabled="selectedIds.length === 0 || submitting">
                                <i class="fas fa-vote-yea mr-1"></i>
                                <span x-text="submitting ? 'Voting...' : (hasVoted ? 'Change Vote' : 'Vote')"></span>
                            </button>
                        </template>
                        <!-- Remove Vote -->
                        <template x-if="hasVoted && canChangeVote && !isClosed && !editMode">
                            <button @click="removeVote()" class="btn btn-sm btn-ghost" :disabled="submitting">
                                <i class="fas fa-times mr-1"></i> Remove Vote
                            </button>
                        </template>
                        <!-- Save Edit -->
                        <template x-if="editMode">
                            <div class="flex gap-2">
                                <button @click="saveEdit()" class="btn btn-sm btn-primary" :disabled="submitting">
                                    <i class="fas fa-save mr-1"></i> Save Changes
                                </button>
                                <button @click="toggleEdit()" class="btn btn-sm btn-ghost">
                                    <?= $p('system_cancel') ?>
                                </button>
                            </div>
                        </template>
                    <?php else: ?>
                        <span class="text-xs italic rbs7-8c2f1735">
                            <i class="fas fa-sign-in-alt mr-1"></i> Log in to vote
                        </span>
                    <?php endif; ?>
                    <!-- View Voters (public polls) -->
                    <?php if (!empty($pollData['poll']['is_public'])): ?>
                        <template x-if="totalVoters > 0 && !editMode">
                            <button @click="showVoters()" class="btn btn-sm btn-ghost text-xs">
                                <i class="fas fa-eye mr-1"></i> View Voters
                            </button>
                        </template>
                    <?php endif; ?>
                </div>
                <div class="text-xs rbs7-8c2f1735">
                    <template x-if="!isClosed && pollData.poll.close_date > 0">
                        <span><i class="fas fa-clock mr-1"></i> <span x-text="countdown"></span></span>
                    </template>
                </div>
            </div>

            <!-- Message Banner -->
            <template x-if="message">
                <div class="px-5 py-2 text-sm"
                    :style="messageType === 'success' ? 'background: color-mix(in srgb, var(--success, #16a34a) 8%, transparent); color: var(--success, #16a34a);' : 'background: color-mix(in srgb, var(--danger) 8%, transparent); color: var(--danger);'">
                    <i :class="messageType === 'success' ? 'fas fa-check-circle' : 'fas fa-exclamation-circle'"
                        class="mr-1"></i>
                    <span x-text="message"></span>
                </div>
            </template>

            <!-- Voters Modal -->
            <template x-if="votersVisible">
                <div class="poll-voters-modal" @keydown.escape.window="votersVisible = false">
                    <div class="poll-voters-backdrop" @click="votersVisible = false"></div>
                    <div class="poll-voters-content p-5">
                        <div class="flex items-center justify-between mb-4">
                            <h3 class="font-bold text-base rbs7-7bb0102d">
                                <i class="fas fa-users mr-2 rbs7-035cc887"></i> Poll Voters
                            </h3>
                            <button @click="votersVisible = false" class="p-1.5 rounded-lg rbs7-8c2f1735"
                               >
                                <i class="fas fa-times"></i>
                            </button>
                        </div>
                        <template x-if="votersLoading">
                            <div class="text-center py-6 text-sm rbs7-8c2f1735">
                                <i class="fas fa-spinner fa-spin mr-1"></i> Loading voters...
                            </div>
                        </template>
                        <template x-if="!votersLoading">
                            <div class="space-y-3">
                                <template x-for="(resp, idx) in responses" :key="'v-'+resp.poll_response_id">
                                    <div class="rounded-lg p-3 rbs7-44315844" :class="'poll-color-' + (idx % 10)"
                                       >
                                        <div class="font-semibold text-sm mb-1.5 flex items-center gap-2 rbs7-7bb0102d"
                                           >
                                            <span class="w-2 h-2 rounded-full" :style="'background: var(--pc);'"></span>
                                            <span x-text="resp.response_text"></span>
                                            <span class="text-xs rbs7-8c2f1735"
                                                x-text="'(' + (votersData[resp.poll_response_id]?.length || 0) + ')'"></span>
                                        </div>
                                        <div class="flex flex-wrap gap-1.5 pl-4">
                                            <template x-for="voter in (votersData[resp.poll_response_id] || [])"
                                                :key="voter.user_id">
                                                <a :href="'/profile/' + voter.username.toLowerCase() + '.' + voter.user_id"
                                                    class="text-xs px-2 py-0.5 rounded-full transition-colors rbs7-0ebc510e"
                                                   
                                                    x-text="voter.username"></a>
                                            </template>
                                            <template x-if="!(votersData[resp.poll_response_id]?.length)">
                                                <span class="text-xs italic rbs7-8c2f1735">No
                                                    votes</span>
                                            </template>
                                        </div>
                                    </div>
                                </template>
                            </div>
                        </template>
                    </div>
                </div>
            </template>
        </div>

        <script>        function pollWidget(pollId, initialData) { const COLORS = ['#6366f1', '#f43f5e', '#10b981', '#f59e0b', '#8b5cf6', '#06b6d4', '#ec4899', '#84cc16', '#ef4444', '#14b8a6']; return { pollId, pollData: initialData, responses: initialData.responses || [], hasVoted: initialData.has_voted || false, canChangeVote: !!initialData.poll?.change_vote, viewResultsUnvoted: initialData.poll?.view_results_unvoted !== undefined ? !!initialData.poll.view_results_unvoted : true, isClosed: initialData.poll?.close_date ? (initialData.poll.close_date > 0 && initialData.poll.close_date * 1000 < Date.now()) : false, selectedIds: initialData.has_voted ? initialData.responses.filter(r => r.user_voted).map(r => r.poll_response_id) : [], submitting: false, message: '', messageType: 'success', maxVotes: initialData.poll?.max_votes || 1, countdown: '', countdownInterval: null, votersVisible: false, votersLoading: false, votersData: {}, editMode: false, editQuestion: initialData.poll?.question || '', editResponses: {}, deleteResponseIds: [], newOptions: [], newOptionText: '', shareIcon: 'fas fa-share-alt text-xs', customText: '', otherTexts: initialData.other_texts || {}, init() { if (this.pollData.poll.close_date > 0 && !this.isClosed) { this.updateCountdown(); this.countdownInterval = setInterval(() => this.updateCountdown(), 1000); } }, destroy() { if (this.countdownInterval) clearInterval(this.countdownInterval); }, get totalVoters() { return this.pollData.poll?.voter_count || 0; }, get canVote() { return (!this.hasVoted || this.canChangeVote) && !this.isClosed; }, get showResults() { if (this.hasVoted || this.isClosed) return true; return this.viewResultsUnvoted; }, get donutGradient() { if (this.totalVoters === 0) return 'var(--border) 0deg 360deg'; let deg = 0; const parts = []; this.responses.forEach((r, i) => { const angle = (r.percentage / 100) * 360; parts.push(`${COLORS[i % 10]} ${deg}deg ${deg + angle}deg`); deg += angle; }); if (deg < 360) parts.push(`var(--border) ${deg}deg 360deg`); return parts.join(', '); }, updateCountdown() { const diff = (this.pollData.poll.close_date * 1000) - Date.now(); if (diff <= 0) { this.countdown = 'Closed'; this.isClosed = true; clearInterval(this.countdownInterval); return; } const d = Math.floor(diff / 86400000), h = Math.floor((diff % 86400000) / 3600000), m = Math.floor((diff % 3600000) / 60000), s = Math.floor((diff % 60000) / 1000); this.countdown = d > 0 ? `${d}d ${h}h ${m}m` : h > 0 ? `${h}h ${m}m ${s}s` : `${m}m ${s}s`; }, isSelected(id) { return this.selectedIds.includes(id); }, toggleSelection(id) { if (this.isClosed) return; const idx = this.selectedIds.indexOf(id); if (idx > -1) { this.selectedIds.splice(idx, 1); } else { this.maxVotes === 1 ? this.selectedIds = [id] : this.selectedIds.length < this.maxVotes && this.selectedIds.push(id); } }, _csrf() { return document.querySelector('meta[name="csrf-token"]')?.content || document.querySelector('input[name="_csrf_token"]')?.value || ''; }, async submitVote() { if (!this.selectedIds.length || this.submitting) return; this.submitting = true; this.message = ''; try { const fd = new FormData(); this.selectedIds.forEach(id => fd.append('responses[]', id)); if (this.customText) fd.append('custom_text', this.customText); fd.append('_csrf_token', this._csrf()); const res = await fetch(`/polls/${this.pollId}/vote`, { method: 'POST', body: fd, credentials: 'same-origin' }); const data = await res.json(); if (data.success && data.poll_data) { this.pollData = data.poll_data; this.responses = data.poll_data.responses; this.hasVoted = true; this.selectedIds = data.poll_data.responses.filter(r => r.user_voted).map(r => r.poll_response_id); this.message = 'Vote recorded!'; this.messageType = 'success'; } else { this.message = data.errors?.poll || data.errors?.responses || 'Failed to vote.'; this.messageType = 'error'; } } catch (e) { this.message = 'Network error.'; this.messageType = 'error'; } this.submitting = false; setTimeout(() => this.message = '', 4000); }, async removeVote() { if (this.submitting) return; this.submitting = true; this.message = ''; try { const fd = new FormData(); fd.append('_csrf_token', this._csrf()); const res = await fetch(`/polls/${this.pollId}/remove-vote`, { method: 'POST', body: fd, credentials: 'same-origin' }); const data = await res.json(); if (data.success) { this.hasVoted = false; this.selectedIds = []; this.message = 'Vote removed!'; this.messageType = 'success'; setTimeout(() => location.reload(), 800); } else { this.message = data.errors?.poll || 'Failed.'; this.messageType = 'error'; } } catch (e) { this.message = 'Network error.'; this.messageType = 'error'; } this.submitting = false; setTimeout(() => this.message = '', 4000); }, async showVoters() { this.votersVisible = true; this.votersLoading = true; try { const res = await fetch(`/polls/${this.pollId}/voters`, { credentials: 'same-origin' }); const data = await res.json(); if (data.success) this.votersData = data.voters; } catch (e) { console.error(e); } this.votersLoading = false; }, copyShareLink() { const url = location.href.split('#')[0] + '#poll'; navigator.clipboard.writeText(url).then(() => { this.shareIcon = 'fas fa-check text-xs'; setTimeout(() => this.shareIcon = 'fas fa-share-alt text-xs', 2000); }); }, toggleEdit() { this.editMode = !this.editMode; if (this.editMode) { this.editQuestion = this.pollData.poll.question; this.editResponses = {}; this.deleteResponseIds = []; this.newOptions = []; this.newOptionText = ''; } }, markDeleteResponse(id) { this.deleteResponseIds.push(id); this.responses = this.responses.filter(r => r.poll_response_id !== id); }, addNewOption() { if (!this.newOptionText.trim()) return; this.newOptions.push(this.newOptionText.trim()); this.responses.push({ poll_response_id: -Date.now(), response_text: this.newOptionText.trim(), vote_count: 0, percentage: 0, user_voted: false }); this.newOptionText = ''; }, async saveEdit() { this.submitting = true; try { const fd = new FormData(); fd.append('_csrf_token', this._csrf()); fd.append('question', this.editQuestion); for (const [rid, text] of Object.entries(this.editResponses)) fd.append(`responses[${rid}]`, text); this.deleteResponseIds.forEach(id => fd.append('delete_responses[]', id)); this.newOptions.forEach(t => fd.append('new_responses[]', t)); const res = await fetch(`/polls/${this.pollId}/edit`, { method: 'POST', body: fd, credentials: 'same-origin' }); const data = await res.json(); if (data.success) { this.message = 'Poll updated!'; this.messageType = 'success'; this.editMode = false; setTimeout(() => location.reload(), 800); } else { this.message = data.error || 'Failed to update.'; this.messageType = 'error'; } } catch (e) { this.message = 'Network error.'; this.messageType = 'error'; } this.submitting = false; setTimeout(() => this.message = '', 4000); }, async deletePoll() { if (!confirm('<?= $p('poll_delete_confirm') ?>')) return; this.submitting = true; try { const fd = new FormData(); fd.append('_csrf_token', this._csrf()); const res = await fetch(`/polls/${this.pollId}/delete`, { method: 'POST', body: fd, credentials: 'same-origin' }); const data = await res.json(); if (data.success) { this.message = '<?= $p('poll_deleted_success') ?>'; this.messageType = 'success'; setTimeout(() => location.reload(), 800); } else { this.message = data.error || 'Failed to delete poll.'; this.messageType = 'error'; } } catch (e) { this.message = 'Network error.'; this.messageType = 'error'; } this.submitting = false; setTimeout(() => this.message = '', 4000); } }; }
        </script>
    <?php endif; ?>

    <!-- Posts -->
    <rax:if is="isset($posts) && count($posts) > 0">

        <?php
        // Helper: check if a custom fields group has any non-empty values to display
        $hasDisplayableValues = function (array $fieldsData): bool {
            foreach ($fieldsData as $data) {
                $v = $data['value'] ?? null;
                if ($v !== null && $v !== '' && !(is_array($v) && empty($v))) {
                    return true;
                }
            }
            return false;
        };
        ?>

        <?php if (!empty($threadCustomFields['before']) && $hasDisplayableValues($threadCustomFields['before'])): ?>
            <div class="rounded-xl overflow-hidden mb-3 rbs7-b2d3daea"
               >
                <div class="px-5 py-3">
                    <?php
                    $customFieldsData = $threadCustomFields['before'];
                    $customFieldLayout = 'stacked';
                    include $__projectRoot . '/templates/partials/custom_fields_display.php';
                    ?>
                </div>
            </div>
        <?php endif; ?>

        <!-- ═══════════ Thread State Banners ═══════════ -->
        <?php
        $__threadState = $thread['discussion_state'] ?? 'visible';
        $__isThreadMod = !empty($isModerator);
        ?>
        <?php if ($__isThreadMod && $__threadState === 'moderated'): ?>
            <div class="state-banner state-banner--moderated mb-3">
                <i class="fas fa-shield-alt"></i>
                <span>
                    <?= $p('thread_state_moderated') ?>
                </span>
            </div>
        <?php endif; ?>
        <?php if ($__isThreadMod && $__threadState === 'deleted'): ?>
            <div class="state-banner state-banner--deleted mb-3">
                <i class="fas fa-trash-alt"></i>
                <span>
                    <?= $p('thread_state_deleted') ?>
                </span>
                <?php if (!empty($thread['deletion_reason'])): ?>
                    <span class="rbs7-fd422eee">—
                        <?= $e($thread['deletion_reason']) ?>
                    </span>
                <?php endif; ?>
            </div>
        <?php endif; ?>
        <?php if (!empty($thread['is_locked'])): ?>
            <div class="state-banner state-banner--locked mb-3">
                <i class="fas fa-lock"></i>
                <span>
                    <?= $p('thread_state_locked') ?>
                </span>
            </div>
        <?php endif; ?>
        <rax:hook name="thread_view_state_banners_after" />

        <div class="space-y-3">
            <rax:hook name="thread_view_above_posts" />
            <rax:foreach loop="$posts as $idx => $post">

                <?php
                $__postState = $post['message_state'] ?? 'visible';
                $__postStateClass = '';
                if ($__postState === 'moderated')
                    $__postStateClass = 'post-moderated';
                elseif ($__postState === 'deleted')
                    $__postStateClass = 'post-deleted';
                ?>
                <div class="rounded-xl overflow-hidden transition-colors <?= $__postStateClass ?>"
                    id="post-<?= $e($post['id'] ?? $idx) ?>"
                    style="background: var(--surface); border: 1px solid <?= (!empty($isQuestionThread) && !empty($post['is_accepted_answer'])) ? 'var(--success, #16a34a)' : 'var(--border)' ?>; <?= (!empty($isQuestionThread) && !empty($post['is_accepted_answer'])) ? 'box-shadow: 0 0 0 1px var(--success, #16a34a), 0 2px 12px color-mix(in srgb, var(--success, #16a34a) 10%, transparent);' : '' ?>"
                    onmouseover="this.style.borderColor='<?= (!empty($isQuestionThread) && !empty($post['is_accepted_answer'])) ? 'var(--success, #16a34a)' : 'color-mix(in srgb, var(--primary) 30%, transparent)' ?>'"
                    onmouseout="this.style.borderColor='<?= (!empty($isQuestionThread) && !empty($post['is_accepted_answer'])) ? 'var(--success, #16a34a)' : 'var(--border)' ?>'">

                    <?php if ($__postState === 'moderated' && $__isThreadMod): ?>
                        <!-- Moderated Post Banner -->
                        <div class="flex items-center gap-2 px-4 py-1.5 text-xs font-semibold rbs7-8cffeb0f"
                           >
                            <i class="fas fa-shield-alt"></i>
                            <?= $p('post_state_moderated') ?>
                            <span class="post-state-label post-state-label--moderated ml-auto">
                                <?= $p('mod_unapprove') ?>
                            </span>
                        </div>
                    <?php endif; ?>
                    <?php if ($__postState === 'deleted' && $__isThreadMod): ?>
                        <!-- Deleted Post Banner -->
                        <div class="flex items-center gap-2 px-4 py-1.5 text-xs font-semibold rbs7-f23b6544"
                           >
                            <i class="fas fa-trash-alt"></i>
                            <?= $p('post_state_deleted') ?>
                            <span class="post-state-label post-state-label--deleted ml-auto">
                                <?= $p('mod_delete') ?>
                            </span>
                        </div>
                    <?php endif; ?>
                    <?php if (!empty($isQuestionThread) && !empty($post['is_accepted_answer'])): ?>
                        <!-- Accepted Answer Banner -->
                        <div class="flex items-center gap-2 px-4 py-2 text-sm font-semibold rbs7-7f56da16"
                           >
                            <i class="fas fa-check-circle"></i>
                            <?= $p('question_accepted_answer') ?>
                        </div>
                    <?php endif; ?>

                    <?php if (!empty($isArticleThread) && (int) ($post['position'] ?? -1) === 0): ?>
                        <!-- ═══ ARTICLE FIRST POST: Horizontal Postbit (Full Data) ═══ -->
                        <?php
                        $bannerCol = $post['banner_color'] ?? 'var(--primary)';
                        $hasBanner = !empty($post['banner_text']);
                        $pbc = $postbitConfig ?? [];
                        ?>

                        <!-- Horizontal Author Bar -->
                        <div class="flex items-center gap-4 px-5 py-4 rbs7-8d5b0ae2"
                           >




                            <!-- Avatar -->
                            <a href="/profile/<?= $e(strtolower($post['username'] ?? 'user')) ?>.<?= $e($post['user_id'] ?? '') ?>"
                                class="block no-underline relative shrink-0">
                                <?= $__callMacro('partials/user_identity::user_avatar', [
                                    'username' => $post['username'] ?? '',
                                    'userId' => (string) ($post['user_id'] ?? 0),
                                    'avatarUrl' => $post['avatar_url'] ?? '',
                                    'extraClass' => 'w-14 h-14 ring-2',
                                    'isOnline' => !empty($post['user_is_online']) ? 'true' : 'false',
                                ], '') ?>
                            </a>

                            <!-- Author Info -->
                            <div class="flex-1 min-w-0">
                                <div class="flex items-center gap-2 flex-wrap">
                                    <a href="/profile/<?= $e(strtolower($post['username'] ?? 'user')) ?>.<?= $e($post['user_id'] ?? '') ?>"
                                        class="font-semibold text-base no-underline"
                                        style="<?= !empty($post['username_css']) ? $e($post['username_css']) : 'color: ' . ($hasBanner ? $bannerCol : 'var(--foreground)') . ';' ?>">
                                        <?= $__callMacro('partials/user_identity::user_name', [
                                            'username' => $post['username'] ?? '',
                                            'userId' => (string) ($post['user_id'] ?? 0),
                                        ], '') ?>
                                    </a>
                                    <?= $__callMacro('partials/user_identity::user_badges', [
                                        'bannersJson' => json_encode($post['all_banners'] ?? []),
                                        'userId' => (string) ($post['user_id'] ?? 0),
                                        'layout' => 'inline',
                                    ], '') ?>
                                </div>
                                <?php if (!empty($post['user_title']) && !($isUserBanned((int) ($post['user_id'] ?? 0)))): ?>
                                    <div class="text-xs mt-0.5 rbs7-8c2f1735">
                                        <?= $e($post['user_title']) ?>
                                    </div>
                                <?php endif; ?>
                                <!-- Stats Row -->
                                <?= $__callMacro('macros/post/postbit_stats::postbit_stats', [
                                    'layout' => 'inline',
                                    'post' => $post,
                                    'pbc' => $pbc,
                                    'perms' => $perms ?? [],
                                ], '') ?>
                            </div>

                            <!-- Post # -->
                            <div class="flex items-center gap-2 shrink-0">
                                <span class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium rbs7-e08fce1b"
                                   >OP</span>
                                <span class="text-xs rbs7-8c2f1735">#
                                    <?= $e($post['position'] ?? 1) ?>
                                </span>
                            </div>
                        </div>

                        <rax:hook name="post_before_content" />
                        <!-- Full-Width Article Body -->
                        <div class="p-5 bbcode-content max-w-none leading-relaxed rbs7-4d78875f"
                            id="post-body-<?= $e($post['id'] ?? 0) ?>"
                           >
                            {!! $post['body_html'] ?? $e($post['body'] ?? '') !!}
                        </div>
                        <!-- Last Edited Notice -->
                        <?php if (!empty($post['last_edit_date']) && $post['last_edit_date'] > 0): ?>
                            <div class="px-5 py-1.5 flex items-center gap-1.5 text-xs rbs7-8c2f1735">
                                <i class="fas fa-pencil-alt rbs7-7c189427"></i>
                                <?= $p('forum_last_edited') ?>         <?= date('d M Y, H:i', (int) $post['last_edit_date']) ?>
                            </div>
                        <?php endif; ?>

                        <?php if (!empty($post['signature']) && (!empty($options['enable_signatures']) && $options['enable_signatures'] === '1')): ?>
                            <div x-data="{ sigOpen: false }" class="px-5">
                                <button @click="sigOpen = !sigOpen"
                                    class="flex items-center gap-1 text-xs py-1 transition-colors rbs7-8c2f1735"
                                    :style="sigOpen && 'color: var(--primary);'">
                                    <i class="fas fa-signature rbs7-04117789"></i>
                                    <span
                                        x-text="sigOpen ? '<?= $p('forum_hide_signature') ?>' : '<?= $p('forum_show_signature') ?>'"></span>
                                    <i class="rbs7-a3420541" :class="sigOpen ? 'fas fa-chevron-up' : 'fas fa-chevron-down'"
                                       ></i>
                                </button>
                                <div x-show="sigOpen" x-collapse class="pb-2 text-xs italic bbcode-content rbs7-62c64f65"
                                   >
                                    {!! $post['signature_html'] ?? htmlspecialchars($post['signature']) !!}
                                </div>
                            </div>
                        <?php endif; ?>

                        <rax:hook name="post_after_content" />

                        <!-- Article Post Action Bar -->
                        <rax:hook name="post_before_actions" />
                        <?= $__callMacro('macros/post/post_actions::post_actions', [
                            'post' => $post,
                            'perms' => $perms ?? [],
                            'currentUser' => $currentUser ?? null,
                            'options' => $options ?? [],
                            'reactionDefs' => $reactionDefs ?? [],
                            'userReactionId' => $userReactions[$post['id'] ?? 0] ?? 0,
                        ], '') ?>
                        <rax:hook name="post_after_actions" />

                    <?php else: ?>
                        <!-- ═══ STANDARD POSTBIT (Discussion / Q&A / Article comments) ═══ -->

                        <div class="flex gap-0">
                            <?php if (!empty($isQuestionThread) && ($post['position'] ?? 0) > 0): ?>
                                <!-- Q&A Vote Column -->
                                <div class="shrink-0 flex flex-col items-center py-4 px-3 gap-1 rbs7-b19e841a"
                                   
                                    x-data="{
                            score: <?= (int) ($post['vote_score'] ?? 0) ?>,
                            userVote: <?= (int) ($post['user_vote'] ?? 0) ?>,
                            loading: false,
                            async vote(dir) {
                                if (this.loading) return;
                                this.loading = true;
                                try {
                                    const csrf = document.querySelector('meta[name=&quot;csrf-token&quot;]')?.content || '';
                                    const res = await fetch('/posts/<?= (int) $post['id'] ?>/vote', {
                                        method: 'POST',
                                        headers: { 'Content-Type': 'application/x-www-form-urlencoded', 'X-Requested-With': 'XMLHttpRequest', 'X-CSRF-TOKEN': csrf },
                                        body: 'direction=' + dir + '&_csrf_token=' + encodeURIComponent(csrf)
                                    });
                                    if (res.ok) {
                                        const d = await res.json();
                                        if (d.success) {
                                            this.score = d.score ?? this.score;
                                            this.userVote = d.user_vote ?? 0;
                                        } else if (d.error) {
                                            showToast(d.error, 'error');
                                        }
                                    } else if (res.status === 401) {
                                        showToast('Please login to vote.', 'warning');
                                    } else if (res.status === 403) {
                                        const d = await res.json().catch(() => null);
                                        showToast(d?.error || 'You do not have permission to vote.', 'error');
                                    }
                                } catch(e) { console.error('Vote error:', e); }
                                finally { this.loading = false; }
                            }
                        }">
                                    <!-- Upvote -->
                                    <button @click="vote('up')"
                                        class="w-9 h-9 rounded-lg flex items-center justify-center transition-all cursor-pointer"
                                        :style="userVote > 0 ? 'background: color-mix(in srgb, var(--success, #16a34a) 15%, transparent); color: var(--success, #16a34a);' : 'color: var(--muted-foreground);'"
                                        :class="loading && 'opacity-50 pointer-events-none'" title="Upvote">
                                        <i class="fas fa-caret-up rbs7-ab66dd84"></i>
                                    </button>

                                    <!-- Score -->
                                    <span class="text-base font-bold tabular-nums" x-text="score"
                                        :style="score > 0 ? 'color: var(--success, #16a34a)' : (score < 0 ? 'color: var(--danger)' : 'color: var(--muted-foreground)')">
                                        <?= (int) ($post['vote_score'] ?? 0) ?>
                                    </span>

                                    <!-- Downvote -->
                                    <button @click="vote('down')"
                                        class="w-9 h-9 rounded-lg flex items-center justify-center transition-all cursor-pointer"
                                        :style="userVote < 0 ? 'background: color-mix(in srgb, var(--danger) 15%, transparent); color: var(--danger);' : 'color: var(--muted-foreground);'"
                                        :class="loading && 'opacity-50 pointer-events-none'" title="Downvote">
                                        <i class="fas fa-caret-down rbs7-ab66dd84"></i>
                                    </button>

                                    <!-- Accept Answer (thread owner / mod only) -->
                                    <!-- Accept Answer Button (always shown, backend enforces permission) -->
                                    <div class="mt-2 pt-2 rbs7-accfabec">
                                        <button
                                            class="w-9 h-9 rounded-lg flex items-center justify-center transition-all cursor-pointer"
                                            x-data="{ accepted: <?= !empty($post['is_accepted_answer']) ? 'true' : 'false' ?>, aLoading: false }"
                                            @click="if(aLoading) return; aLoading=true; const csrf = document.querySelector('meta[name=&quot;csrf-token&quot;]')?.content || ''; fetch('/threads/<?= (int) ($thread['id'] ?? 0) ?>/accept-answer', {
                                        method: 'POST',
                                        headers: { 'Content-Type': 'application/x-www-form-urlencoded', 'X-Requested-With': 'XMLHttpRequest', 'X-CSRF-TOKEN': csrf },
                                        body: 'post_id=<?= (int) $post['id'] ?>&_csrf_token=' + encodeURIComponent(csrf)
                                    }).then(r => { if(r.ok) return r.json(); return r.json().then(d => { showToast(d.error || 'Permission denied', 'error'); throw new Error('denied'); }); }).then(d=>{ if(d.success){ location.reload(); } }).catch(e=>{ if(e.message!=='denied') console.error(e); }).finally(()=>aLoading=false)"
                                            :style="accepted ? 'background: var(--success, #16a34a); color: white;' : 'color: var(--muted-foreground); border: 1px dashed var(--border);'"
                                            :title="accepted ? 'Unaccept this answer' : 'Accept as answer'">
                                            <i class="fas fa-check rbs7-8b8072bf"></i>
                                        </button>
                                    </div>
                                </div>
                            <?php endif; ?>
                            <!-- Standard Postbit Sidebar -->
                            <?= $__callMacro('macros/post/postbit::postbit', [
                                'post' => $post,
                                'pbc' => $postbitConfig ?? [],
                                'perms' => $perms ?? [],
                                'postbitCustomFields' => $postbitCustomFields ?? [],
                                'isUserBanned' => $isUserBanned ?? fn() => false,
                            ], '') ?>


                            <!-- Right: Post Content -->
                            <div class="flex-1 min-w-0 flex flex-col">
                                <!-- Post Header -->
                                <div class="flex items-center justify-between px-4 py-2 rbs7-fedef8fa"
                                   >
                                    <!-- Mobile avatar -->
                                    <div class="flex items-center gap-2 sm:hidden">
                                        <?= $__callMacro('partials/user_identity::user_name', [
                                            'username' => $post['username'] ?? '',
                                            'userId' => (string) ($post['user_id'] ?? 0),
                                        ], '') ?>
                                    </div>
                                    <span class="text-xs rbs7-8c2f1735">
                                        <?= $e($post['created_at'] ?? '') ?>
                                    </span>
                                    <div class="flex items-center gap-2">
                                        <rax:if is="$idx === 0">
                                            <span
                                                class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium rbs7-e08fce1b"
                                               >OP</span>
                                        </rax:if>
                                        <span class="text-xs rbs7-8c2f1735">#
                                            <?= $e($post['position'] ?? ($idx + 1)) ?>
                                        </span>
                                    </div>
                                </div>

                                <rax:hook name="post_before_content" />
                                <!-- Post Body -->
                                <div class="p-4 bbcode-content max-w-none flex-1 leading-relaxed rbs7-7bb0102d"
                                    id="post-body-<?= $e($post['id'] ?? 0) ?>">
                                    {!! $post['body_html'] ?? $e($post['body'] ?? '') !!}
                                </div>
                                <!-- Last Edited Notice -->
                                <?php if (!empty($post['last_edit_date']) && $post['last_edit_date'] > 0): ?>
                                    <div class="px-4 py-1.5 flex items-center gap-1.5 text-xs rbs7-8c2f1735"
                                       >
                                        <i class="fas fa-pencil-alt rbs7-7c189427"></i>
                                        <?= $p('forum_last_edited') ?>         <?= date('d M Y, H:i', (int) $post['last_edit_date']) ?>
                                    </div>
                                <?php endif; ?>

                                <?php if (!empty($post['signature']) && (!empty($options['enable_signatures']) && $options['enable_signatures'] === '1')): ?>
                                    <div x-data="{ sigOpen: false }" class="px-4">
                                        <button @click="sigOpen = !sigOpen"
                                            class="flex items-center gap-1 text-xs py-1 transition-colors rbs7-8c2f1735"
                                           
                                            :style="sigOpen && 'color: var(--primary);'">
                                            <i class="fas fa-signature rbs7-04117789"></i>
                                            <span
                                                x-text="sigOpen ? '<?= $p('forum_hide_signature') ?>' : '<?= $p('forum_show_signature') ?>'"></span>
                                            <i class="rbs7-a3420541" :class="sigOpen ? 'fas fa-chevron-up' : 'fas fa-chevron-down'"
                                               ></i>
                                        </button>
                                        <div x-show="sigOpen" x-collapse class="pb-2 text-xs italic bbcode-content rbs7-62c64f65"
                                           >
                                            {!! $post['signature_html'] ?? htmlspecialchars($post['signature']) !!}
                                        </div>
                                    </div>
                                <?php endif; ?>

                                <rax:hook name="post_after_content" />

                                <!-- Standard Post Action Bar -->
                                <rax:hook name="post_before_actions" />
                                <?= $__callMacro('macros/post/post_actions::post_actions', [
                                    'post' => $post,
                                    'perms' => $perms ?? [],
                                    'currentUser' => $currentUser ?? null,
                                    'options' => $options ?? [],
                                    'reactionDefs' => $reactionDefs ?? [],
                                    'userReactionId' => $userReactions[$post['id'] ?? 0] ?? 0,
                                ], '') ?>
                                <rax:hook name="post_after_actions" />
                            </div>
                        </div>

                    <?php endif; /* end isArticleThread first post check */ ?>
                </div>
            </rax:foreach>
            <rax:hook name="thread_view_below_posts" />
        </div>

        <?php
        $hasAfter = !empty($threadCustomFields['after']) && $hasDisplayableValues($threadCustomFields['after']);
        ?>
        <?php if ($hasAfter): ?>
            <div class="rounded-xl overflow-hidden mt-3 rbs7-b2d3daea"
               >
                <div class="px-5 py-3">
                    <?php
                    $customFieldsData = $threadCustomFields['after'];
                    $customFieldLayout = 'stacked';
                    include $__projectRoot . '/templates/partials/custom_fields_display.php';
                    ?>
                </div>
            </div>
        <?php endif; ?>

        <!-- Pagination -->
        <?= $__callMacro('macros/layout/pagination::pagination', [
            'page' => $page ?? 1,
            'totalPages' => $totalPages ?? 1,
            'baseUrl' => '?page=',
        ], '') ?>

        <rax:else />
        <div class="rounded-xl overflow-hidden rbs7-b2d3daea">
            <div class="flex flex-col items-center justify-center py-8 text-center rbs7-8c2f1735"
               >
                <i class="fas fa-comments text-3xl mb-2 opacity-40"></i>
                <p class="text-sm">
                    <?= $p('thread_no_replies') ?>
                </p>
            </div>
        </div>
    </rax:if>

    <!-- Reply Box -->
    <?php
    // Vote-gate: check if poll requires vote before reply
    $__voteGateActive = false;
    if (!empty($pollData['poll']['require_vote_to_reply']) && empty($pollData['has_voted'])) {
        $pollClosed = !empty($pollData['poll']['close_date']) && $pollData['poll']['close_date'] > 0 && $pollData['poll']['close_date'] < time();
        if (!$pollClosed) {
            $__voteGateActive = true;
        }
    }
    ?>
    <!-- Reply Form (extracted partial) -->
    <rax:include template="partials/thread/reply_form" />
</div>

</div>

<!-- Thread Scripts: inline edit, delete, quote, warning modal (extracted partial) -->
<rax:include template="partials/thread/thread_scripts" />

<!-- Similar Threads -->
<?php if (!empty($similarThreads)): ?>
    <div class="mt-6 rounded-lg overflow-hidden rbs7-55cbff35">
        <div class="px-4 py-3 flex items-center gap-2 rbs7-4c236a6e"
           >
            <i class="fas fa-layer-group text-sm rbs7-035cc887"></i>
            <h3 class="text-sm font-semibold rbs7-7bb0102d"><?= $p('forum_similar_threads') ?></h3>
        </div>
        <div class="divide-y rbs7-15a22ab0">
            <?php foreach ($similarThreads as $sim): ?>
                <?php
                // Build slug from title for proper URL format
                $simTitle = $sim['title'] ?? '';
                $simSlug = mb_strtolower($simTitle, 'UTF-8');
                $simSlug = strtr($simSlug, ['ş' => 's', 'ç' => 'c', 'ğ' => 'g', 'ü' => 'u', 'ö' => 'o', 'ı' => 'i', 'Ş' => 's', 'Ç' => 'c', 'Ğ' => 'g', 'Ü' => 'u', 'Ö' => 'o', 'İ' => 'i']);
                $simSlug = preg_replace('/[^a-z0-9\-]/', '-', $simSlug);
                $simSlug = preg_replace('/-+/', '-', $simSlug);
                $simSlug = trim($simSlug, '-');
                $simId = (int) ($sim['id'] ?? 0);
                ?>
                <a href="/threads/<?= $e($simSlug) ?>.<?= $simId ?>"
                    class="flex items-center justify-between px-4 py-3 transition-colors hover:opacity-80 rbs7-116e33d4"
                   >
                    <div class="flex-1 min-w-0 mr-4">
                        <div class="text-sm font-medium truncate rbs7-7bb0102d">
                            <?= htmlspecialchars($simTitle) ?>
                        </div>
                        <div class="text-xs mt-0.5 rbs7-8c2f1735">
                            <?= htmlspecialchars($sim['username'] ?? '') ?>
                        </div>
                    </div>
                    <div class="flex items-center gap-4 shrink-0 text-xs rbs7-8c2f1735">
                        <span class="flex items-center gap-1">
                            <i class="far fa-comment rbs7-7c189427"></i>
                            <?= (int) ($sim['reply_count'] ?? 0) ?>
                        </span>
                        <span class="flex items-center gap-1">
                            <i class="far fa-eye rbs7-7c189427"></i>
                            <?= (int) ($sim['view_count'] ?? 0) ?>
                        </span>
                    </div>
                </a>
            <?php endforeach; ?>
        </div>
    </div>
<?php endif; ?>

<!-- Floating Post Inline Moderation Bar (shared macro) -->
<rax:include template="partials/inline_mod_bar" />

<!-- Floating Reply Button (Mobile) -->
<?php if (!empty($currentUser) && empty($thread['is_locked'])): ?>
    <div id="floating-reply-fab" class="floating-reply-fab"
        onclick="document.getElementById('reply_message')?.closest('form')?.scrollIntoView({behavior:'smooth',block:'center'});">
        <i class="fas fa-reply"></i>
        <span><?= $p('thread_reply_btn') ?></span>
    </div>
    <script>
        (function () {
            var fab = document.g        etElementById('floating-reply-fab');
            if (!fab) return;
            var replyForm = document.querySelector('[id*="reply"]')?.closest('form') || document.querySelector('form[action*="reply"]');
            if (!replyForm) return;
            var observer = new IntersectionObserver(function (entries) {
                fab.style.transform = entries[0].isIntersecting ? 'translateY(100px)' : 'translateY(0)';
            }, { threshold: 0.1 });
            observer.observe(replyForm);
        })();
    </script>
<?php endif; ?>