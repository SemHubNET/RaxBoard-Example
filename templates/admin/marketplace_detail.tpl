<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_marketplace_detail'); $adminPage = 'marketplace'; </rax:php>

<div class="flex flex-col gap-6">
    <div class="flex items-center gap-3">
        <a href="/admin/marketplace" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left"></i></a>
        <h2 class="text-lg font-bold"><?= $e($product['title'] ?? '') ?></h2>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <!-- Main Content -->
        <div class="lg:col-span-2 flex flex-col gap-4">
            <!-- Thumbnail -->
            <rax:if is="!empty($product['thumbnail_url'])">
                <div class="rounded-xl overflow-hidden border border-[var(--color-border-dark)]">
                    <img src="<?= $e($product['thumbnail_url'] ?? '') ?>" alt="" class="w-full object-cover max-h-64">
                </div>
            </rax:if>

            <!-- Description -->
            <div class="card">
                <div class="card-header"><?= $p('admin_marketplace_description') ?></div>
                <div class="card-body p-4 text-sm text-dim leading-relaxed">
                    <?= nl2br($e($product['description'] ?? '')) ?>
                </div>
            </div>

            <!-- Changelog -->
            <rax:if is="!empty($product['changelog'])">
                <div class="card">
                    <div class="card-header"><?= $p('admin_changelog_title') ?></div>
                    <div class="card-body p-4 text-sm text-dim leading-relaxed font-mono">
                        <?= nl2br($e($product['changelog'] ?? '')) ?>
                    </div>
                </div>
            </rax:if>
        </div>

        <!-- Sidebar -->
        <div class="flex flex-col gap-4">
            <!-- State Card -->
            <div class="card">
                <div class="card-body p-4 flex flex-col gap-3">
                    <!-- Price -->
                    <div class="text-center">
                        <span
                            class="text-2xl font-bold <?= ($product['is_free'] ?? false) ? 'text-[var(--color-success)]' : '' ?>">
                            <?= $e($product['price_formatted'] ?? 'Free') ?>
                        </span>
                    </div>

                    <!-- State Badges -->
                    <div class="flex flex-wrap gap-2 justify-center">
                        <rax:if is="($product['is_installed'] ?? false)">
                            <span
                                class="px-2 py-1 text-xs font-medium rounded-lg bg-[var(--color-success)]/15 text-[var(--color-success)]">
                                <i class="fas fa-check-circle mr-1"></i><?= $p('admin_marketplace_installed') ?>
                            </span>
                        </rax:if>
                        <rax:if is="($product['is_owned'] ?? false) && !($product['is_free'] ?? false)">
                            <span
                                class="px-2 py-1 text-xs font-medium rounded-lg bg-[var(--color-primary-500)]/15 text-[var(--color-primary-400)]">
                                <i class="fas fa-ticket mr-1"></i><?= $p('admin_marketplace_owned') ?>
                            </span>
                        </rax:if>
                        <rax:if is="($product['update_available'] ?? false)">
                            <span
                                class="px-2 py-1 text-xs font-medium rounded-lg bg-[var(--color-warning)]/15 text-[var(--color-warning)]">
                                <i class="fas fa-arrow-up mr-1"></i><?= $p('admin_marketplace_update_available') ?>
                            </span>
                        </rax:if>
                        <rax:if is="!($product['is_compatible'] ?? true)">
                            <span
                                class="px-2 py-1 text-xs font-medium rounded-lg bg-[var(--color-danger)]/15 text-[var(--color-danger)]">
                                <i
                                    class="fas fa-exclamation-triangle mr-1"></i><?= $e($product['incompatibility_reason'] ?? '') ?>
                            </span>
                        </rax:if>
                    </div>

                    <!-- Action Buttons -->
                    <rax:if is="($product['can_install'] ?? false)">
                        <form method="POST" action="/admin/marketplace/<?= (int) ($product['id'] ?? 0) ?>/install">
                            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                            <button type="submit" class="btn btn-primary w-full">
                                <i class="fas fa-download mr-1"></i> <?= $p('admin_marketplace_install') ?>
                            </button>
                        </form>
                    </rax:if>
                    <rax:if is="($product['can_update'] ?? false)">
                        <form method="POST" action="/admin/marketplace/<?= (int) ($product['id'] ?? 0) ?>/install">
                            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                            <button type="submit" class="btn btn-primary w-full">
                                <i class="fas fa-arrow-up mr-1"></i> <?= $p('admin_marketplace_update_now') ?>
                            </button>
                        </form>
                    </rax:if>
                    <rax:if is="!($product['is_owned'] ?? false) && !($product['is_free'] ?? false)">
                        <a href="https://raxboard.com/marketplace/<?= (int) ($product['id'] ?? 0) ?>" target="_blank"
                            rel="noopener" class="btn btn-outline w-full text-center">
                            <i class="fas fa-cart-shopping mr-1"></i> <?= $p('admin_marketplace_purchase') ?>
                        </a>
                    </rax:if>
                </div>
            </div>

            <!-- Info Card -->
            <div class="card">
                <div class="card-header"><?= $p('admin_marketplace_info') ?></div>
                <div class="card-body p-4">
                    <div class="space-y-3 text-xs">
                        <div class="flex justify-between">
                            <span class="text-dim"><?= $p('admin_marketplace_version') ?></span>
                            <span class="font-mono font-medium"><?= $e($product['version'] ?? '') ?></span>
                        </div>
                        <rax:if is="($product['is_installed'] ?? false) && !empty($product['installed_version'])">
                            <div class="flex justify-between">
                                <span class="text-dim"><?= $p('admin_marketplace_installed_version') ?></span>
                                <span
                                    class="font-mono font-medium"><?= $e($product['installed_version'] ?? '') ?></span>
                            </div>
                        </rax:if>
                        <div class="flex justify-between">
                            <span class="text-dim"><?= $p('admin_marketplace_vendor') ?></span>
                            <span class="font-medium"><?= $e($product['vendor'] ?? '') ?></span>
                        </div>
                        <div class="flex justify-between">
                            <span class="text-dim"><?= $p('admin_marketplace_type') ?></span>
                            <span class="font-medium capitalize"><?= $e($product['type'] ?? '') ?></span>
                        </div>
                        <div class="flex justify-between">
                            <span class="text-dim"><?= $p('admin_marketplace_rating') ?></span>
                            <span class="font-medium"><i class="fas fa-star text-[var(--color-warning)] mr-0.5"></i>
                                <?= number_format($product['avg_rating'] ?? 0, 1) ?></span>
                        </div>
                        <div class="flex justify-between">
                            <span class="text-dim"><?= $p('admin_marketplace_downloads') ?></span>
                            <span class="font-medium"><?= number_format($product['install_count'] ?? 0) ?></span>
                        </div>
                        <rax:if is="!empty($product['released_at'])">
                            <div class="flex justify-between">
                                <span class="text-dim"><?= $p('admin_marketplace_released') ?></span>
                                <span class="font-medium"><?= $e($product['released_at'] ?? '') ?></span>
                            </div>
                        </rax:if>
                    </div>
                </div>
            </div>

            <!-- Compatibility Card -->
            <div class="card">
                <div class="card-header"><?= $p('admin_marketplace_compatibility') ?></div>
                <div class="card-body p-4">
                    <div class="space-y-2 text-xs">
                        <div class="flex items-center justify-between">
                            <span class="text-dim"><?= $p('admin_marketplace_min_forum') ?></span>
                            <span class="font-mono"><?= $e($product['min_forum_version'] ?? '1.0.0') ?></span>
                        </div>
                        <rax:if is="!empty($product['max_forum_version'])">
                            <div class="flex items-center justify-between">
                                <span class="text-dim"><?= $p('admin_marketplace_max_forum') ?></span>
                                <span class="font-mono"><?= $e($product['max_forum_version'] ?? '') ?></span>
                            </div>
                        </rax:if>
                        <div class="flex items-center justify-between">
                            <span class="text-dim"><?= $p('admin_marketplace_min_php') ?></span>
                            <span class="font-mono"><?= $e($product['min_php_version'] ?? '8.0') ?></span>
                        </div>
                        <div class="flex items-center justify-between">
                            <span class="text-dim"><?= $p('admin_marketplace_status') ?></span>
                            <rax:if is="($product['is_compatible'] ?? true)">
                                <span class="text-[var(--color-success)]"><i
                                        class="fas fa-check-circle mr-1"></i><?= $p('admin_marketplace_compatible') ?></span>
                            </rax:if>
                            <rax:if is="!($product['is_compatible'] ?? true)">
                                <span class="text-[var(--color-danger)]"><i
                                        class="fas fa-times-circle mr-1"></i><?= $p('admin_marketplace_incompatible') ?></span>
                            </rax:if>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Support Card -->
            <rax:if is="($product['support_entitled'] ?? false)">
                <div class="card">
                    <div class="card-body p-3 flex items-center gap-2 text-xs text-[var(--color-success)]">
                        <i class="fas fa-headset"></i>
                        <span><?= $p('admin_marketplace_support_active') ?></span>
                    </div>
                </div>
            </rax:if>
        </div>
    </div>
</div>