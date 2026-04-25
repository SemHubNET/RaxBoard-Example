<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin.tmpl_profiling_title') ?? 'Template render profiler';
    $adminPage = 'styles';
    $ns2ms = static fn($n) => number_format($n / 1_000_000, 3);
</rax:php>

<rax:if is="isset($saved) && $saved">
    <div class="alert alert-success mb-4"><i class="fas fa-circle-check"></i> <?= htmlspecialchars((string) $saved) ?></div>
</rax:if>

<div class="flex items-center justify-between mb-4">
    <h2 class="text-lg font-semibold">
        <i class="fas fa-gauge-high mr-1 rbs7-6fb3ea64"></i>
        <?= $p('admin.tmpl_profiling_title') ?? 'Template render profiler' ?>
    </h2>
    <div class="flex gap-2">
        <?php if (!empty($enabled)): ?>
            <a href="/admin/template-profiling?enable=0" class="btn btn-sm btn-warning"><i class="fas fa-stop mr-1"></i> <?= $p('admin.tmpl_profiling_disable') ?? 'Disable profiling' ?></a>
        <?php else: ?>
            <a href="/admin/template-profiling?enable=1" class="btn btn-sm btn-primary"><i class="fas fa-play mr-1"></i> <?= $p('admin.tmpl_profiling_enable') ?? 'Enable profiling' ?></a>
        <?php endif; ?>
        <a href="/admin/template-profiling?reset=1" class="btn btn-sm btn-ghost" onclick="return confirm('Reset all profiling stats?');"><i class="fas fa-rotate-left mr-1"></i> <?= $p('admin.tmpl_profiling_reset') ?? 'Reset stats' ?></a>
        <a href="/admin/styles" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_back') ?? 'Back' ?></a>
    </div>
</div>

<div class="alert <?= !empty($enabled) ? 'alert-success' : 'alert-warning' ?> mb-4">
    <i class="fas <?= !empty($enabled) ? 'fa-circle-check' : 'fa-circle-pause' ?>"></i>
    <?= !empty($enabled)
        ? ($p('admin.tmpl_profiling_enabled_msg') ?? 'Profiling is ENABLED. Sampling every template render until disabled.')
        : ($p('admin.tmpl_profiling_disabled_msg') ?? 'Profiling is disabled. Enable to start collecting render-time stats.') ?>
</div>

<div class="grid grid-cols-1 md:grid-cols-3 gap-3 mb-4">
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="text-xs text-dim mb-1">Total renders</div>
        <div class="text-xl font-bold"><?= number_format((int) ($totalRenders ?? 0)) ?></div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="text-xs text-dim mb-1">Total render time</div>
        <div class="text-xl font-bold"><?= $ns2ms((int) ($totalNs ?? 0)) ?> ms</div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="text-xs text-dim mb-1">Templates sampled</div>
        <div class="text-xl font-bold"><?= count($rows ?? []) ?></div>
    </div>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <table class="w-full text-sm">
        <thead class="bg-[rgba(255,87,34,0.04)] text-xs text-dim uppercase">
            <tr>
                <th class="text-left py-2 px-3">Template</th>
                <th class="text-right py-2 px-3">Renders</th>
                <th class="text-right py-2 px-3">Avg (ms)</th>
                <th class="text-right py-2 px-3">Max (ms)</th>
                <th class="text-right py-2 px-3">Total (ms)</th>
                <th class="text-right py-2 px-3">Last sample</th>
            </tr>
        </thead>
        <tbody>
            <?php if (empty($rows ?? [])): ?>
                <tr><td colspan="6" class="py-8 text-center text-sm text-dim">No samples yet. Enable profiling and visit a few forum pages.</td></tr>
            <?php else: ?>
                <?php foreach ($rows as $r):
                    $avgMs = (int) $r['avg_ns'] / 1_000_000;
                    $color = $avgMs > 10 ? '#ef4444' : ($avgMs > 3 ? '#fbbf24' : '#22c55e');
                ?>
                    <tr class="border-t border-[var(--color-border-dark)] hover:bg-[rgba(255,87,34,0.02)]">
                        <td class="py-2 px-3 font-mono text-xs"><?= htmlspecialchars((string) $r['template_name']) ?></td>
                        <td class="py-2 px-3 text-right"><?= number_format((int) $r['render_count']) ?></td>
                        <td class="py-2 px-3 text-right font-bold" style="color:<?= $color ?>;"><?= $ns2ms((int) $r['avg_ns']) ?></td>
                        <td class="py-2 px-3 text-right"><?= $ns2ms((int) $r['max_ns']) ?></td>
                        <td class="py-2 px-3 text-right text-dim"><?= $ns2ms((int) $r['total_ns']) ?></td>
                        <td class="py-2 px-3 text-right text-xs text-dim"><?= htmlspecialchars((string) ($r['last_sampled_at'] ?? '')) ?></td>
                    </tr>
                <?php endforeach; ?>
            <?php endif; ?>
        </tbody>
    </table>
</div>

<p class="text-xs text-dim mt-3">
    Color coding: green ≤3ms · yellow ≤10ms · red &gt;10ms. Ordered by slowest avg first. Samples accumulated across all requests while profiling is enabled.
</p>
