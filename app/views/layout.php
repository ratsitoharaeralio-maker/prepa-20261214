<?php if (!isset($content)) { $content = ''; } ?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($title ?? 'Coop Livraison') ?></title>
    <style>
        :root { --bg:#f6f7fb; --fg:#1f2937; --accent:#0f766e; --card:#fff; --muted:#6b7280; }
        * { box-sizing: border-box; }
        body { margin:0; font-family: system-ui, -apple-system, Segoe UI, Roboto, sans-serif; background:var(--bg); color:var(--fg); }
        header { background:var(--accent); color:#fff; padding:16px 24px; }
        header h1 { margin:0; font-size:20px; font-weight:600; }
        header p { margin:4px 0 0; font-size:13px; opacity:.9; }
        main { max-width: 960px; margin: 32px auto; padding: 0 16px; }
        .card { background:var(--card); border-radius:10px; padding:24px; box-shadow:0 1px 3px rgba(0,0,0,.08); }
        .muted { color:var(--muted); }
        footer { text-align:center; color:var(--muted); font-size:12px; padding:24px 16px 40px; }
    </style>
</head>
<body>
    <header>
        <h1>Coopérative de livraison à moto</h1>
        <p>Antananarivo — Gestion des tournées</p>
    </header>
    <main>
        <?= $content ?? '' ?>
    </main>
    <footer>Préparation examen — Décembre 2026</footer>
</body>
</html>
