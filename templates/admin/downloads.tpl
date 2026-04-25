<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_downloads_title'); $adminPage = 'downloads'; </rax:php>

<div class="flex flex-col gap-6">
    <!-- Breadcrumbs -->
    <nav class="text-xs text-dim">
        <a href="/admin/" class="hover:text-[var(--color-text)] transition-colors">
            <?= $p('admin_breadcrumb_dashboard') ?>
        </a>
        <span class="mx-1">/</span>
        <span class="text-[var(--color-text)]">
            <?= $p('admin_downloads_title') ?>
        </span>
    </nav>

    <h2 class="text-lg font-bold">
        <?= $p('admin_downloads_title') ?>
    </h2>

    <rax:if is="!empty($downloads)">
        <div class="card">
            <div class="card-body p-0">
                <table class="w-full text-xs">
                    <thead>
                        <tr class="text-left text-dim border-b border-[var(--color-border-dark)]">
                            <th class="px-4 py-3 font-medium">
                                <?= $p('admin_downloads_product') ?>
                            </th>
                            <th class="px-4 py-3 font-medium">
                                <?= $p('admin_compatibility_addon') ?>
                            </th>
                            <th class="px-4 py-3 font-medium">
                                <?= $p('admin_downloads_version') ?>
                            </th>
                            <th class="px-4 py-3 font-medium">
                                <?= $p('admin_downloads_date') ?>
                            </th>
                            <th class="px-4 py-3 font-medium">
                                <?= $p('admin_downloads_status') ?>
                            </th>
                        </tr>
                    </thead>
                    <tbody>
                        <rax:foreach loop="($downloads ?? []) as $dl">
                            <tr
                                class="border-b border-[var(--color-border-dark)] last:border-0 hover:bg-[var(--color-dark-hover)] transition-colors">
                                <td class="px-4 py-3 font-medium">
                                    <?= $e($dl['product_title'] ?? '') ?>
                                </td>
                                <td class="px-4 py-3">
                                    <span
                                        class="px-1.5 py-0.5 rounded-full text-[0.55rem] font-medium <?= ($dl['product_type'] ?? '') === 'core' ? 'bg-[var(--color-primary-500)]/15 text-[var(--color-primary-400)]' : (($dl['product_type'] ?? '') === 'theme' ? 'bg-[var(--color-info)]/15 text-[var(--color-info)]' : 'bg-[var(--color-dark-hover)] text-dim') ?>">
                                        <?= $e(ucfirst($dl['product_type'] ?? 'addon')) ?>
                                    </span>
                                </td>
                                <td class="px-4 py-3 font-mono">
                                    <?= $e($dl['version'] ?? '') ?>
                                </td>
                                <td class="px-4 py-3 text-dim">
                                    <?= !empty($dl['downloaded_at']) ? date('Y-m-d H:i', (int) $dl['downloaded_at']) : '' ?>
                                </td>
                                <td class="px-4 py-3">
                                    <rax:if is="($dl['status'] ?? '') === 'success'">
                                        <span class="text-[var(--color-success)]"><i
                                                class="fas fa-check-circle"></i></span>
                                    </rax:if>
                                    <rax:if is="($dl['status'] ?? '') === 'failed'">
                                        <span class="text-[var(--color-danger)]"><i
                                                class="fas fa-times-circle"></i></span>
                                    </rax:if>
                                </td>
                            </tr>
                        </rax:foreach>
                    </tbody>
                </table>
            </div>
        </div>
    </rax:if>

    <rax:if is="empty($downloads)">
        <div class="p-8 text-center rounded-xl border border-[var(--color-border-dark)] bg-[var(--color-dark-surface)]">
            <i class="fas fa-download text-3xl text-dim mb-3"></i>
            <p class="text-sm text-dim">
                <?= $p('admin_downloads_no_history') ?>
            </p>
        </div>
    </rax:if>
</div>