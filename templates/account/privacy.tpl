<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('settings_privacy'); $activePage = 'privacy'; </rax:php>

<div class="flex gap-8 rbs7-b1d9891f">
    <?php $activePage = 'privacy'; ?>
    <rax:include template="partials/account_sidebar" />

    <div class="flex-1 min-w-0">
        <div class="mb-6">
            <h1 class="text-2xl font-semibold mb-1 rbs7-7bb0102d">
                <?= $p('settings_privacy') ?>
            </h1>
            <p class="text-sm rbs7-8c2f1735">
                <?= $p('privacy_page_desc') ?>
            </p>
        </div>

        <div class="space-y-6">
            <!-- Data Export -->
            <div class="rounded-xl overflow-hidden rbs7-b2d3daea"
               >
                <div class="px-6 py-4 flex items-center gap-2 rbs7-fedef8fa">
                    <i class="fas fa-download rbs7-287993c1"></i>
                    <h3 class="font-semibold text-sm rbs7-7bb0102d">
                        <?= $p('privacy_data_export') ?>
                    </h3>
                </div>
                <div class="p-6">
                    <div class="flex items-start gap-4">
                        <div class="w-12 h-12 rounded-xl flex items-center justify-center shrink-0 rbs7-1c08dc5f"
                           >
                            <i class="fas fa-file-archive rbs7-a6510e5c"></i>
                        </div>
                        <div class="flex-1">
                            <p class="text-sm mb-4 rbs7-8c2f1735">
                                <?= $p('privacy_data_export_desc') ?>
                            </p>
                            <div x-data="{ loading: false, done: false, error: '' }">
                                <button type="button" class="btn btn-primary text-sm" x-show="!done" :disabled="loading"
                                    @click="loading=true; error='';
                                        fetch('/account/data-export')
                                        .then(r=>r.json())
                                        .then(d=>{loading=false; if(d.success){done=true}else{error=d.error||'Failed'}})
                                        .catch(()=>{loading=false; error='Request failed'})">
                                    <i class="fas fa-download mr-1.5" x-show="!loading"></i>
                                    <i class="fas fa-spinner fa-spin mr-1.5" x-show="loading"></i>
                                    <span
                                        x-text="loading ? '<?= $p('privacy_exporting') ?>' : '<?= $p('privacy_request_export') ?>'"></span>
                                </button>
                                <div x-show="done" class="flex items-center gap-2 text-sm rbs7-6e17958f"
                                   >
                                    <i class="fas fa-check-circle"></i>
                                    <?= $p('privacy_export_success') ?>
                                </div>
                                <div x-show="error" class="flex items-center gap-2 text-sm mt-2 rbs7-a7ceb264"
                                   >
                                    <i class="fas fa-exclamation-circle"></i> <span x-text="error"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Account Deletion -->
            <div class="rounded-xl overflow-hidden rbs7-6671177a"
               >
                <div class="px-6 py-4 flex items-center gap-2 rbs7-5264ff2d"
                   >
                    <i class="fas fa-exclamation-triangle rbs7-12df942f"></i>
                    <h3 class="font-semibold text-sm rbs7-a7ceb264">
                        <?= $p('privacy_danger_zone') ?>
                    </h3>
                </div>
                <div class="p-6 rbs7-9da1cadd">
                    <div class="flex items-start gap-4">
                        <div class="w-12 h-12 rounded-xl flex items-center justify-center shrink-0 rbs7-7e92767b"
                           >
                            <i class="fas fa-user-times rbs7-1c9b7005"></i>
                        </div>
                        <div class="flex-1">
                            <h4 class="font-medium text-sm mb-1 rbs7-7bb0102d">
                                <?= $p('privacy_delete_account') ?>
                            </h4>
                            <p class="text-sm mb-4 rbs7-8c2f1735">
                                <?= $p('privacy_delete_account_desc') ?>
                            </p>

                            <div x-data="{ showConfirm: false, password: '', loading: false, error: '' }">
                                <button type="button" class="btn text-sm rbs7-5a43f9f2" x-show="!showConfirm"
                                    @click="showConfirm = true"
                                   >
                                    <i class="fas fa-trash mr-1.5"></i>
                                    <?= $p('privacy_delete_account_btn') ?>
                                </button>

                                <div x-show="showConfirm" x-transition class="space-y-3 p-4 rounded-lg rbs7-8c9bba29"
                                   >
                                    <p class="text-sm font-medium rbs7-a7ceb264">
                                        <i class="fas fa-exclamation-triangle mr-1"></i>
                                        <?= $p('privacy_delete_confirm_text') ?>
                                    </p>
                                    <div>
                                        <label class="block text-sm font-medium mb-1.5 rbs7-7bb0102d"
                                           >
                                            <?= $p('privacy_enter_password') ?>
                                        </label>
                                        <input type="password" x-model="password" required
                                            class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                                           >
                                    </div>
                                    <div class="flex items-center gap-3">
                                        <button type="button" class="btn text-sm rbs7-f209ed47" :disabled="loading || !password"
                                            @click="loading=true; error='';
                                                fetch('/account/delete', {method:'POST', headers:{'Content-Type':'application/x-www-form-urlencoded'}, body:'_csrf_token=<?= htmlspecialchars($csrf_token ?? '') ?>&password='+encodeURIComponent(password)})
                                                .then(r=>r.json())
                                                .then(d=>{loading=false; if(d.success){window.location='/'} else{error=d.error||'Failed'}})
                                                .catch(()=>{loading=false; error='Request failed'})"
                                           >
                                            <i class="fas fa-trash mr-1.5" x-show="!loading"></i>
                                            <i class="fas fa-spinner fa-spin mr-1.5" x-show="loading"></i>
                                            <?= $p('privacy_confirm_delete') ?>
                                        </button>
                                        <button type="button" @click="showConfirm=false; password=''; error=''"
                                            class="btn text-sm rbs7-43b767f0"
                                           >
                                            <?= $p('privacy_cancel') ?>
                                        </button>
                                    </div>
                                    <div x-show="error" class="flex items-center gap-2 text-sm rbs7-a7ceb264"
                                       >
                                        <i class="fas fa-times-circle"></i> <span x-text="error"></span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>