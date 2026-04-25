<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin.forums_title'); $adminPage = 'forums'; </rax:php>

<div class="flex items-center justify-between mb-4">
    <p class="text-sm text-dim"><?= $p('admin.forums_subtitle') ?></p>
    <div class="flex gap-2">
        <form class="rbs7-5677b988" method="POST" action="/admin/nodes/rebuild">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <button type="submit" class="btn btn-sm btn-ghost"><i class="fas fa-arrows-rotate"></i>
                <?= $p('admin.lang_cache_rebuild') ?></button>
        </form>
        <button class="btn btn-sm btn-primary" onclick="alert('Forum creation not yet implemented.')"><i
                class="fas fa-plus"></i> <?= $p('admin.forums_new') ?></button>
    </div>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <rax:if is="isset($nodes) && count($nodes) > 0">
    <div class="divide-y divide-[var(--color-border-dark)]">
        <rax:foreach loop="$nodes as $node">
        <div class="flex items-center gap-3 px-4 py-3 hover:bg-[rgba(99,102,241,0.04)] transition-colors"
            style="padding-left: <?= 1 + ($node['depth'] ?? 0) * 1.5 ?>rem;">
            <rax:if is="($node['node_type_id'] ?? '') === 'category'">
            <div class="w-7 h-7 rounded-md bg-[var(--color-warning)]/15 flex items-center justify-center shrink-0">
                <i class="fas fa-folder text-xs text-[var(--color-warning)]"></i>
            </div>
            <rax:else />
            <div class="w-7 h-7 rounded-md bg-[var(--color-primary-500)]/15 flex items-center justify-center shrink-0">
                <i class="fas fa-comments text-xs text-[var(--color-primary-400)]"></i>
            </div>
            </rax:if>

            <div class="flex-1 min-w-0">
                <p class="text-sm font-semibold truncate"><?= $e($node['title'] ?? '') ?></p>
                <rax:if is="isset($node['description']) && $node['description']">
                <p class="text-[0.65rem] text-dim truncate"><?= $e($node['description']) ?></p>
                </rax:if>
            </div>

            <span
                class="badge <?= ($node['node_type_id'] ?? '') === 'category' ? 'badge-warning' : 'badge-primary' ?> hidden sm:inline-flex">
                <?= ($node['node_type_id'] ?? '') === 'category' ? $p('admin.forum_label_type_category') : $p('admin.forum_label_type_forum') ?>
            </span>

            <div class="hidden md:flex items-center gap-3 text-xs text-dim">
                <span><?= number_format($node['discussion_count'] ?? 0) ?> <?= $p('admin.dash_total_threads') ?></span>
                <span><?= number_format($node['message_count'] ?? 0) ?> <?= $p('admin.dash_total_posts') ?></span>
            </div>
        </div>
        </rax:foreach>
    </div>
    <rax:else />
    <div class="py-8 text-center text-sm text-dim"><i
            class="fas fa-folder-open text-2xl mb-2 block"></i><?= $p('admin.forums_no_forums') ?>
    </div>
    </rax:if>
</div>