<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin.tmpl_webhooks_title') ?? 'Template webhooks';
    $adminPage = 'styles';
    $eventOpts = ['template.created','template.updated','template.deleted','template.reverted','template.disabled','template.enabled'];
</rax:php>

<rax:if is="isset($saved) && $saved">
    <div class="alert alert-success mb-4"><i class="fas fa-circle-check"></i> <?= htmlspecialchars((string) $saved) ?></div>
</rax:if>
<rax:if is="isset($error) && $error">
    <div class="alert alert-danger mb-4"><i class="fas fa-circle-exclamation"></i> <?= htmlspecialchars((string) $error) ?></div>
</rax:if>

<div class="flex items-center justify-between mb-4">
    <h2 class="text-lg font-semibold">
        <i class="fas fa-plug mr-1 rbs7-6fb3ea64"></i>
        <?= $p('admin.tmpl_webhooks_title') ?? 'Template webhooks' ?>
    </h2>
    <a href="/admin/styles" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_back') ?? 'Back' ?></a>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden mb-4">
    <table class="w-full text-sm">
        <thead class="bg-[rgba(255,87,34,0.04)] text-xs text-dim uppercase">
            <tr>
                <th class="text-left py-2 px-3">Name</th>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_webhooks_url') ?? 'URL' ?></th>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_webhooks_events') ?? 'Events' ?></th>
                <th class="text-center py-2 px-3">Active</th>
                <th class="text-left py-2 px-3">Last</th>
                <th class="text-right py-2 px-3"></th>
            </tr>
        </thead>
        <tbody>
            <?php if (empty($hooks)): ?>
                <tr><td colspan="6" class="py-8 text-center text-sm text-dim">No webhooks configured.</td></tr>
            <?php else: ?>
                <?php foreach ($hooks as $h): $events = json_decode((string) ($h['events'] ?? '[]'), true) ?: []; ?>
                    <tr class="border-t border-[var(--color-border-dark)] hover:bg-[rgba(255,87,34,0.02)]">
                        <td class="py-2 px-3 font-semibold"><?= htmlspecialchars((string) $h['name']) ?></td>
                        <td class="py-2 px-3 font-mono text-xs rbs7-d7665a3c" title="<?= htmlspecialchars((string) $h['url']) ?>"><?= htmlspecialchars((string) $h['url']) ?></td>
                        <td class="py-2 px-3 text-xs">
                            <?php foreach ($events as $ev): ?>
                                <span class="badge text-[0.55rem] rbs7-4b4f5ebb"><?= htmlspecialchars((string) $ev) ?></span>
                            <?php endforeach; ?>
                        </td>
                        <td class="py-2 px-3 text-center">
                            <?php if ((int) $h['is_active'] === 1): ?>
                                <i class="fas fa-circle-check rbs7-ec9caee1"></i>
                            <?php else: ?>
                                <i class="fas fa-circle-pause text-dim"></i>
                            <?php endif; ?>
                        </td>
                        <td class="py-2 px-3 text-xs">
                            <?php if (!empty($h['last_delivered_at'])): ?>
                                <?php $ok = preg_match('/^2/', (string) ($h['last_status'] ?? '')); ?>
                                <span style="color:<?= $ok ? '#22c55e' : '#ef4444' ?>;"><?= htmlspecialchars((string) ($h['last_status'] ?? '')) ?></span>
                                <span class="text-dim"><?= htmlspecialchars((string) $h['last_delivered_at']) ?></span>
                            <?php else: ?>
                                <span class="text-dim">—</span>
                            <?php endif; ?>
                        </td>
                        <td class="py-2 px-3 text-right">
                            <form method="POST" action="/admin/template-webhooks/<?= (int) $h['id'] ?>/test" class="inline">
                                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                <button type="submit" class="btn btn-icon btn-ghost btn-sm" title="Send test"><i class="fas fa-paper-plane text-xs"></i></button>
                            </form>
                            <button type="button" class="btn btn-icon btn-ghost btn-sm wh-edit-btn" data-hook='<?= htmlspecialchars(json_encode(['id'=>$h['id'],'name'=>$h['name'],'url'=>$h['url'],'events'=>$events,'secret'=>$h['secret'],'is_active'=>$h['is_active']])) ?>' title="Edit"><i class="fas fa-pen text-xs"></i></button>
                            <form method="POST" action="/admin/template-webhooks/<?= (int) $h['id'] ?>/delete" class="inline" onsubmit="return confirm('Delete this webhook?');">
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
    <h3 class="text-sm font-semibold mb-3"><i class="fas fa-plus mr-1 rbs7-6fb3ea64"></i> <span id="whFormTitle"><?= $p('admin.tmpl_webhooks_add') ?? 'Add webhook' ?></span></h3>
    <form method="POST" action="/admin/template-webhooks/save" id="whForm">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <input type="hidden" name="id" id="whId" value="">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-3">
            <div>
                <label class="text-xs text-dim mb-1 block">Name</label>
                <input type="text" name="name" id="whName" class="form-control form-control-sm" required maxlength="80">
            </div>
            <div>
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_webhooks_url') ?? 'URL' ?></label>
                <input type="url" name="url" id="whUrl" class="form-control form-control-sm font-mono" required placeholder="https://...">
            </div>
            <div class="md:col-span-2">
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_webhooks_events') ?? 'Events' ?></label>
                <div class="flex gap-3 flex-wrap">
                    <?php foreach ($eventOpts as $ev): ?>
                        <label class="inline-flex items-center gap-1 text-xs cursor-pointer">
                            <input type="checkbox" name="events[]" value="<?= $ev ?>" class="wh-event" data-event="<?= $ev ?>"> <?= htmlspecialchars($ev) ?>
                        </label>
                    <?php endforeach; ?>
                </div>
            </div>
            <div class="md:col-span-2">
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_webhooks_secret') ?? 'Secret (HMAC SHA-256)' ?></label>
                <input type="text" name="secret" id="whSecret" class="form-control form-control-sm font-mono" maxlength="128" placeholder="optional">
            </div>
            <label class="inline-flex items-center gap-2 cursor-pointer">
                <input type="checkbox" name="is_active" id="whActive" value="1" checked> Active
            </label>
        </div>
        <div class="flex gap-2 mt-3">
            <button type="submit" class="btn btn-primary"><i class="fas fa-save mr-1"></i> <?= $p('admin_save') ?? 'Save' ?></button>
            <button type="button" id="whCancelBtn" class="btn btn-ghost hidden"><?= $p('admin_cancel') ?? 'Cancel' ?></button>
        </div>
    </form>
</div>

<script>
(function () {
    var form = document.getElementById('whForm');
    var title = document.getElementById('whFormTitle');
    var cancel = document.getElementById('whCancelBtn');
    function clearForm() {
        document.getElementById('whId').value = '';
        document.getElementById('whName').value = '';
        document.getElementById('whUrl').value = '';
        document.getElementById('whSecret').value = '';
        document.getElementById('whActive').checked = true;
        document.querySelectorAll('.wh-event').forEach(function (c) { c.checked = false; });
        title.textContent = 'Add webhook';
        cancel.classList.add('hidden');
    }
    document.querySelectorAll('.wh-edit-btn').forEach(function (btn) {
        btn.addEventListener('click', function () {
            try {
                var h = JSON.parse(btn.dataset.hook);
                document.getElementById('whId').value = h.id;
                document.getElementById('whName').value = h.name;
                document.getElementById('whUrl').value = h.url;
                document.getElementById('whSecret').value = h.secret || '';
                document.getElementById('whActive').checked = parseInt(h.is_active, 10) === 1;
                document.querySelectorAll('.wh-event').forEach(function (c) {
                    c.checked = (h.events || []).indexOf(c.dataset.event) >= 0;
                });
                title.textContent = 'Edit webhook #' + h.id;
                cancel.classList.remove('hidden');
                form.scrollIntoView({ behavior: 'smooth' });
            } catch (e) {}
        });
    });
    cancel.addEventListener('click', clearForm);
})();
</script>
