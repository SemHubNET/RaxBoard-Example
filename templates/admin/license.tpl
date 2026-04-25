<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin.license_title'); $adminPage = 'license'; </rax:php>

<div class="flex flex-col gap-6">
    <!-- Breadcrumbs -->
    <nav class="text-xs text-dim">
        <a href="/admin/"
            class="hover:text-[var(--color-text)] transition-colors"><?= $p('admin_breadcrumb_dashboard') ?></a>
        <span class="mx-1">/</span>
        <span class="text-[var(--color-text)]"><?= $p('admin_breadcrumb_license') ?></span>
    </nav>

    <div class="flex items-center justify-between">
        <div>
            <h2 class="text-lg font-bold"><?= $p('admin.license_title') ?></h2>
            <p class="text-xs text-dim mt-0.5"><?= $p('admin.license_subtitle') ?></p>
        </div>
        <a href="https://raxboard.com/support" target="_blank" class="btn btn-sm btn-ghost text-xs">
            <i class="fas fa-headset mr-1"></i> <?= $p('admin_support_link') ?>
        </a>
    </div>

    <!-- Entitlement Expiry Warning (30-day) -->
    <?php
    $expiresAt = $info['support_expires_at'] ?? ($info['expires_at'] ?? null);
    if ($expiresAt) {
        $daysLeft = (int) ((strtotime($expiresAt) - time()) / 86400);
        if ($daysLeft > 0 && $daysLeft <= 30):
            ?>
            <div
                class="p-4 rounded-xl border border-[var(--color-warning)]/30 bg-[var(--color-warning)]/5 flex items-center gap-3">
                <div class="w-8 h-8 rounded-lg bg-[var(--color-warning)]/15 flex items-center justify-center shrink-0">
                    <i class="fas fa-clock text-sm text-[var(--color-warning)]"></i>
                </div>
                <div class="flex-1 min-w-0">
                    <p class="text-sm font-medium"><?= $p('admin_license_expiry_warning') ?></p>
                    <p class="text-xs text-dim mt-0.5">
                        <?= str_replace('{days}', (string) $daysLeft, $p('admin_license_expiry_days')) ?></p>
                </div>
                <a href="https://raxboard.com/account/renew" target="_blank"
                    class="px-3 py-1.5 text-xs font-medium rounded-lg bg-[var(--color-warning)] text-black hover:opacity-90 transition-opacity shrink-0">
                    <?= $p('admin_license_renew') ?>
                </a>
            </div>
        <?php endif;
    } ?>

    <!-- Success Messages -->
    <rax:if is="isset($validated) && $validated">
        <div
            class="p-3 rounded-xl border border-[var(--color-success)]/30 bg-[var(--color-success)]/5 flex items-center gap-3">
            <i class="fas fa-check-circle text-[var(--color-success)]"></i>
            <span class="text-sm"><?= $p('admin_license_validation_success') ?></span>
        </div>
    </rax:if>
    <rax:if is="isset($tokenRegenerated) && $tokenRegenerated">
        <div
            class="p-3 rounded-xl border border-[var(--color-success)]/30 bg-[var(--color-success)]/5 flex items-center gap-3">
            <i class="fas fa-check-circle text-[var(--color-success)]"></i>
            <span class="text-sm"><?= $p('admin_license_token_regenerated') ?></span>
        </div>
    </rax:if>

    <!-- Error Message -->
    <rax:if is="isset($error) && $error">
        <div
            class="p-3 rounded-xl border border-[var(--color-danger)]/30 bg-[var(--color-danger)]/5 flex items-center gap-3">
            <i class="fas fa-times-circle text-[var(--color-danger)]"></i>
            <span class="text-sm"><?= $e($error) ?></span>
        </div>
    </rax:if>

    <!-- License Status Card -->
    <div class="card">
        <div class="card-header"><i class="fas fa-key mr-1"></i> <?= $p('admin.license_status') ?></div>
        <div class="card-body p-4">
            <rax:if is="isset($license) && ($license['has_license'] ?? false)">
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                    <!-- License Key -->
                    <div>
                        <p class="text-xs text-dim"><?= $p('admin_license_key') ?></p>
                        <p class="font-mono text-sm mt-1"><?= $e($license['license_key'] ?? '—') ?></p>
                    </div>
                    <!-- Bound Domain -->
                    <div>
                        <p class="text-xs text-dim"><?= $p('admin_license_bound_domain') ?></p>
                        <p class="text-sm font-medium mt-1"><?= $e($license['bound_domain'] ?? '—') ?></p>
                    </div>
                    <!-- Edition -->
                    <div>
                        <p class="text-xs text-dim"><?= $p('admin_license_edition') ?></p>
                        <p class="text-sm font-semibold mt-1 capitalize"><?= $e($license['edition'] ?? 'community') ?>
                        </p>
                    </div>
                    <!-- Status Badge -->
                    <div>
                        <p class="text-xs text-dim"><?= $p('admin.license_status') ?></p>
                        <div class="mt-1">
                            <rax:if is="($license['status'] ?? '') === 'active'">
                                <span
                                    class="px-2 py-0.5 text-xs font-medium rounded-full bg-[var(--color-success)]/15 text-[var(--color-success)]">
                                    <i class="fas fa-check-circle mr-1"></i><?= $p('admin_license_status_active') ?>
                                </span>
                            </rax:if>
                            <rax:if is="($license['status'] ?? '') === 'degraded'">
                                <span
                                    class="px-2 py-0.5 text-xs font-medium rounded-full bg-[var(--color-danger)]/15 text-[var(--color-danger)]">
                                    <i class="fas fa-shield-halved mr-1"></i><?= $p('admin_license_status_degraded') ?>
                                </span>
                            </rax:if>
                            <rax:if is="($license['status'] ?? '') === 'invalid'">
                                <span
                                    class="px-2 py-0.5 text-xs font-medium rounded-full bg-[var(--color-danger)]/15 text-[var(--color-danger)]">
                                    <i class="fas fa-times-circle mr-1"></i><?= $p('admin_license_status_invalid') ?>
                                </span>
                            </rax:if>
                        </div>
                    </div>
                    <!-- Last Validated -->
                    <div>
                        <p class="text-xs text-dim"><?= $p('admin_license_last_validated') ?></p>
                        <p class="text-sm mt-1"><?= $e($license['last_validated'] ?? '—') ?></p>
                    </div>
                    <!-- Days Remaining -->
                    <div>
                        <p class="text-xs text-dim"><?= $p('admin_license_days_remaining') ?></p>
                        <p
                            class="text-sm font-bold mt-1 <?= ($license['days_remaining'] ?? 0) <= 2 ? 'text-[var(--color-danger)]' : '' ?>">
                            <?= (int) ($license['days_remaining'] ?? 0) ?>
                        </p>
                    </div>
                </div>

                <!-- Support / Update Eligibility -->
                <div class="mt-5 pt-4 border-t border-[var(--color-border-dark)] grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <div class="flex items-center gap-3">
                        <rax:if is="($license['support_active'] ?? false)">
                            <span
                                class="w-8 h-8 rounded-lg bg-[var(--color-success)]/15 text-[var(--color-success)] flex items-center justify-center text-xs">
                                <i class="fas fa-headset"></i>
                            </span>
                            <div>
                                <p class="text-xs text-dim"><?= $p('admin_license_support_active') ?></p>
                                <p class="text-sm font-medium"><?= $p('admin_license_yes') ?></p>
                            </div>
                        </rax:if>
                        <rax:if is="!($license['support_active'] ?? false)">
                            <span
                                class="w-8 h-8 rounded-lg bg-[var(--color-danger)]/15 text-[var(--color-danger)] flex items-center justify-center text-xs">
                                <i class="fas fa-headset"></i>
                            </span>
                            <div>
                                <p class="text-xs text-dim"><?= $p('admin_license_support_active') ?></p>
                                <p class="text-sm font-medium text-[var(--color-danger)]"><?= $p('admin_license_no') ?>
                                </p>
                            </div>
                        </rax:if>
                    </div>
                    <div class="flex items-center gap-3">
                        <rax:if is="($license['update_active'] ?? false)">
                            <span
                                class="w-8 h-8 rounded-lg bg-[var(--color-success)]/15 text-[var(--color-success)] flex items-center justify-center text-xs">
                                <i class="fas fa-arrow-up-from-bracket"></i>
                            </span>
                            <div>
                                <p class="text-xs text-dim"><?= $p('admin_license_update_active') ?></p>
                                <p class="text-sm font-medium"><?= $p('admin_license_yes') ?></p>
                            </div>
                        </rax:if>
                        <rax:if is="!($license['update_active'] ?? false)">
                            <span
                                class="w-8 h-8 rounded-lg bg-[var(--color-danger)]/15 text-[var(--color-danger)] flex items-center justify-center text-xs">
                                <i class="fas fa-arrow-up-from-bracket"></i>
                            </span>
                            <div>
                                <p class="text-xs text-dim"><?= $p('admin_license_update_active') ?></p>
                                <p class="text-sm font-medium text-[var(--color-danger)]"><?= $p('admin_license_no') ?>
                                </p>
                            </div>
                        </rax:if>
                    </div>
                </div>

                <!-- Entitlements -->
                <rax:if is="!empty($license['entitlements'])">
                    <div class="mt-5 pt-4 border-t border-[var(--color-border-dark)]">
                        <h4 class="text-sm font-bold mb-3"><?= $p('admin_license_entitlements') ?></h4>
                        <div class="flex flex-wrap gap-2">
                            <rax:foreach loop="($license['entitlements'] ?? []) as $ent">
                                <span
                                    class="px-2.5 py-1 text-xs rounded-lg bg-[var(--color-primary-500)]/10 text-[var(--color-primary-400)] border border-[var(--color-primary-500)]/20">
                                    <i class="fas fa-check mr-1"></i>
                                    <?= $e($ent['name'] ?? ($ent['product_id'] ?? '?')) ?>
                                </span>
                            </rax:foreach>
                        </div>
                    </div>
                </rax:if>

                <!-- Actions -->
                <div class="mt-5 pt-4 border-t border-[var(--color-border-dark)] flex flex-wrap gap-3">
                    <form method="POST" action="/admin/license/validate">
                        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                        <button type="submit" class="btn btn-primary text-xs">
                            <i class="fas fa-sync-alt mr-1"></i> <?= $p('admin_license_revalidate') ?>
                        </button>
                    </form>
                    <form method="POST" action="/admin/license/regenerate-token">
                        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                        <button type="submit" class="btn btn-outline text-xs" onclick="return confirm('Are you sure?')">
                            <i class="fas fa-rotate mr-1"></i> <?= $p('admin_license_regenerate_token') ?>
                        </button>
                    </form>
                </div>
            </rax:if>

            <rax:if is="!isset($license) || !($license['has_license'] ?? false)">
                <div class="text-center py-8">
                    <i class="fas fa-key text-4xl text-dim mb-4"></i>
                    <p class="text-sm font-medium mb-1"><?= $p('admin_license_no_license') ?></p>
                    <p class="text-xs text-dim"><?= $p('admin_license_no_license_desc') ?></p>
                </div>
            </rax:if>
        </div>
    </div>

    <!-- Activate / Enter License Card -->
    <div class="card">
        <div class="card-header"><i class="fas fa-shield-halved mr-1"></i> <?= $p('admin_license_activate') ?></div>
        <div class="card-body p-4">
            <form method="POST" action="/admin/license/validate" class="flex flex-col gap-4">
                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                <div>
                    <label class="text-xs font-medium text-dim"><?= $p('admin_license_key') ?></label>
                    <input type="text" name="license_key" class="form-control text-sm mt-1"
                        placeholder="XXXX-XXXX-XXXX-XXXX" required>
                </div>
                <div>
                    <label class="text-xs font-medium text-dim"><?= $p('admin_license_bound_domain') ?></label>
                    <input type="text" name="domain" class="form-control text-sm mt-1"
                        value="<?= $e($_SERVER['HTTP_HOST'] ?? 'localhost') ?>" placeholder="example.com">
                </div>
                <div>
                    <button type="submit" class="btn btn-primary"><i class="fas fa-check mr-1"></i>
                        <?= $p('admin_license_activate') ?></button>
                </div>
            </form>
        </div>
    </div>

    <!-- Customer Portal Links -->
    <div class="card">
        <div class="card-header"><i class="fas fa-external-link mr-1"></i> <?= $p('admin_portal_account') ?></div>
        <div class="card-body p-4">
            <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
                <a href="https://raxboard.com/app/account" target="_blank" rel="noopener"
                    class="flex items-center gap-3 p-3 rounded-lg border border-[var(--color-border-dark)] hover:border-[var(--color-primary-500)]/40 transition-colors">
                    <span
                        class="w-8 h-8 rounded-lg bg-[var(--color-primary-500)]/10 text-[var(--color-primary-400)] flex items-center justify-center text-xs">
                        <i class="fas fa-user"></i>
                    </span>
                    <span class="text-sm font-medium"><?= $p('admin_portal_account') ?></span>
                </a>
                <a href="https://raxboard.com/app/downloads" target="_blank" rel="noopener"
                    class="flex items-center gap-3 p-3 rounded-lg border border-[var(--color-border-dark)] hover:border-[var(--color-primary-500)]/40 transition-colors">
                    <span
                        class="w-8 h-8 rounded-lg bg-[var(--color-primary-500)]/10 text-[var(--color-primary-400)] flex items-center justify-center text-xs">
                        <i class="fas fa-download"></i>
                    </span>
                    <span class="text-sm font-medium"><?= $p('admin_portal_downloads') ?></span>
                </a>
                <a href="https://raxboard.com/app/support" target="_blank" rel="noopener"
                    class="flex items-center gap-3 p-3 rounded-lg border border-[var(--color-border-dark)] hover:border-[var(--color-primary-500)]/40 transition-colors">
                    <span
                        class="w-8 h-8 rounded-lg bg-[var(--color-primary-500)]/10 text-[var(--color-primary-400)] flex items-center justify-center text-xs">
                        <i class="fas fa-life-ring"></i>
                    </span>
                    <span class="text-sm font-medium"><?= $p('admin_portal_support') ?></span>
                </a>
            </div>
        </div>
    </div>
</div>