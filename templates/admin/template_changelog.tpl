<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = ($p('admin.tmpl_changelog_title') ?? 'Template changelog') . ' — ' . ($tmpl['title'] ?? '');
    $adminPage = 'styles';
</rax:php>

<style>
@media print {
    .no-print { display: none !important; }
    body { background: #fff !important; color: #000 !important; }
    .bg-\[var\(--color-dark-surface\)\], .card { background: #fff !important; border-color: #ccc !important; color: #000 !important; }
    a { color: #000 !important; text-decoration: underline; }
    .text-dim, .text-xs.text-dim { color: #555 !important; }
    pre, code { color: #000 !important; background: #f5f5f5 !important; }
    .badge { border: 1px solid #888; background: #fff !important; color: #000 !important; }
}
</style>

<div class="flex items-center justify-between mb-4 no-print">
    <h2 class="text-lg font-semibold">
        <i class="fas fa-clipboard-list mr-1 rbs7-6fb3ea64"></i>
        <?= $p('admin.tmpl_changelog_title') ?? 'Template changelog' ?>
    </h2>
    <div class="flex gap-2">
        <button type="button" onclick="window.print()" class="btn btn-sm btn-primary">
            <i class="fas fa-print mr-1"></i> <?= $p('admin.tmpl_changelog_print') ?? 'Print / Save as PDF' ?>
        </button>
        <a href="/admin/styles/templates/<?= (int) ($tmpl['template_id'] ?? 0) ?>/edit" class="btn btn-sm btn-ghost">
            <i class="fas fa-arrow-left mr-1"></i> Back
        </a>
    </div>
</div>

<!-- Print header -->
<div class="mb-4 pb-3 border-b border-[var(--color-border-dark)]">
    <h1 class="text-2xl font-bold mb-1"><?= htmlspecialchars((string) ($tmpl['title'] ?? '')) ?></h1>
    <div class="text-xs text-dim">
        Template #<?= (int) ($tmpl['template_id'] ?? 0) ?> ·
        Style #<?= (int) ($tmpl['style_id'] ?? 0) ?> ·
        Type: <code><?= htmlspecialchars((string) ($tmpl['type'] ?? '')) ?></code> ·
        <?= strlen((string) ($tmpl['template'] ?? '')) ?> bytes ·
        Exported: <?= date('Y-m-d H:i:s') ?>
    </div>
</div>

<div class="grid grid-cols-1 md:grid-cols-3 gap-3 mb-4">
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-3">
        <div class="text-xs text-dim mb-1">Revisions</div>
        <div class="text-lg font-bold"><?= count($history ?? []) ?></div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-3">
        <div class="text-xs text-dim mb-1">Snapshots</div>
        <div class="text-lg font-bold rbs7-bcd9f448"><?= count($snapshots ?? []) ?></div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-3">
        <div class="text-xs text-dim mb-1">Audit events</div>
        <div class="text-lg font-bold rbs7-38288887"><?= count($audit ?? []) ?></div>
    </div>
</div>

<h3 class="text-sm font-semibold mb-2 mt-6"><i class="fas fa-camera mr-1"></i> Snapshots</h3>
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden mb-4">
    <?php if (empty($snapshots)): ?>
        <div class="py-4 text-center text-dim text-xs">No snapshots.</div>
    <?php else: ?>
        <table class="w-full text-xs">
            <thead class="bg-[rgba(255,87,34,0.04)] text-dim uppercase">
                <tr><th class="text-left py-2 px-3">Date</th><th class="text-left py-2 px-3">Name</th><th class="text-left py-2 px-3">Description</th><th class="text-right py-2 px-3">Bytes</th></tr>
            </thead>
            <tbody>
                <?php foreach ($snapshots as $s): ?>
                    <tr class="border-t border-[var(--color-border-dark)]">
                        <td class="py-1.5 px-3 font-mono"><?= htmlspecialchars((string) $s['created_at']) ?></td>
                        <td class="py-1.5 px-3 font-semibold"><?= htmlspecialchars((string) $s['name']) ?></td>
                        <td class="py-1.5 px-3 text-dim"><?= htmlspecialchars((string) ($s['description'] ?? '')) ?></td>
                        <td class="py-1.5 px-3 text-right font-mono"><?= (int) $s['byte_size'] ?></td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php endif; ?>
</div>

<h3 class="text-sm font-semibold mb-2 mt-6"><i class="fas fa-clock-rotate-left mr-1"></i> Revision history</h3>
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden mb-4">
    <?php if (empty($history)): ?>
        <div class="py-4 text-center text-dim text-xs">No revisions.</div>
    <?php else: ?>
        <table class="w-full text-xs">
            <thead class="bg-[rgba(255,87,34,0.04)] text-dim uppercase">
                <tr><th class="text-left py-2 px-3">Date</th><th class="text-left py-2 px-3">Type</th><th class="text-right py-2 px-3">Byte delta</th></tr>
            </thead>
            <tbody>
                <?php foreach ($history as $h): ?>
                    <?php
                        $oldLen = strlen((string) ($h['old_template'] ?? ''));
                        $newLen = strlen((string) ($h['template'] ?? ''));
                        $delta = $newLen - $oldLen;
                    ?>
                    <tr class="border-t border-[var(--color-border-dark)]">
                        <td class="py-1.5 px-3 font-mono"><?= date('Y-m-d H:i:s', (int) ($h['edit_date'] ?? 0)) ?></td>
                        <td class="py-1.5 px-3"><code><?= htmlspecialchars((string) ($h['log_type'] ?? 'edit')) ?></code></td>
                        <td class="py-1.5 px-3 text-right font-mono" style="color:<?= $delta >= 0 ? '#22c55e' : '#ef4444' ?>;"><?= ($delta >= 0 ? '+' : '') . $delta ?></td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php endif; ?>
</div>

<h3 class="text-sm font-semibold mb-2 mt-6"><i class="fas fa-user-shield mr-1"></i> Audit events</h3>
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <?php if (empty($audit)): ?>
        <div class="py-4 text-center text-dim text-xs">No audit events.</div>
    <?php else: ?>
        <table class="w-full text-xs">
            <thead class="bg-[rgba(255,87,34,0.04)] text-dim uppercase">
                <tr><th class="text-left py-2 px-3">Date</th><th class="text-left py-2 px-3">User</th><th class="text-left py-2 px-3">Action</th><th class="text-left py-2 px-3">Data</th></tr>
            </thead>
            <tbody>
                <?php foreach ($audit as $a): ?>
                    <tr class="border-t border-[var(--color-border-dark)]">
                        <td class="py-1.5 px-3 font-mono"><?= htmlspecialchars((string) $a['created_at']) ?></td>
                        <td class="py-1.5 px-3"><?= htmlspecialchars((string) ($a['username'] ?? '#' . $a['user_id'])) ?></td>
                        <td class="py-1.5 px-3"><code><?= htmlspecialchars((string) $a['action']) ?></code></td>
                        <td class="py-1.5 px-3 font-mono text-[10px] text-dim rbs7-a7793859"><?= htmlspecialchars((string) ($a['data'] ?? '')) ?></td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php endif; ?>
</div>
