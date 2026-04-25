<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin.tmpl_tags_title') ?? 'Template tags';
    $adminPage = 'styles';
</rax:php>

<rax:if is="isset($saved) && $saved">
    <div class="alert alert-success mb-4"><i class="fas fa-circle-check"></i> <?= $p('admin.saved_success') ?? 'Saved.' ?></div>
</rax:if>
<rax:if is="isset($error) && $error">
    <div class="alert alert-danger mb-4"><i class="fas fa-circle-exclamation"></i> <?= htmlspecialchars($error) ?></div>
</rax:if>

<div class="flex items-center justify-between mb-4">
    <h2 class="text-lg font-semibold">
        <i class="fas fa-tags mr-1 rbs7-6fb3ea64"></i>
        <?= $p('admin.tmpl_tags_title') ?? 'Template tags' ?>
    </h2>
    <a href="/admin/styles" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_back') ?? 'Back' ?></a>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden mb-4">
    <table class="w-full text-sm">
        <thead class="bg-[rgba(255,87,34,0.04)] text-xs text-dim uppercase">
            <tr>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_tags_new_name') ?? 'Name' ?></th>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_tags_color') ?? 'Color' ?></th>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_tags_desc') ?? 'Description' ?></th>
                <th class="text-right py-2 px-3"></th>
            </tr>
        </thead>
        <tbody>
            <?php if (empty($tags)): ?>
                <tr><td colspan="4" class="py-8 text-center text-dim text-sm">No tags yet.</td></tr>
            <?php else: ?>
                <?php foreach ($tags as $tag): ?>
                    <tr class="border-t border-[var(--color-border-dark)] hover:bg-[rgba(255,87,34,0.02)]">
                        <td class="py-2 px-3">
                            <span class="badge" style="background:<?= htmlspecialchars((string) $tag['color']) ?>22;color:<?= htmlspecialchars((string) $tag['color']) ?>;font-weight:600;">
                                <?= htmlspecialchars((string) $tag['name']) ?>
                            </span>
                        </td>
                        <td class="py-2 px-3">
                            <code class="text-xs"><?= htmlspecialchars((string) $tag['color']) ?></code>
                            <span style="display:inline-block;width:14px;height:14px;background:<?= htmlspecialchars((string) $tag['color']) ?>;border-radius:3px;vertical-align:middle;margin-left:4px;"></span>
                        </td>
                        <td class="py-2 px-3 text-xs text-dim"><?= htmlspecialchars((string) ($tag['description'] ?? '')) ?></td>
                        <td class="py-2 px-3 text-right">
                            <button type="button" class="btn btn-icon btn-ghost btn-sm tag-edit-btn"
                                data-tag='<?= htmlspecialchars(json_encode($tag)) ?>' title="Edit">
                                <i class="fas fa-pen text-xs"></i>
                            </button>
                            <form method="POST" action="/admin/template-tags/<?= (int) $tag['id'] ?>/delete" class="inline"
                                  onsubmit="return confirm('Delete tag <?= htmlspecialchars((string) $tag['name']) ?>?');">
                                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                <button type="submit" class="btn btn-icon btn-ghost btn-sm text-[var(--color-danger)]"><i class="fas fa-trash text-xs"></i></button>
                            </form>
                        </td>
                    </tr>
                <?php endforeach; ?>
            <?php endif; ?>
        </tbody>
    </table>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
    <h3 class="text-sm font-semibold mb-3">
        <i class="fas fa-plus mr-1 rbs7-6fb3ea64"></i>
        <span id="tagFormTitle"><?= $p('admin.tmpl_tags_add') ?? 'Add tag' ?></span>
    </h3>
    <form method="POST" action="/admin/template-tags/save" id="tagForm">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <input type="hidden" name="id" id="tagId" value="">
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
            <div>
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_tags_new_name') ?? 'Name' ?></label>
                <input type="text" name="name" id="tagName" class="form-control form-control-sm" required maxlength="40">
            </div>
            <div>
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_tags_color') ?? 'Color' ?></label>
                <input type="color" name="color" id="tagColor" class="form-control form-control-sm rbs7-4b9a6048" value="#94a3b8">
            </div>
            <div>
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_tags_desc') ?? 'Description' ?></label>
                <input type="text" name="description" id="tagDesc" class="form-control form-control-sm" maxlength="160">
            </div>
        </div>
        <div class="flex gap-2 mt-3">
            <button type="submit" class="btn btn-primary"><i class="fas fa-save mr-1"></i> <?= $p('admin_save') ?? 'Save' ?></button>
            <button type="button" id="tagCancelBtn" class="btn btn-ghost hidden"><?= $p('admin_cancel') ?? 'Cancel' ?></button>
        </div>
    </form>
</div>

<script>
(function () {
    var form = document.getElementById('tagForm');
    var title = document.getElementById('tagFormTitle');
    var cancel = document.getElementById('tagCancelBtn');
    function clearForm() {
        document.getElementById('tagId').value = '';
        document.getElementById('tagName').value = '';
        document.getElementById('tagColor').value = '#94a3b8';
        document.getElementById('tagDesc').value = '';
        title.textContent = 'Add tag';
        cancel.classList.add('hidden');
    }
    document.querySelectorAll('.tag-edit-btn').forEach(function (btn) {
        btn.addEventListener('click', function () {
            try {
                var t = JSON.parse(btn.dataset.tag);
                document.getElementById('tagId').value = t.id;
                document.getElementById('tagName').value = t.name;
                document.getElementById('tagColor').value = t.color;
                document.getElementById('tagDesc').value = t.description || '';
                title.textContent = 'Edit tag #' + t.id;
                cancel.classList.remove('hidden');
                form.scrollIntoView({ behavior: 'smooth' });
            } catch (e) {}
        });
    });
    cancel.addEventListener('click', clearForm);
})();
</script>
