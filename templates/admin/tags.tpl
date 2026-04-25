<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_tags_title'); $adminPage = 'tags'; </rax:php>

<div class="flex items-center justify-between mb-6">
    <h1 class="text-xl font-bold">
        <?= $p('admin_tags_title') ?>
    </h1>
</div>

<!-- Search -->
<div class="mb-4">
    <form method="get" action="/admin/tags" class="flex gap-2">
        <input type="text" name="search" value="<?= $e($search ?? '') ?>"
            placeholder="<?= $p('admin_tags_search_placeholder') ?>"
            class="flex-1 bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-4 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
        <button type="submit" class="btn btn-primary text-sm px-4 py-2 rounded-lg">
            <i class="fas fa-search mr-1"></i>
            <?= $p('admin_search') ?>
        </button>
    </form>
</div>

<!-- Merge -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4 mb-4">
    <h3 class="text-sm font-semibold mb-2">
        <?= $p('admin_tags_merge') ?>
    </h3>
    <form method="post" action="/admin/tags/merge" class="flex gap-2 items-end">
        <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>" />
        <div class="flex-1">
            <label class="text-xs text-dim">
                <?= $p('admin_tags_source') ?>
            </label>
            <input type="number" name="source_id"
                class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm"
                required />
        </div>
        <div class="flex-1">
            <label class="text-xs text-dim">
                <?= $p('admin_tags_target') ?>
            </label>
            <input type="number" name="target_id"
                class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm"
                required />
        </div>
        <button type="submit" class="btn btn-warning text-sm px-4 py-2 rounded-lg">
            <?= $p('admin_tags_merge_btn') ?>
        </button>
    </form>
</div>

<rax:if is="empty($tags)">
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-8 text-center">
    <i class="fas fa-tags text-3xl text-dim mb-3"></i>
    <p class="text-dim text-sm">
        <?= $p('admin_tags_no_tags') ?>
    </p>
</div>
<rax:else />
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <table class="w-full text-sm">
        <thead>
            <tr class="border-b border-[var(--color-border-dark)] text-left text-dim text-xs uppercase">
                <th class="px-4 py-3">ID</th>
                <th class="px-4 py-3">
                    <?= $p('admin_tags_name') ?>
                </th>
                <th class="px-4 py-3">
                    <?= $p('admin_tags_url') ?>
                </th>
                <th class="px-4 py-3">
                    <?= $p('admin_tags_use_count') ?>
                </th>
                <th class="px-4 py-3 text-right">
                    <?= $p('admin_actions') ?>
                </th>
            </tr>
        </thead>
        <tbody>
            <rax:foreach loop="$tags as $tag">
            <tr class="border-b border-[var(--color-border-dark)] hover:bg-[var(--color-dark-hover)]">
                <td class="px-4 py-3 text-dim">
                    <?= (int) $tag['id'] ?>
                </td>
                <td class="px-4 py-3 font-medium">
                    <?= $e($tag['tag']) ?>
                </td>
                <td class="px-4 py-3 text-dim">
                    <?= $e($tag['tag_url']) ?>
                </td>
                <td class="px-4 py-3">
                    <?= (int) $tag['use_count'] ?>
                </td>
                <td class="px-4 py-3 text-right">
                    <form method="post" action="/admin/tags/<?= (int) $tag['id'] ?>/rename"
                        class="inline-flex items-center gap-1 mr-2">
                        <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>" />
                        <input type="text" name="tag" value="<?= $e($tag['tag']) ?>"
                            class="bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded px-2 py-1 text-xs w-24" />
                        <button type="submit" class="text-blue-400 hover:text-blue-300 text-xs"><i
                                class="fas fa-pen"></i></button>
                    </form>
                    <form method="post" action="/admin/tags/<?= (int) $tag['id'] ?>/delete" class="inline"
                        onsubmit="event.preventDefault();raxConfirm('<?= $p('admin_confirm_delete') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                        <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>" />
                        <button type="submit" class="text-red-400 hover:text-red-300 text-xs"><i
                                class="fas fa-trash"></i></button>
                    </form>
                </td>
            </tr>
            </rax:foreach>
        </tbody>
    </table>
</div>

<rax:if is="$total > $perPage">
<div class="flex justify-center mt-4 gap-2">
    @for($i = 1; $i <= ceil($total / $perPage); $i++) <a
        href="/admin/tags?page=<?= $i ?>&search=<?= urlencode($search ?? '') ?>"
        class="px-3 py-1 text-sm rounded <?= $i === $page ? 'bg-[var(--color-accent)] text-white' : 'bg-[var(--color-dark-surface)] text-dim hover:text-white' ?>">
        <?= $i ?></a>
        @endfor
</div>
</rax:if>

</rax:if>

<div class="mt-4 text-dim text-xs">
    <?= $p('admin_tags_total') ?>:
    <?= (int) $total ?>
</div>