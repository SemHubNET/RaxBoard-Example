<rax:extends template="layouts/main" />

<rax:php> $pageTitle = $p('auth_login_title') ?? 'Sign In'; </rax:php>

<rax:hook name="auth_login_above" />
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
                <?= $p('auth_login_welcome') ?? 'Welcome back' ?>
            </h1>
            <p class="rbs7-8c2f1735">
                <?= $p('auth_login_subtitle') ?? 'Sign in to your account' ?>
            </p>
        </div>

        <!-- Flash Messages -->
        <?php if (!empty($success)): ?>
            <div class="rounded-xl p-4 mb-6 rbs7-9a68c6a0"
               >
                <div class="flex items-center gap-2">
                    <i class="fas fa-check-circle rbs7-6e17958f"></i>
                    <p class="text-sm rbs7-6e17958f"><?= htmlspecialchars($success) ?></p>
                </div>
            </div>
        <?php endif; ?>

        <?php
        $flashError = $flashError ?? '';
        $flashOld = $flashOld ?? [];
        ?>
        <?php if ($flashError): ?>
            <div class="rounded-xl p-4 mb-6 rbs7-f8f55e0d"
               >
                <div class="flex items-center gap-2">
                    <i class="fas fa-exclamation-circle rbs7-a7ceb264"></i>
                    <p class="text-sm rbs7-a7ceb264"><?= htmlspecialchars($flashError) ?></p>
                </div>
            </div>
        <?php endif; ?>

        <!-- Login Card -->
        <div class="rounded-xl p-8 rbs7-31e04fad"
           >
            <form action="/login" method="post" class="space-y-5">
                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

                <!-- Username/Email -->
                <div class="space-y-2">
                    <label for="login" class="block text-sm font-medium rbs7-7bb0102d">
                        <?= $p('auth_username_or_email') ?? 'Username or Email' ?>
                    </label>
                    <input id="login" name="login" type="text" required
                        value="<?= htmlspecialchars($flashOld['login'] ?? $old['login'] ?? '') ?>"
                        placeholder="<?= $p('auth_username_placeholder') ?? 'Enter your username or email' ?>"
                        class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                       
                        onfocus="this.style.borderColor='var(--primary)';this.style.boxShadow='0 0 0 2px rgba(59,130,246,0.15)'"
                        onblur="this.style.borderColor='var(--border)';this.style.boxShadow='none'">
                </div>

                <!-- Password -->
                <div class="space-y-2">
                    <label for="password" class="block text-sm font-medium rbs7-7bb0102d">
                        <?= $p('auth_password') ?? 'Password' ?>
                    </label>
                    <div class="relative" x-data="{ show: false }">
                        <input id="password" name="password" :type="show ? 'text' : 'password'" required
                            placeholder="<?= $p('auth_password_placeholder') ?? 'Enter your password' ?>"
                            class="w-full h-11 px-4 pr-10 rounded-lg text-sm outline-none rbs7-c8793664"
                           
                            onfocus="this.style.borderColor='var(--primary)';this.style.boxShadow='0 0 0 2px rgba(59,130,246,0.15)'"
                            onblur="this.style.borderColor='var(--border)';this.style.boxShadow='none'">
                        <button type="button" @click="show = !show"
                            class="absolute right-3 top-1/2 -translate-y-1/2 transition-colors rbs7-8c2f1735"
                           >
                            <i class="fas rbs7-076e1d4d" :class="show ? 'fa-eye-slash' : 'fa-eye'"></i>
                        </button>
                    </div>
                </div>

                <!-- Remember + Forgot -->
                <div class="flex items-center justify-between">
                    <label class="flex items-center gap-2 cursor-pointer">
                        <input type="checkbox" name="remember" value="1" class="w-4 h-4 rounded rbs7-07806118"
                           >
                        <span class="text-sm rbs7-7bb0102d">
                            <?= $p('auth_remember_me') ?? 'Remember me' ?>
                        </span>
                    </label>
                    <a href="/forgot-password" class="text-sm no-underline rbs7-035cc887">
                        <?= $p('auth_forgot_password') ?? 'Forgot password?' ?>
                    </a>
                </div>

                <!-- Submit -->
                <button type="submit" class="btn btn-primary w-full rbs7-7df2a9a2">
                    <?= $p('auth_sign_in') ?? 'Sign In' ?>
                </button>
            </form>

            <rax:hook name="auth_login_form_after" />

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

            <!-- Register Link -->
            <div class="text-center">
                <p class="text-sm rbs7-8c2f1735">
                    <?= $p('auth_no_account') ?? "Don't have an account?" ?>
                    <a href="/register" class="font-medium no-underline rbs7-035cc887">
                        <?= $p('auth_sign_up') ?? 'Sign up' ?>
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