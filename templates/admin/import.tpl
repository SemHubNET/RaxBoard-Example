<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin.dataimport_title'); $adminPage = 'import'; </rax:php>

<div class="flex flex-col gap-6">
    <div>
        <h2 class="text-lg font-bold"><?= $p('admin.dataimport_title') ?></h2>
        <p class="text-xs text-dim mt-0.5"><?= $p('admin.dataimport_subtitle') ?></p>
    </div>

    <rax:if is="isset($session) && $session && isset($session['status']) && $session['status'] !== 'none'">
        <div class="card">
            <div class="card-header flex items-center justify-between">
                <span><i class="fas fa-sync-alt mr-1"></i> <?= $p('admin.dataimport_title') ?></span>
                <rax:if is="($session['status'] ?? '') === 'running'">
                    <span class="badge badge-warning animate-pulse">Running</span>
                    <rax:elseif is="($session['status'] ?? '') === 'completed'" />
                    <span class="badge badge-success">Completed</span>
                    <rax:else />
                    <span class="badge badge-info"><?= $e(ucfirst($session['status'] ?? '')) ?></span>
                </rax:if>
            </div>
            <div class="card-body p-4">
                <div class="grid grid-cols-1 sm:grid-cols-3 gap-4 text-sm">
                    <div>
                        <p class="text-xs text-dim">Provider</p>
                        <p class="font-medium mt-1"><?= $e(ucfirst($session['provider'] ?? '—')) ?></p>
                    </div>
                    <div>
                        <p class="text-xs text-dim">Step</p>
                        <p class="font-medium mt-1"><?= $e($session['current_step'] ?? '—') ?></p>
                    </div>
                    <div>
                        <p class="text-xs text-dim">Last ID</p>
                        <p class="font-medium mt-1"><?= $e($session['last_processed_id'] ?? '—') ?></p>
                    </div>
                </div>
                <rax:if is="($session['status'] ?? '') === 'running'">
                    <div class="mt-4">
                        <div class="w-full h-2 bg-white/10 rounded-full overflow-hidden">
                            <div class="h-full bg-[var(--color-primary-500)] rounded-full animate-pulse rbs7-c07c0f48"
                               >
                            </div>
                        </div>
                    </div>
                    <script>setTimeout(function () { location.reload(); }, 5000);</script>
                </rax:if>
            </div>
        </div>
    </rax:if>

    <div class="card">
        <div class="card-header"><i class="fas fa-file-import mr-1"></i> <?= $p('admin.dataimport_start') ?></div>
        <div class="card-body p-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 mb-4">
                <rax:foreach loop="$providers as $key => $name">
                    <div class="p-4 border border-[var(--color-border-dark)] rounded-lg hover:border-[var(--color-primary-500)] transition-colors cursor-pointer"
                        x-data="{ loading: false }"
                        @click="raxConfirm('Start <?= $e($name) ?> import?').then(ok=>{if(ok){loading=true;startImport('<?= $e($key) ?>')}})">
                        <div class="flex items-center gap-3">
                            <div
                                class="w-10 h-10 rounded-lg bg-[var(--color-primary-500)]/20 flex items-center justify-center">
                                <i class="fas fa-database text-[var(--color-primary-500)]"></i>
                            </div>
                            <div>
                                <p class="font-semibold text-sm"><?= $e($name) ?></p>
                            </div>
                            <div class="ml-auto" x-show="loading" x-cloak>
                                <i class="fas fa-spinner fa-spin text-[var(--color-primary-500)]"></i>
                            </div>
                        </div>
                    </div>
                </rax:foreach>
            </div>
        </div>
    </div>
</div>

<script>
    async function startImport(provider) {
        const csrfToken = document.querySelector('meta[name="csrf-token"]')?.content ||
            document.querySelector('input[name="_csrf_token"]')?.value || '';
        try {
            const res = await fetch('/admin/import/start', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                    'X-CSRF-TOKEN': csrfToken
                },
                body: 'provider=' + encodeURIComponent(provider) + '&_csrf_token=' + encodeURIComponent(csrfToken)
            });
            const data = await res.json();
            if (data.success) {
                location.reload();
            } else {
                showToast('Error: ' + (data.error || 'Unknown error'), 'error');
            }
        } catch (e) {
            showToast('Connection error: ' + e.message, 'error');
        }
    }
</script>