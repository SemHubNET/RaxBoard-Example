<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title>RaxBoard — Database Setup</title>
    <style>
        *,
        *::before,
        *::after {
            box-sizing: border-box;
            margin: 0;
            padding: 0
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background: #0f0f12;
            color: #e5e5e5;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center
        }

        .card {
            background: #1a1a24;
            border: 1px solid #2a2a3a;
            border-radius: 1rem;
            padding: 2.5rem;
            width: 90%;
            max-width: 600px
        }

        h1 {
            font-size: 1.5rem;
            margin-bottom: .5rem
        }

        .sub {
            color: #888;
            font-size: .875rem;
            margin-bottom: 1.5rem
        }

        label {
            display: block;
            font-size: .875rem;
            margin-bottom: .25rem;
            color: #ccc
        }

        input {
            width: 100%;
            height: 2.75rem;
            padding: 0 1rem;
            background: #0f0f12;
            border: 1px solid #2a2a3a;
            border-radius: .5rem;
            color: #e5e5e5;
            font-size: .875rem;
            margin-bottom: 1rem;
            outline: none
        }

        input:focus {
            border-color: #3b82f6
        }

        .btn {
            display: inline-block;
            padding: .625rem 1.5rem;
            background: #3b82f6;
            color: #fff;
            border: none;
            border-radius: .5rem;
            font-size: .875rem;
            cursor: pointer
        }

        .err {
            background: #451a1a;
            border: 1px solid #7f1d1d;
            padding: .75rem 1rem;
            border-radius: .5rem;
            margin-bottom: 1rem;
            font-size: .875rem;
            color: #fca5a5
        }

        .step {
            display: flex;
            gap: .5rem;
            margin-bottom: 2rem
        }

        .step span {
            width: 2rem;
            height: 2rem;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            font-size: .75rem;
            font-weight: 600
        }

        .step .active {
            background: #3b82f6;
            color: #fff
        }

        .step .done {
            background: #22c55e;
            color: #fff
        }

        .step .pending {
            background: #2a2a3a;
            color: #888
        }
    </style>
</head>

<body>
    <div class="card">
        <div class="step"><span class="done">1</span><span class="active">2</span><span class="pending">3</span><span
                class="pending">4</span></div>
        <h1>Database Setup</h1>
        <p class="sub">Configure your database connection</p>
        <?php if (!empty($errors)):
            foreach ((array) $errors as $e): ?>
                <div class="err">
                    <?= htmlspecialchars($e) ?>
                </div>
            <?php endforeach; endif; ?>
        <form action="/install/database" method="post">
            <label>Host</label><input type="text" name="host"
                value="<?= htmlspecialchars($old['host'] ?? '127.0.0.1') ?>">
            <label>Port</label><input type="text" name="port" value="<?= htmlspecialchars($old['port'] ?? '3306') ?>">
            <label>Database Name</label><input type="text" name="database"
                value="<?= htmlspecialchars($old['database'] ?? '') ?>" required>
            <label>Username</label><input type="text" name="username"
                value="<?= htmlspecialchars($old['username'] ?? 'root') ?>" required>
            <label>Password</label><input type="password" name="password" value="">
            <button type="submit" class="btn">Continue →</button>
        </form>
    </div>
</body>

</html>