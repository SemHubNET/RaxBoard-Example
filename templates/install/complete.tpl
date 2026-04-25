<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title>RaxBoard — Installation Complete</title>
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
            max-width: 600px;
            text-center;
            text-align: center
        }

        .check {
            width: 5rem;
            height: 5rem;
            border-radius: 50%;
            background: #14532d;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            font-size: 2rem;
            color: #22c55e
        }

        h1 {
            font-size: 1.5rem;
            margin-bottom: .5rem
        }

        .sub {
            color: #888;
            font-size: .875rem;
            margin-bottom: 2rem
        }

        .btn {
            display: inline-block;
            padding: .625rem 1.5rem;
            background: #3b82f6;
            color: #fff;
            border: none;
            border-radius: .5rem;
            text-decoration: none;
            font-size: .875rem
        }
    </style>
</head>

<body>
    <div class="card">
        <div class="check">✓</div>
        <h1>Installation Complete!</h1>
        <p class="sub">Your forum is ready to use.</p>
        <a href="/" class="btn">Go to Forum →</a>
    </div>
</body>

</html>