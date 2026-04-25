<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin.approval_title');
    $adminPage = 'approval-queue';
    $threadCount = count($threads ?? []);
    $postCount = count($posts ?? []);
    $userCount = count($users ?? []);
    $totalCount = $total ?? ($threadCount + $postCount + $userCount);
</rax:php>

<!-- Flash Messages -->
<rax:if is="isset($approved) && $approved">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin.approval_approved') ?> <?= ($approvedCount ?? 0) > 1 ? '(' . $approvedCount . ')' : '' ?></div>
</rax:if>
<rax:if is="isset($rejected) && $rejected">
    <div class="alert alert-warning mb-4"><i class="fas fa-ban"></i>
        <?= $p('admin.approval_rejected') ?> <?= ($rejectedCount ?? 0) > 1 ? '(' . $rejectedCount . ')' : '' ?></div>
</rax:if>

<!-- Header -->
<div class="flex items-center justify-between mb-6">
    <div>
        <h1 class="text-xl font-bold"><?= $p('admin.approval_title') ?></h1>
        <p class="text-xs text-dim mt-0.5"><?= $p('admin.approval_subtitle') ?></p>
    </div>
    <rax:if is="$totalCount > 0">
        <span class="badge text-[0.65rem] px-3 py-1 rbs7-73c963f3">
            <i class="fas fa-clock mr-1"></i><?= $totalCount ?> <?= $p('admin.approval_pending') ?>
        </span>
    </rax:if>
</div>

<!-- Empty State -->
<rax:if is="$totalCount === 0">
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-12 text-center">
        <i class="fas fa-check-double text-4xl text-green-400 mb-4 block"></i>
        <p class="text-base font-semibold mb-1"><?= $p('admin.approval_empty_title') ?></p>
        <p class="text-dim text-sm"><?= $p('admin.approval_empty_desc') ?></p>
    </div>
</rax:if>

<!-- Double-submit protection -->
<script>
    function raxSubmitOnce(btn) {
        if (btn.dataset.submitted) return false;
        btn.dataset.submitted = '1';
        btn.disabled = true;
        btn.style.opacity = '0.5';
        btn.closest('form').submit();
        return false;
    }
</script>

<!-- ═══ THREADS ═══ -->
<rax:if is="$threadCount > 0">
    <div class="card mb-6">
        <div
            class="px-4 py-3 border-b border-[var(--color-border-dark)] bg-[rgba(59,130,246,0.05)] flex items-center justify-between">
            <div class="flex items-center gap-2">
                <i class="fas fa-comments text-blue-400"></i>
                <h3 class="text-sm font-semibold"><?= $p('admin.approval_threads') ?></h3>
                <span class="badge badge-info text-[0.6rem]"><?= $threadCount ?></span>
            </div>
            <div class="flex items-center gap-2">
                <form method="post" action="/admin/approval-queue/action" class="inline"
                    onsubmit="event.preventDefault();raxConfirm('<?= addslashes($p('admin.approval_reject_all_confirm')) ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                    <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>">
                    <input type="hidden" name="action" value="reject_all_threads">
                    <rax:foreach loop="$threads as $_t">
                        <input type="hidden" name="thread_ids[]" value="<?= (int) $_t['id'] ?>">
                    </rax:foreach>
                    <button type="submit" class="btn btn-sm btn-danger">
                        <i class="fas fa-xmark mr-1"></i><?= $p('admin.approval_reject_all') ?>
                    </button>
                </form>
                <form method="post" action="/admin/approval-queue/action" class="inline"
                    onsubmit="event.preventDefault();raxConfirm('<?= addslashes($p('admin.approval_approve_all_confirm')) ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                    <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>">
                    <input type="hidden" name="action" value="approve_all_threads">
                    <rax:foreach loop="$threads as $_t">
                        <input type="hidden" name="thread_ids[]" value="<?= (int) $_t['id'] ?>">
                    </rax:foreach>
                    <button type="submit" class="btn btn-sm btn-success">
                        <i class="fas fa-check-double mr-1"></i><?= $p('admin.approval_approve_all') ?>
                    </button>
                </form>
            </div>
        </div>
        <div class="divide-y divide-[var(--color-border-dark)]">
            <rax:foreach loop="$threads as $thread">
                <div class="flex items-start gap-4 px-4 py-3 hover:bg-[var(--color-dark-hover)] transition-colors">
                    <!-- User Avatar -->
                    <div
                        class="w-9 h-9 rounded-full bg-gradient-to-br from-blue-500 to-indigo-600 flex items-center justify-center text-white text-xs font-bold shrink-0">
                        <?= strtoupper(mb_substr($thread['username'] ?? '?', 0, 1)) ?>
                    </div>
                    <!-- Content -->
                    <div class="flex-1 min-w-0">
                        <p class="text-sm font-semibold truncate"><?= $e($thread['title'] ?? '') ?></p>
                        <div class="flex items-center gap-2 mt-1 text-xs text-dim flex-wrap">
                            <span><i class="fas fa-user mr-0.5"></i><?= $e($thread['username'] ?? '') ?></span>
                            <span>·</span>
                            <span><i class="fas fa-folder mr-0.5"></i><?= $e($thread['forum_name'] ?? '') ?></span>
                            <span>·</span>
                            <span><i
                                    class="fas fa-clock mr-0.5"></i><?= isset($thread['post_date']) ? date('M j, Y H:i', (int) $thread['post_date']) : '-' ?></span>
                        </div>
                    </div>
                    <!-- Actions -->
                    <div class="flex items-center gap-1 shrink-0">
                        <form method="post" action="/admin/approval-queue/action" class="inline">
                            <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>">
                            <input type="hidden" name="content_type" value="thread">
                            <input type="hidden" name="content_id" value="<?= (int) $thread['id'] ?>">
                            <input type="hidden" name="action" value="approve">
                            <button type="submit" onclick="return raxSubmitOnce(this)"
                                class="btn btn-icon btn-sm btn-ghost text-green-400 hover:text-green-300"
                                title="<?= $p('admin.approval_approve') ?>">
                                <i class="fas fa-check"></i>
                            </button>
                        </form>
                        <form method="post" action="/admin/approval-queue/action" class="inline"
                            onsubmit="event.preventDefault();raxConfirm('<?= addslashes($p('admin.approval_reject_confirm')) ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                            <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>">
                            <input type="hidden" name="content_type" value="thread">
                            <input type="hidden" name="content_id" value="<?= (int) $thread['id'] ?>">
                            <input type="hidden" name="action" value="reject">
                            <button type="submit" class="btn btn-icon btn-sm btn-ghost text-red-400 hover:text-red-300"
                                title="<?= $p('admin.approval_reject') ?>">
                                <i class="fas fa-xmark"></i>
                            </button>
                        </form>
                    </div>
                </div>
            </rax:foreach>
        </div>
    </div>
</rax:if>

<!-- ═══ POSTS ═══ -->
<rax:if is="$postCount > 0">
    <div class="card mb-6">
        <div
            class="px-4 py-3 border-b border-[var(--color-border-dark)] bg-[rgba(168,85,247,0.05)] flex items-center justify-between">
            <div class="flex items-center gap-2">
                <i class="fas fa-reply text-purple-400"></i>
                <h3 class="text-sm font-semibold"><?= $p('admin.approval_posts') ?></h3>
                <span class="badge text-[0.6rem] rbs7-314e05b9"
                   ><?= $postCount ?></span>
            </div>
            <div class="flex items-center gap-2">
                <form method="post" action="/admin/approval-queue/action" class="inline"
                    onsubmit="event.preventDefault();raxConfirm('<?= addslashes($p('admin.approval_reject_all_confirm')) ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                    <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>">
                    <input type="hidden" name="action" value="reject_all_posts">
                    <rax:foreach loop="$posts as $_p2">
                        <input type="hidden" name="post_ids[]" value="<?= (int) $_p2['id'] ?>">
                    </rax:foreach>
                    <button type="submit" class="btn btn-sm btn-danger">
                        <i class="fas fa-xmark mr-1"></i><?= $p('admin.approval_reject_all') ?>
                    </button>
                </form>
                <form method="post" action="/admin/approval-queue/action" class="inline"
                    onsubmit="event.preventDefault();raxConfirm('<?= addslashes($p('admin.approval_approve_all_confirm')) ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                    <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>">
                    <input type="hidden" name="action" value="approve_all_posts">
                    <rax:foreach loop="$posts as $_p2">
                        <input type="hidden" name="post_ids[]" value="<?= (int) $_p2['id'] ?>">
                    </rax:foreach>
                    <button type="submit" class="btn btn-sm btn-success">
                        <i class="fas fa-check-double mr-1"></i><?= $p('admin.approval_approve_all') ?>
                    </button>
                </form>
            </div>
        </div>
        <div class="divide-y divide-[var(--color-border-dark)]">
            <rax:foreach loop="$posts as $post">
                <div class="flex items-start gap-4 px-4 py-3 hover:bg-[var(--color-dark-hover)] transition-colors">
                    <div
                        class="w-9 h-9 rounded-full bg-gradient-to-br from-purple-500 to-pink-600 flex items-center justify-center text-white text-xs font-bold shrink-0">
                        <?= strtoupper(mb_substr($post['username'] ?? '?', 0, 1)) ?>
                    </div>
                    <div class="flex-1 min-w-0">
                        <p class="text-xs text-dim mb-0.5">
                            <?= $p('admin.approval_reply_to') ?>:
                            <strong><?= $e($post['thread_title'] ?? '') ?></strong>
                        </p>
                        <p class="text-sm text-[var(--color-text-secondary)] line-clamp-2">
                            <?= $e(mb_substr(strip_tags($post['message'] ?? ''), 0, 180)) ?><?= mb_strlen(strip_tags($post['message'] ?? '')) > 180 ? '…' : '' ?>
                        </p>
                        <div class="flex items-center gap-2 mt-1 text-xs text-dim">
                            <span><i class="fas fa-user mr-0.5"></i><?= $e($post['username'] ?? '') ?></span>
                            <span>·</span>
                            <span><i
                                    class="fas fa-clock mr-0.5"></i><?= isset($post['post_date']) ? date('M j, Y H:i', (int) $post['post_date']) : '-' ?></span>
                        </div>
                    </div>
                    <div class="flex items-center gap-1 shrink-0">
                        <form method="post" action="/admin/approval-queue/action" class="inline">
                            <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>">
                            <input type="hidden" name="content_type" value="post">
                            <input type="hidden" name="content_id" value="<?= (int) $post['id'] ?>">
                            <input type="hidden" name="action" value="approve">
                            <button type="submit" onclick="return raxSubmitOnce(this)"
                                class="btn btn-icon btn-sm btn-ghost text-green-400 hover:text-green-300"
                                title="<?= $p('admin.approval_approve') ?>">
                                <i class="fas fa-check"></i>
                            </button>
                        </form>
                        <form method="post" action="/admin/approval-queue/action" class="inline"
                            onsubmit="event.preventDefault();raxConfirm('<?= addslashes($p('admin.approval_reject_confirm')) ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                            <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>">
                            <input type="hidden" name="content_type" value="post">
                            <input type="hidden" name="content_id" value="<?= (int) $post['id'] ?>">
                            <input type="hidden" name="action" value="reject">
                            <button type="submit" class="btn btn-icon btn-sm btn-ghost text-red-400 hover:text-red-300"
                                title="<?= $p('admin.approval_reject') ?>">
                                <i class="fas fa-xmark"></i>
                            </button>
                        </form>
                    </div>
                </div>
            </rax:foreach>
        </div>
    </div>
</rax:if>

<!-- ═══ USERS ═══ -->
<rax:if is="$userCount > 0">
    <div class="card mb-6">
        <div
            class="px-4 py-3 border-b border-[var(--color-border-dark)] bg-[rgba(34,197,94,0.05)] flex items-center justify-between">
            <div class="flex items-center gap-2">
                <i class="fas fa-user-plus text-green-400"></i>
                <h3 class="text-sm font-semibold"><?= $p('admin.approval_users') ?></h3>
                <span class="badge badge-success text-[0.6rem]"><?= $userCount ?></span>
            </div>
            <div class="flex items-center gap-2">
                <form method="post" action="/admin/approval-queue/action" class="inline"
                    onsubmit="event.preventDefault();raxConfirm('<?= addslashes($p('admin.approval_reject_all_confirm')) ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                    <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>">
                    <input type="hidden" name="action" value="reject_all_users">
                    <rax:foreach loop="$users as $_u">
                        <input type="hidden" name="user_ids[]" value="<?= (int) $_u['id'] ?>">
                    </rax:foreach>
                    <button type="submit" class="btn btn-sm btn-danger">
                        <i class="fas fa-xmark mr-1"></i><?= $p('admin.approval_reject_all') ?>
                    </button>
                </form>
                <form method="post" action="/admin/approval-queue/action" class="inline"
                    onsubmit="event.preventDefault();raxConfirm('<?= addslashes($p('admin.approval_approve_all_confirm')) ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                    <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>">
                    <input type="hidden" name="action" value="approve_all_users">
                    <rax:foreach loop="$users as $_u">
                        <input type="hidden" name="user_ids[]" value="<?= (int) $_u['id'] ?>">
                    </rax:foreach>
                    <button type="submit" class="btn btn-sm btn-success">
                        <i class="fas fa-check-double mr-1"></i><?= $p('admin.approval_approve_all') ?>
                    </button>
                </form>
            </div>
        </div>
        <div class="divide-y divide-[var(--color-border-dark)]">
            <rax:foreach loop="$users as $user">
                <div class="flex items-center gap-4 px-4 py-3 hover:bg-[var(--color-dark-hover)] transition-colors">
                    <div
                        class="w-9 h-9 rounded-full bg-gradient-to-br from-green-500 to-emerald-600 flex items-center justify-center text-white text-xs font-bold shrink-0">
                        <?= strtoupper(mb_substr($user['username'] ?? '?', 0, 1)) ?>
                    </div>
                    <div class="flex-1 min-w-0">
                        <p class="text-sm font-semibold"><?= $e($user['username'] ?? '') ?></p>
                        <div class="flex items-center gap-2 mt-0.5 text-xs text-dim">
                            <span><i class="fas fa-envelope mr-0.5"></i><?= $e($user['email'] ?? '') ?></span>
                            <span>·</span>
                            <span><i
                                    class="fas fa-clock mr-0.5"></i><?= isset($user['register_date']) ? date('M j, Y H:i', (int) $user['register_date']) : '-' ?></span>
                            <span>·</span>
                            <span class="badge text-[0.55rem] rbs7-73c963f3"
                               ><?= $e($user['user_state'] ?? '') ?></span>
                        </div>
                    </div>
                    <div class="flex items-center gap-1 shrink-0">
                        <form method="post" action="/admin/approval-queue/action" class="inline">
                            <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>">
                            <input type="hidden" name="content_type" value="user">
                            <input type="hidden" name="content_id" value="<?= (int) $user['id'] ?>">
                            <input type="hidden" name="action" value="approve">
                            <button type="submit" onclick="return raxSubmitOnce(this)"
                                class="btn btn-icon btn-sm btn-ghost text-green-400 hover:text-green-300"
                                title="<?= $p('admin.approval_approve') ?>">
                                <i class="fas fa-check"></i>
                            </button>
                        </form>
                        <form method="post" action="/admin/approval-queue/action" class="inline"
                            onsubmit="event.preventDefault();raxConfirm('<?= addslashes($p('admin.approval_reject_confirm')) ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                            <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>">
                            <input type="hidden" name="content_type" value="user">
                            <input type="hidden" name="content_id" value="<?= (int) $user['id'] ?>">
                            <input type="hidden" name="action" value="reject">
                            <button type="submit" class="btn btn-icon btn-sm btn-ghost text-red-400 hover:text-red-300"
                                title="<?= $p('admin.approval_reject') ?>">
                                <i class="fas fa-xmark"></i>
                            </button>
                        </form>
                    </div>
                </div>
            </rax:foreach>
        </div>
    </div>
</rax:if>