<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('settings_edit_profile'); $activePage = 'profile'; </rax:php>

<div class="flex gap-8 rbs7-b1d9891f">
    <?php $activePage = 'profile'; ?>
    <rax:include template="partials/account_sidebar" />

    <div class="flex-1 min-w-0">
        <!-- Page Header -->
        <div class="mb-6">
            <h1 class="text-2xl font-semibold mb-1 rbs7-7bb0102d"><?= $p('settings_edit_profile') ?>
            </h1>
            <p class="text-sm rbs7-8c2f1735"><?= $p('settings_profile_desc') ?></p>
        </div>

        <!-- Alerts -->
        <?php if (!empty($success)): ?>
            <div class="rounded-xl p-4 mb-6 flex items-center gap-3 rbs7-9ac95e07"
               >
                <div class="w-8 h-8 rounded-full flex items-center justify-center shrink-0 rbs7-18767fcb"
                   >
                    <i class="fas fa-check text-white rbs7-2115502d"></i>
                </div>
                <p class="text-sm font-medium rbs7-6e17958f"><?= $p('settings_profile_saved') ?></p>
            </div>
        <?php endif; ?>
        <?php if (!empty($errors)): ?>
            <div class="rounded-xl p-4 mb-6 rbs7-2a4aad68"
               >
                <?php foreach ((array) $errors as $err): ?>
                    <p class="text-sm flex items-center gap-2 rbs7-a7ceb264"><i
                            class="fas fa-exclamation-circle"></i> <?= htmlspecialchars($err) ?></p>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>

        <form action="/account/profile" method="post" enctype="multipart/form-data" class="space-y-6">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

            <!-- Avatar Section -->
            <div class="rounded-xl overflow-hidden rbs7-b2d3daea"
               >
                <div class="px-6 py-4 flex items-center gap-2 rbs7-fedef8fa">
                    <i class="fas fa-camera rbs7-287993c1"></i>
                    <h3 class="font-semibold text-sm rbs7-7bb0102d"><?= $p('settings_avatar') ?>
                    </h3>
                </div>
                <div class="p-6">
                    <?php
                    $avatarUrl = $user->avatarUrl ?? $user->avatar_url ?? '';
                    $uname = $user->username ?? '';
                    $initial = strtoupper(mb_substr($uname, 0, 1));
                    ?>
                    <div class="flex items-center gap-6">
                        <div class="relative group">
                            <?php if ($avatarUrl): ?>
                                <img src="<?= htmlspecialchars($avatarUrl) ?>" alt=""
                                    class="w-24 h-24 rounded-2xl object-cover rbs7-2913984a">
                            <?php else: ?>
                                <div class="w-24 h-24 rounded-2xl flex items-center justify-center text-white text-3xl font-bold rbs7-848fd6dd"
                                   >
                                    <?= $initial ?>
                                </div>
                            <?php endif; ?>
                            <div class="absolute inset-0 rounded-2xl flex items-center justify-center opacity-0 group-hover:opacity-100 transition-opacity rbs7-b860f3b9"
                               >
                                <i class="fas fa-camera text-white"></i>
                            </div>
                        </div>
                        <div class="space-y-2">
                            <div>
                                <label class="btn text-sm cursor-pointer inline-flex items-center rbs7-9538a4d3"
                                   >
                                    <i class="fas fa-upload mr-1.5"></i> <?= $p('settings_change_avatar') ?>
                                    <input type="file" name="avatar" accept="image/*" class="hidden"
                                        id="avatarFileInput"
                                        onchange="var f=this.files[0]; if(f){var dt=new DataTransfer(); dt.items.add(f); var hf=document.createElement('input'); hf.type='file'; hf.name='avatar'; hf.files=dt.files; document.getElementById('avatarUploadForm').appendChild(hf); document.getElementById('avatarUploadForm').submit();}">
                                </label>
                            </div>
                            <?php if ($avatarUrl): ?>
                                <button type="button" class="text-xs rbs7-92a38ff4"
                                   
                                    onclick="if(confirm('Remove avatar?')){document.getElementById('removeAvatarForm').submit()}"><i
                                        class="fas fa-trash mr-1"></i><?= $p('settings_remove_avatar') ?></button>
                            <?php endif; ?>
                            <p class="text-xs rbs7-8c2f1735">
                                <?= $p('settings_avatar_formats') ?>
                            </p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Basic Information -->
            <div class="rounded-xl overflow-hidden rbs7-b2d3daea"
               >
                <div class="px-6 py-4 flex items-center gap-2 rbs7-fedef8fa">
                    <i class="fas fa-id-card rbs7-287993c1"></i>
                    <h3 class="font-semibold text-sm rbs7-7bb0102d"><?= $p('settings_basic_info') ?>
                    </h3>
                </div>
                <div class="p-6 space-y-5">
                    <!-- Username (readonly) -->
                    <div>
                        <label class="block text-sm font-medium mb-1.5 rbs7-7bb0102d"
                           ><?= $p('settings_username') ?></label>
                        <div class="relative">
                            <input type="text" value="<?= htmlspecialchars($user->username ?? '') ?>" disabled
                                class="w-full h-11 px-4 pr-10 rounded-lg text-sm rbs7-d8af3f2c"
                               >
                            <i class="fas fa-lock absolute right-3.5 top-1/2 -translate-y-1/2 rbs7-d8df4657"
                               ></i>
                        </div>
                        <p class="text-xs mt-1 rbs7-8c2f1735">
                            <?= $p('settings_username_readonly') ?>
                        </p>
                    </div>

                    <!-- Custom Title -->
                    <div>
                        <label class="block text-sm font-medium mb-1.5 rbs7-7bb0102d"
                           ><?= $p('settings_custom_title') ?></label>
                        <input type="text" name="custom_title"
                            value="<?= htmlspecialchars($user->custom_title ?? $user->customTitle ?? '') ?>"
                            placeholder="<?= $p('settings_custom_title_placeholder') ?>"
                            class="w-full h-11 px-4 rounded-lg text-sm outline-none transition-all rbs7-c8793664"
                           
                            onfocus="this.style.borderColor='var(--primary)';this.style.boxShadow='0 0 0 3px color-mix(in srgb, var(--primary) 10%, transparent)'"
                            onblur="this.style.borderColor='var(--border)';this.style.boxShadow='none'">
                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                        <!-- Location -->
                        <div>
                            <label class="block text-sm font-medium mb-1.5 rbs7-7bb0102d">
                                <i class="fas fa-map-marker-alt mr-1 rbs7-d8df4657"
                                   ></i>
                                <?= $p('settings_location') ?>
                            </label>
                            <input type="text" name="location" value="<?= htmlspecialchars($user->location ?? '') ?>"
                                placeholder="<?= $p('settings_location_placeholder') ?>"
                                class="w-full h-11 px-4 rounded-lg text-sm outline-none transition-all rbs7-c8793664"
                               
                                onfocus="this.style.borderColor='var(--primary)';this.style.boxShadow='0 0 0 3px color-mix(in srgb, var(--primary) 10%, transparent)'"
                                onblur="this.style.borderColor='var(--border)';this.style.boxShadow='none'">
                        </div>

                        <!-- Website -->
                        <div>
                            <label class="block text-sm font-medium mb-1.5 rbs7-7bb0102d">
                                <i class="fas fa-globe mr-1 rbs7-d8df4657"
                                   ></i>
                                <?= $p('settings_website') ?>
                            </label>
                            <input type="url" name="website" value="<?= htmlspecialchars($user->website ?? '') ?>"
                                placeholder="https://"
                                class="w-full h-11 px-4 rounded-lg text-sm outline-none transition-all rbs7-c8793664"
                               
                                onfocus="this.style.borderColor='var(--primary)';this.style.boxShadow='0 0 0 3px color-mix(in srgb, var(--primary) 10%, transparent)'"
                                onblur="this.style.borderColor='var(--border)';this.style.boxShadow='none'">
                        </div>
                    </div>

                    <!-- Date of Birth -->
                    <div>
                        <label class="block text-sm font-medium mb-1.5 rbs7-7bb0102d">
                            <i class="fas fa-birthday-cake mr-1 rbs7-d8df4657"
                               ></i>
                            <?= $p('settings_dob') ?>
                        </label>
                        <input type="date" name="dob" value="<?= htmlspecialchars($user->dob ?? '') ?>"
                            class="w-full h-11 px-4 rounded-lg text-sm outline-none transition-all rbs7-c8793664"
                           
                            onfocus="this.style.borderColor='var(--primary)'"
                            onblur="this.style.borderColor='var(--border)'">
                    </div>

                    <!-- About / Bio -->
                    <div>
                        <label class="block text-sm font-medium mb-1.5 rbs7-7bb0102d"
                           ><?= $p('settings_about') ?></label>
                        <textarea name="about" rows="3" placeholder="<?= $p('settings_about_placeholder') ?>"
                            class="w-full rounded-lg text-sm outline-none resize-none p-4 transition-all rbs7-3423e51e"
                           
                            onfocus="this.style.borderColor='var(--primary)';this.style.boxShadow='0 0 0 3px color-mix(in srgb, var(--primary) 10%, transparent)'"
                            onblur="this.style.borderColor='var(--border)';this.style.boxShadow='none'"><?= htmlspecialchars($user->about ?? '') ?></textarea>
                    </div>

                    <!-- Signature -->
                    <div>
                        <label class="block text-sm font-medium mb-1.5 rbs7-7bb0102d"
                           ><?= $p('settings_signature') ?></label>
                        <textarea name="signature" rows="2" placeholder="<?= $p('settings_signature_placeholder') ?>"
                            class="w-full rounded-lg text-sm outline-none resize-none p-4 transition-all rbs7-3423e51e"
                           
                            onfocus="this.style.borderColor='var(--primary)'"
                            onblur="this.style.borderColor='var(--border)'"><?= htmlspecialchars($user->signature ?? '') ?></textarea>
                    </div>
                </div>
            </div>

            <!-- Custom Fields -->
            <?php if (!empty($registrationFields)): ?>
                <div class="rounded-xl overflow-hidden rbs7-b2d3daea"
                   >
                    <div class="px-6 py-4 flex items-center gap-2 rbs7-fedef8fa">
                        <i class="fas fa-list-alt rbs7-287993c1"></i>
                        <h3 class="font-semibold text-sm rbs7-7bb0102d">
                            <?= $p('settings_additional_info') ?>
                        </h3>
                    </div>
                    <div class="p-6 space-y-4">
                        <?php foreach ($registrationFields as $field):
                            $fId = $field->id ?? $field->field_id ?? 0;
                            $fTitle = $field->title ?? $field->name ?? '';
                            $fType = $field->field_type ?? 'text';
                            $fValue = $fieldValues[$fId] ?? '';
                            ?>
                            <div>
                                <label class="block text-sm font-medium mb-1.5 rbs7-7bb0102d"
                                   ><?= htmlspecialchars($fTitle) ?></label>
                                <?php if ($fType === 'textarea'): ?>
                                    <textarea name="custom_fields[<?= (int) $fId ?>]" rows="3"
                                        class="w-full rounded-lg text-sm outline-none resize-none p-3 transition-all rbs7-c8793664"
                                       
                                        onfocus="this.style.borderColor='var(--primary)'"
                                        onblur="this.style.borderColor='var(--border)'"><?= htmlspecialchars($fValue) ?></textarea>
                                <?php else: ?>
                                    <input type="text" name="custom_fields[<?= (int) $fId ?>]"
                                        value="<?= htmlspecialchars($fValue) ?>"
                                        class="w-full h-11 px-4 rounded-lg text-sm outline-none transition-all rbs7-c8793664"
                                       
                                        onfocus="this.style.borderColor='var(--primary)'"
                                        onblur="this.style.borderColor='var(--border)'">
                                <?php endif; ?>
                            </div>
                        <?php endforeach; ?>
                    </div>
                </div>
            <?php endif; ?>

            <!-- Save -->
            <div class="flex items-center justify-between">
                <p class="text-xs rbs7-8c2f1735"><i class="fas fa-info-circle mr-1"></i>
                    <?= $p('settings_changes_note') ?></p>
                <button type="submit" class="btn btn-primary px-6">
                    <i class="fas fa-save mr-1.5"></i> <?= $p('settings_save') ?>
                </button>
            </div>
        </form>
    </div>
</div>

<!-- Hidden forms for avatar actions -->
<form class="rbs7-cb458930" id="avatarUploadForm" action="/account/avatar" method="post" enctype="multipart/form-data">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
</form>
<form class="rbs7-cb458930" id="removeAvatarForm" action="/account/avatar/remove" method="post">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
</form>