<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title>RaxBoard — Setup Options</title>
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
        <div class="step"><span class="done">1</span><span class="done">2</span><span class="done">3</span><span
                class="active">4</span></div>
        <h1>Setup Options</h1>
        <p class="sub">Configure basic forum settings</p>
        <form action="/install/setup" method="post">
            <label>Board Title</label><input type="text" name="board_title"
                value="<?= htmlspecialchars($old['board_title'] ?? 'My Forum') ?>" required>
            <label>Board URL</label><input type="text" name="board_url"
                value="<?= htmlspecialchars($old['board_url'] ?? '') ?>" placeholder="https://example.com" required>
            <button type="submit" class="btn">Complete Setup →</button>
        </form>
    </div>
</body>

</html>