<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin.tmpl_routes_title') ?? 'Per-route template overrides';
    $adminPage = 'styles';
</rax:php>

<rax:if is="isset($saved) && $saved">
    <div class="alert alert-success mb-4"><i class="fas fa-circle-check"></i> Saved.</div>
</rax:if>
<rax:if is="isset($error) && $error">
    <div class="alert alert-danger mb-4"><i class="fas fa-circle-exclamation"></i> <?= htmlspecialchars($error) ?></div>
</rax:if>

<div class="flex items-center justify-between mb-4">
    <h2 class="text-lg font-semibold">
        <i class="fas fa-route mr-1 rbs7-6fb3ea64"></i>
        <?= $p('admin.tmpl_routes_title') ?? 'Per-route template overrides' ?>
    </h2>
    <a href="/admin/styles" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_back') ?? 'Back' ?></a>
</div>

<p class="text-xs text-dim mb-3">
    Route pattern is a regex (without delimiters). When the request URI matches, the source template is swapped with the override. Example: <code>^/promo/</code> + source <code>partials/header</code> + override <code>partials/header_promo</code>.
</p>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden mb-4">
    <table class="w-full text-sm">
        <thead class="bg-[rgba(255,87,34,0.04)] text-xs text-dim uppercase">
            <tr>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_routes_pattern') ?? 'Route pattern' ?></th>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_routes_source') ?? 'Source' ?></th>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_routes_override') ?? 'Override' ?></th>
                <th class="text-left py-2 px-3">Style</th>
                <th class="text-center py-2 px-3">Active</th>
                <th class="text-right py-2 px-3"></th>
            </tr>
        </thead>
        <tbody>
            <?php if (empty($rows)): ?>
                <tr><td colspan="6" class="py-8 text-center text-dim text-sm">No overrides yet.</td></tr>
            <?php else: ?>
                <?php foreach ($rows as $r): ?>
                    <tr class="border-t border-[var(--color-border-dark)] hover:bg-[rgba(255,87,34,0.02)]">
                        <td class="py-2 px-3 font-mono text-xs"><?= htmlspecialchars((string) $r['route_pattern']) ?></td>
                        <td class="py-2 px-3 font-mono text-xs"><?= htmlspecialchars((string) $r['source_template']) ?></td>
                        <td class="py-2 px-3 font-mono text-xs rbs7-6fb3ea64"><?= htmlspecialchars((string) $r['override_template']) ?></td>
                        <td class="py-2 px-3 text-xs"><?= (int) $r['style_id'] > 0 ? '#' . (int) $r['style_id'] : '<span class="text-dim">all</span>' ?></td>
                        <td class="py-2 px-3 text-center">
                            <?php if ((int) $r['is_active'] === 1): ?>
                                <i class="fas fa-circle-check rbs7-ec9caee1"></i>
                            <?php else: ?>
                                <i class="fas fa-circle-pause text-dim"></i>
                            <?php endif; ?>
                        </td>
                        <td class="py-2 px-3 text-right">
                            <button type="button" class="btn btn-icon btn-ghost btn-sm ro-edit-btn" data-row='<?= htmlspecialchars(json_encode($r)) ?>'><i class="fas fa-pen text-xs"></i></button>
                            <form method="POST" action="/admin/template-route-overrides/<?= (int) $r['id'] ?>/delete" class="inline" onsubmit="return confirm('Delete?');">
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
    <h3 class="text-sm font-semibold mb-3"><i class="fas fa-plus mr-1 rbs7-6fb3ea64"></i> <span id="roFormTitle"><?= $p('admin.tmpl_routes_add') ?? 'Add mapping' ?></span></h3>
    <form method="POST" action="/admin/template-route-overrides/save" id="roForm">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <input type="hidden" name="id" id="roId" value="">
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
            <div>
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_routes_pattern') ?? 'Route pattern' ?></label>
                <input type="text" name="route_pattern" id="roPattern" class="form-control form-control-sm font-mono" required maxlength="200" placeholder="^/thread/">
            </div>
            <div>
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_routes_source') ?? 'Source' ?></label>
                <input type="text" name="source_template" id="roSource" class="form-control form-control-sm font-mono" required maxlength="150" placeholder="partials/header">
            </div>
            <div>
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_routes_override') ?? 'Override' ?></label>
                <input type="text" name="override_template" id="roOverride" class="form-control form-control-sm font-mono" required maxlength="150" placeholder="partials/header_alt">
            </div>
            <div>
                <label class="text-xs text-dim mb-1 block">Style ID (0 = all)</label>
                <input type="number" name="style_id" id="roStyleId" class="form-control form-control-sm" value="0" min="0">
            </div>
            <label class="inline-flex items-center gap-2 cursor-pointer mt-5">
                <input type="checkbox" name="is_active" id="roActive" value="1" checked> <?= $p('admin.tmpl_routes_active') ?? 'Active' ?>
            </label>
        </div>
        <div class="flex gap-2 mt-3">
            <button type="submit" class="btn btn-primary"><i class="fas fa-save mr-1"></i> <?= $p('admin_save') ?? 'Save' ?></button>
            <button type="button" id="roCancelBtn" class="btn btn-ghost hidden"><?= $p('admin_cancel') ?? 'Cancel' ?></button>
        </div>
    </form>
</div>

<script>
(function () {
    var form = document.getElementById('roForm');
    var title = document.getElementById('roFormTitle');
    var cancel = document.getElementById('roCancelBtn');
    function clearForm() {
        document.getElementById('roId').value = '';
        document.getElementById('roPattern').value = '';
        document.getElementById('roSource').value = '';
        document.getElementById('roOverride').value = '';
        document.getElementById('roStyleId').value = '0';
        document.getElementById('roActive').checked = true;
        title.textContent = 'Add mapping';
        cancel.classList.add('hidden');
    }
    document.querySelectorAll('.ro-edit-btn').forEach(function (btn) {
        btn.addEventListener('click', function () {
            try {
                var r = JSON.parse(btn.dataset.row);
                document.getElementById('roId').value = r.id;
                document.getElementById('roPattern').value = r.route_pattern;
                document.getElementById('roSource').value = r.source_template;
                document.getElementById('roOverride').value = r.override_template;
                document.getElementById('roStyleId').value = r.style_id || 0;
                document.getElementById('roActive').checked = parseInt(r.is_active, 10) === 1;
                title.textContent = 'Edit #' + r.id;
                cancel.classList.remove('hidden');
                form.scrollIntoView({behavior:'smooth'});
            } catch (e) {}
        });
    });
    cancel.addEventListener('click', clearForm);
})();
</script>
