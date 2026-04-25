<rax:extends template="admin/layout" />

<rax:php>
    $styleId = (int) ($style['id'] ?? 0);
    $pageTitle = ($p('admin.tmpl_health_title') ?? 'Template health dashboard') . ' — ' . htmlspecialchars($style['title'] ?? '');
    $adminPage = 'styles';

    $avg = (int) ($aggregate['avg_score'] ?? 0);
    $avgColor = $avg >= 80 ? '#22c55e' : ($avg >= 60 ? '#fbbf24' : '#ef4444');
</rax:php>

<div class="flex items-center justify-between mb-4">
    <h2 class="text-lg font-semibold">
        <i class="fas fa-heart-pulse mr-1 rbs7-6fb3ea64"></i>
        <?= $p('admin.tmpl_health_title') ?? 'Template health dashboard' ?>
    </h2>
    <a href="/admin/styles/<?= $styleId ?>/templates" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_back') ?? 'Back' ?></a>
</div>

<div class="grid grid-cols-1 md:grid-cols-6 gap-3 mb-4">
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4 md:col-span-2">
        <div class="text-xs text-dim uppercase font-semibold mb-1"><?= $p('admin.tmpl_health_overall') ?? 'Overall score' ?></div>
        <div style="font-size:2.4rem;font-weight:700;color:<?= $avgColor ?>;"><?= $avg ?><span class="rbs7-88ac7d8d">/100</span></div>
        <div class="text-xs text-dim mt-1"><?= (int) $aggregate['total'] ?> templates</div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="text-xs text-dim mb-1">Modified</div>
        <div class="text-xl font-bold"><?= (int) $aggregate['modified'] ?></div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="text-xs text-dim mb-1">With docs</div>
        <div class="text-xl font-bold rbs7-ec9caee1"><?= (int) $aggregate['with_docs'] ?></div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="text-xs text-dim mb-1">With snapshots</div>
        <div class="text-xl font-bold rbs7-bcd9f448"><?= (int) $aggregate['with_snapshots'] ?></div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="text-xs text-dim mb-1">Core drift</div>
        <div class="text-xl font-bold" style="color:<?= ((int) $aggregate['core_drift']) > 0 ? '#ef4444' : '#94a3b8' ?>;"><?= (int) $aggregate['core_drift'] ?></div>
    </div>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <table class="w-full text-sm">
        <thead class="bg-[rgba(255,87,34,0.04)] text-xs text-dim uppercase">
            <tr>
                <th class="text-left py-2 px-3 w-16">Score</th>
                <th class="text-left py-2 px-3">Template</th>
                <th class="text-left py-2 px-3">Type</th>
                <th class="text-center py-2 px-3">Docs</th>
                <th class="text-center py-2 px-3">Snaps</th>
                <th class="text-center py-2 px-3">Drift</th>
                <th class="text-center py-2 px-3">Disabled</th>
                <th class="text-right py-2 px-3">Age</th>
            </tr>
        </thead>
        <tbody>
            <?php foreach ($items as $it): ?>
                <?php
                    $c = $it['score'] >= 80 ? '#22c55e' : ($it['score'] >= 60 ? '#fbbf24' : '#ef4444');
                ?>
                <tr class="border-t border-[var(--color-border-dark)] hover:bg-[rgba(255,87,34,0.02)]">
                    <td class="py-2 px-3">
                        <span class="badge" style="background:<?= $c ?>22;color:<?= $c ?>;font-weight:700;"><?= $it['score'] ?></span>
                    </td>
                    <td class="py-2 px-3">
                        <a href="/admin/styles/templates/<?= $it['template_id'] ?>/edit" class="font-mono text-xs hover:underline rbs7-6fb3ea64">
                            <?= htmlspecialchars($it['title']) ?>
                        </a>
                    </td>
                    <td class="py-2 px-3">
                        <span class="badge text-[0.6rem] rbs7-a375076a"><?= htmlspecialchars($it['type']) ?></span>
                    </td>
                    <td class="py-2 px-3 text-center">
                        <?php if ($it['has_docs']): ?>
                            <i class="fas fa-circle-check rbs7-ec9caee1"></i>
                        <?php else: ?>
                            <i class="fas fa-minus text-dim"></i>
                        <?php endif; ?>
                    </td>
                    <td class="py-2 px-3 text-center">
                        <?= $it['snapshots'] > 0 ? '<span class="rbs7-a4321c16">' . $it['snapshots'] . '</span>' : '<span class="text-dim">0</span>' ?>
                    </td>
                    <td class="py-2 px-3 text-center">
                        <?php if ($it['core_drift']): ?>
                            <i class="fas fa-arrow-up-right-dots rbs7-c9e34862" title="Core upgraded since override"></i>
                        <?php else: ?>
                            <i class="fas fa-minus text-dim"></i>
                        <?php endif; ?>
                    </td>
                    <td class="py-2 px-3 text-center">
                        <?php if ($it['disabled']): ?>
                            <i class="fas fa-circle-pause rbs7-8cd4ae71"></i>
                        <?php else: ?>
                            <i class="fas fa-minus text-dim"></i>
                        <?php endif; ?>
                    </td>
                    <td class="py-2 px-3 text-right text-xs text-dim"><?= $it['age_days'] ?>d</td>
                </tr>
            <?php endforeach; ?>
        </tbody>
    </table>
</div>

<p class="text-xs text-dim mt-3">
    Lower scores indicate templates that may need attention. Score considers: missing docs on modified templates (-20), core drift (-25), no snapshots on modified templates (-10), disabled overrides (-15), stale age >1y (-5). Docs bonus +5.
</p>
