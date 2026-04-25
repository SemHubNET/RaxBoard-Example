<!DOCTYPE html>
<html lang="en" data-theme="dark" data-admin>
<script>!function () { var t = localStorage.getItem('admin-theme'); if (t) document.documentElement.setAttribute('data-theme', t) }()</script>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= isset($p) ? $p('admin.login_title') : 'Admin Login' ?> — RaxBoard</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap"
        rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <rax:vite entries="'resources/js/app.js'" />
    <style>
        /* Login-specific layout — theming from admin.css */
        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: var(--color-dark-bg, #0f1120);
            font-family: 'Inter', -apple-system, system-ui, sans-serif;
            margin: 0;
            padding: 1rem;
        }

        .login-wrapper {
            width: 100%;
            max-width: 420px;
        }

        .login-card {
            background: var(--color-dark-surface, #1a1d2e);
            border: 1px solid var(--color-border-dark, rgba(255, 255, 255, 0.06));
            border-radius: var(--radius-lg, 12px);
            padding: 2rem;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.3);
        }

        .login-header {
            text-align: center;
            margin-bottom: 1.75rem;
        }

        .login-icon {
            width: 48px;
            height: 48px;
            margin: 0 auto 0.75rem;
            border-radius: var(--radius-md, 10px);
            background: var(--color-primary-500, #6366f1);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.15rem;
            color: white;
        }

        .login-header h1 {
            font-size: 1.25rem;
            font-weight: 800;
            color: var(--color-text-dark-primary, #e2e8f0);
            margin: 0;
            letter-spacing: -0.02em;
        }

        .login-header p {
            font-size: 0.8rem;
            color: var(--color-text-dark-secondary, #94a3b8);
            margin: 0.3rem 0 0;
        }

        .login-form {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }

        .form-group {
            margin: 0;
        }

        .form-group label {
            display: block;
            font-size: 0.8rem;
            font-weight: 600;
            color: var(--color-text-dark-secondary, #94a3b8);
            margin-bottom: 0.35rem;
        }

        .form-label-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 0.35rem;
        }

        .form-label-row label {
            margin-bottom: 0;
        }

        .forgot-link {
            font-size: 0.7rem;
            color: var(--color-primary-400, #818cf8);
            text-decoration: none;
        }

        .forgot-link:hover {
            color: var(--color-primary-300, #a5b4fc);
            text-decoration: underline;
        }

        .remember-row {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .remember-row input[type="checkbox"] {
            width: 15px;
            height: 15px;
            accent-color: var(--color-primary-500, #6366f1);
            cursor: pointer;
        }

        .remember-row span {
            font-size: 0.8rem;
            color: var(--color-text-dark-secondary, #94a3b8);
        }

        .security-notice {
            margin-top: 1.25rem;
            padding: 0.65rem 0.85rem;
            border-radius: var(--radius-md, 8px);
            background: var(--color-dark-elevated, rgba(255, 255, 255, 0.02));
            border: 1px solid var(--color-border-dark, rgba(255, 255, 255, 0.04));
            text-align: center;
        }

        .security-notice p {
            font-size: 0.65rem;
            color: var(--color-text-dark-secondary, #5a6178);
            margin: 0;
            line-height: 1.6;
        }

        .security-notice i {
            font-size: 0.6rem;
            margin-right: 0.2rem;
            opacity: 0.6;
        }

        .login-footer {
            text-align: center;
            margin-top: 1.25rem;
            font-size: 0.65rem;
            color: var(--color-text-dark-secondary, #5a6178);
        }

        /* Light theme overrides */
        [data-theme="light"] body {
            background: #f5f7fa;
        }

        [data-theme="light"] .login-card {
            background: #ffffff;
            border-color: #e2e8f0;
            box-shadow: 0 4px 24px rgba(0, 0, 0, 0.06);
        }

        [data-theme="light"] .login-icon {
            box-shadow: 0 4px 12px rgba(99, 102, 241, 0.2);
        }

        [data-theme="light"] .login-header h1 {
            color: #0f172a;
        }

        [data-theme="light"] .login-header p {
            color: #64748b;
        }

        [data-theme="light"] .form-group label {
            color: #374151;
        }

        [data-theme="light"] .remember-row span {
            color: #6b7280;
        }

        [data-theme="light"] .security-notice {
            background: #f8fafc;
            border-color: #e2e8f0;
        }

        [data-theme="light"] .security-notice p {
            color: #94a3b8;
        }

        [data-theme="light"] .login-footer {
            color: #94a3b8;
        }
    </style>
</head>

<body>
    <?php
    $lp = isset($p) ? $p : function (string $key): string {
        return $key;
    };
    ?>

    <div class="login-wrapper">
        <div class="login-card">
            <!-- Header -->
            <div class="login-header">
                <div class="login-icon">
                    <i class="fas fa-shield-halved"></i>
                </div>
                <h1><?= $lp('admin.login_heading') ?></h1>
                <p><?= $lp('admin.login_subtitle') ?></p>
            </div>

            <!-- Error Alert -->
            <?php $loginError = $error ?? $flash_error ?? null; ?>
            <rax:if is="$loginError">
                <div class="alert alert-danger mb-4">
                    <i class="fas fa-exclamation-circle"></i> <?= $e($loginError) ?>
                </div>
            </rax:if>

            <!-- Form -->
            <form method="POST" action="/admin/login" class="login-form">
                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

                <div class="form-group">
                    <label for="username"><?= $lp('admin.login_username') ?></label>
                    <input type="text" id="username" name="username" class="form-control"
                        placeholder="admin@example.com" required autofocus
                        value="<?= htmlspecialchars($old['username'] ?? '') ?>">
                </div>

                <div class="form-group">
                    <div class="form-label-row">
                        <label for="password"><?= $lp('admin.login_password') ?></label>
                        <a href="#" class="forgot-link"><?= $lp('admin.login_forgot') ?></a>
                    </div>
                    <input type="password" id="password" name="password" class="form-control" required>
                </div>

                <div class="remember-row">
                    <input type="checkbox" name="remember" id="remember" value="1">
                    <span><?= $lp('admin.login_remember') ?></span>
                </div>

                <button type="submit" class="btn btn-primary btn-lg w-full">
                    <?= $lp('admin.login_btn') ?>
                </button>
            </form>

            <!-- Security notice -->
            <div class="security-notice">
                <p><i class="fas fa-lock"></i> <?= $lp('admin.login_restricted') ?></p>
                <p><i class="fas fa-eye"></i> <?= $lp('admin.login_monitored') ?></p>
            </div>
        </div>

        <!-- Footer -->
        <p class="login-footer">
            <?= $e($options['board_title'] ?? 'RaxBoard') ?> v<?= defined('APP_VERSION') ? APP_VERSION : '1.0' ?> ·
            &copy; <?= date('Y') ?> <?= $lp('copyright_all_rights_reserved') ?>
        </p>
    </div>
</body>

</html>