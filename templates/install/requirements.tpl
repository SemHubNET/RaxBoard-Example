<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RaxBoard — System Requirements</title>
    <style>
        *,
        *::before,
        *::after {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background: #0f0f12;
            color: #e5e5e5;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .card {
            background: #1a1a24;
            border: 1px solid #2a2a3a;
            border-radius: 1rem;
            padding: 2.5rem;
            width: 90%;
            max-width: 600px;
        }

        h1 {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
        }

        .sub {
            color: #888;
            font-size: 0.875rem;
            margin-bottom: 1.5rem;
        }

        .req {
            display: flex;
            justify-content: space-between;
            padding: 0.75rem 0;
            border-bottom: 1px solid #2a2a3a;
            font-size: 0.875rem;
        }

        .pass {
            color: #22c55e;
        }

        .fail {
            color: #ef4444;
        }

        .btn {
            display: inline-block;
            padding: 0.625rem 1.5rem;
            background: #3b82f6;
            color: #fff;
            border: none;
            border-radius: 0.5rem;
            text-decoration: none;
            font-size: 0.875rem;
            cursor: pointer;
            margin-top: 1.5rem;
        }

        .btn:disabled,
        .btn-disabled {
            opacity: 0.5;
            pointer-events: none;
        }

        .step {
            display: flex;
            gap: 0.5rem;
            margin-bottom: 2rem;
        }

        .step span {
            width: 2rem;
            height: 2rem;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            font-size: 0.75rem;
            font-weight: 600;
        }

        .step .active {
            background: #3b82f6;
            color: #fff;
        }

        .step .done {
            background: #22c55e;
            color: #fff;
        }

        .step .pending {
            background: #2a2a3a;
            color: #888;
        }
    </style>
</head>

<body>
    <div class="card">
        <div class="step">
            <span class="active">1</span><span class="pending">2</span><span class="pending">3</span><span
                class="pending">4</span>
        </div>
        <h1>System Requirements</h1>
        <p class="sub">Checking if your server meets the requirements</p>
        <div>
            <?php foreach (($requirements ?? []) as $req): ?>
                <div class="req">
                    <span>
                        <?= htmlspecialchars($req['name'] ?? '') ?>
                    </span>
                    <span class="<?= ($req['met'] ?? false) ? 'pass' : 'fail' ?>">
                        <?= ($req['met'] ?? false) ? '✓ Pass' : '✗ Fail' ?>
                    </span>
                </div>
            <?php endforeach; ?>
        </div>
        <a href="/install/database" class="btn <?= ($allMet ?? false) ? '' : 'btn-disabled' ?>">Continue →</a>
    </div>
</body>

</html>