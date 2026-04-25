<rax:extends template="layouts/main" />

<rax:php> $pageTitle = $p('auth_register_title') ?? 'Create Account'; </rax:php>

<rax:hook name="auth_register_above" />
<div class="min-h-[70vh] flex items-center justify-center py-12">
    <div class="w-full max-w-md">
        <!-- Logo -->
        <div class="text-center mb-8">
            <a href="/" class="inline-flex items-center gap-3 mb-2 no-underline">
                <div class="w-12 h-12 rounded-xl flex items-center justify-center rbs7-a40d2afc">
                    <span class="text-white font-bold text-2xl">R</span>
                </div>
            </a>
            <h1 class="text-2xl font-semibold mb-2 rbs7-7bb0102d">
                <?= $p('auth_register_heading') ?? 'Create your account' ?>
            </h1>
            <p class="rbs7-8c2f1735">
                <?= $p('auth_register_subtitle') ?? 'Join the community today' ?>
            </p>
        </div>

        <!-- Flash Error -->
        <?php
        $flashError = $flashError ?? '';
        $flashOld = $flashOld ?? [];
        ?>
        <?php if ($flashError): ?>
            <div class="rounded-xl p-4 mb-6 rbs7-f8f55e0d">
                <div class="flex items-center gap-2">
                    <i class="fas fa-exclamation-circle rbs7-a7ceb264"></i>
                    <p class="text-sm rbs7-a7ceb264"><?= htmlspecialchars($flashError) ?></p>
                </div>
            </div>
        <?php endif; ?>

        <!-- Register Card -->
        <div class="rounded-xl p-8 rbs7-31e04fad">
            <form action="/register" method="post" class="space-y-5">
                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

                <!-- Username -->
                <div class="space-y-2">
                    <label for="username" class="block text-sm font-medium rbs7-7bb0102d">
                        <?= $p('auth_username') ?? 'Username' ?>
                    </label>
                    <input id="username" name="username" type="text" required
                        value="<?= htmlspecialchars($flashOld['username'] ?? $old['username'] ?? '') ?>"
                        placeholder="<?= $p('auth_username_choose') ?? 'Choose a username' ?>"
                        class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                       
                        onfocus="this.style.borderColor='var(--primary)'"
                        onblur="this.style.borderColor='var(--border)'">
                </div>

                <!-- Email -->
                <div class="space-y-2">
                    <label for="email" class="block text-sm font-medium rbs7-7bb0102d">
                        <?= $p('auth_email') ?? 'Email' ?>
                    </label>
                    <input id="email" name="email" type="email" required
                        value="<?= htmlspecialchars($flashOld['email'] ?? $old['email'] ?? '') ?>"
                        placeholder="<?= $p('auth_email_placeholder') ?? 'Enter your email' ?>"
                        class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                       
                        onfocus="this.style.borderColor='var(--primary)'"
                        onblur="this.style.borderColor='var(--border)'">
                </div>

                <!-- Password -->
                <div class="space-y-2">
                    <label for="password" class="block text-sm font-medium rbs7-7bb0102d">
                        <?= $p('auth_password') ?? 'Password' ?>
                    </label>
                    <div class="relative" x-data="{ show: false }">
                        <input id="password" name="password" :type="show ? 'text' : 'password'" required
                            placeholder="<?= $p('auth_password_create') ?? 'Create a password' ?>"
                            class="w-full h-11 px-4 pr-10 rounded-lg text-sm outline-none rbs7-c8793664"
                           
                            onfocus="this.style.borderColor='var(--primary)'"
                            onblur="this.style.borderColor='var(--border)'">
                        <button type="button" @click="show = !show"
                            class="absolute right-3 top-1/2 -translate-y-1/2 rbs7-8c2f1735">
                            <i class="fas rbs7-076e1d4d" :class="show ? 'fa-eye-slash' : 'fa-eye'"></i>
                        </button>
                    </div>
                </div>

                <!-- Confirm Password -->
                <div class="space-y-2">
                    <label for="password_confirmation" class="block text-sm font-medium rbs7-7bb0102d">
                        <?= $p('auth_confirm_password') ?? 'Confirm Password' ?>
                    </label>
                    <div class="relative" x-data="{ show: false }">
                        <input id="password_confirmation" name="password_confirmation" :type="show ? 'text' : 'password'" required
                            placeholder="<?= $p('auth_password_confirm_placeholder') ?? 'Confirm your password' ?>"
                            class="w-full h-11 px-4 pr-10 rounded-lg text-sm outline-none rbs7-c8793664"
                           
                            onfocus="this.style.borderColor='var(--primary)'"
                            onblur="this.style.borderColor='var(--border)'">
                        <button type="button" @click="show = !show"
                            class="absolute right-3 top-1/2 -translate-y-1/2 rbs7-8c2f1735">
                            <i class="fas rbs7-076e1d4d" :class="show ? 'fa-eye-slash' : 'fa-eye'"></i>
                        </button>
                    </div>
                </div>

                <!-- Custom Fields -->
                <?php if (!empty($registrationFields)): ?>
                    <?php foreach ($registrationFields as $field): ?>
                        <div class="space-y-2">
                            <label class="block text-sm font-medium rbs7-7bb0102d">
                                <?= htmlspecialchars($field->title ?? $field->field_name ?? '') ?>
                                <?php if ($field->required ?? false): ?><span class="rbs7-a7ceb264">*</span><?php endif; ?>
                            </label>
                            <?php if (($field->field_type ?? 'textbox') === 'textarea'): ?>
                                <textarea name="custom_fields[<?= (int)$field->id ?>]" rows="3"
                                    class="w-full rounded-lg text-sm outline-none resize-none p-3 rbs7-c8793664"
                                   
                                    onfocus="this.style.borderColor='var(--primary)'"
                                    onblur="this.style.borderColor='var(--border)'"><?= htmlspecialchars($flashOld['custom_fields'][$field->id] ?? '') ?></textarea>
                            <?php else: ?>
                                <input type="text" name="custom_fields[<?= (int)$field->id ?>]"
                                    value="<?= htmlspecialchars($flashOld['custom_fields'][$field->id] ?? '') ?>"
                                    class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                                   
                                    onfocus="this.style.borderColor='var(--primary)'"
                                    onblur="this.style.borderColor='var(--border)'"
                                    <?= ($field->required ?? false) ? 'required' : '' ?>>
                            <?php endif; ?>
                        </div>
                    <?php endforeach; ?>
                <?php endif; ?>

                <!-- Terms -->
                <div class="flex items-start gap-2">
                    <input type="checkbox" name="terms" value="1" required
                        class="w-4 h-4 mt-1 rounded rbs7-07806118">
                    <label class="text-sm leading-relaxed rbs7-7bb0102d">
                        <?= $p('auth_agree_prefix') ?? 'I agree to the' ?>
                        <a href="/pages/terms" class="no-underline rbs7-035cc887">
                            <?= $p('auth_terms') ?? 'Terms of Service' ?>
                        </a>
                        <?= $p('auth_and') ?? 'and' ?>
                        <a href="/pages/privacy" class="no-underline rbs7-035cc887">
                            <?= $p('auth_privacy_policy') ?? 'Privacy Policy' ?>
                        </a>
                    </label>
                </div>

                <!-- Submit -->
                <button type="submit" class="btn btn-primary w-full rbs7-7df2a9a2">
                    <?= $p('auth_create_account') ?? 'Create Account' ?>
                </button>
            </form>

            <rax:hook name="auth_register_form_after" />

            <!-- Divider -->
            <div class="relative my-6">
                <div class="absolute inset-0 flex items-center">
                    <div class="w-full rbs7-accfabec"></div>
                </div>
                <div class="relative flex justify-center text-sm">
                    <span class="px-3 rbs7-99b7b04c">
                        <?= $p('auth_or') ?? 'or' ?>
                    </span>
                </div>
            </div>

            <!-- Login Link -->
            <div class="text-center">
                <p class="text-sm rbs7-8c2f1735">
                    <?= $p('auth_have_account') ?? 'Already have an account?' ?>
                    <a href="/login" class="font-medium no-underline rbs7-035cc887">
                        <?= $p('auth_sign_in') ?? 'Sign in' ?>
                    </a>
                </p>
            </div>
        </div>

        <!-- Back -->
        <div class="text-center mt-6">
            <a href="/" class="text-sm no-underline transition-colors rbs7-8c2f1735">
                ← <?= $p('auth_back_to_home') ?? 'Back to home' ?>
            </a>
        </div>
    </div>
</div>
