<?php ob_start(); ?>
<div class="card">
    <h2 style="margin-top:0;">Bienvenue</h2>
    <p>Le projet <strong>Flight MVC</strong> est installé et opérationnel.</p>
    <p class="muted">Prochaine étape : configurer la connexion à la base de données et mettre en place les modules de gestion (tournées, pannes, salaires).</p>
    <ul class="muted">
        <li>PHP <?= htmlspecialchars(PHP_VERSION) ?></li>
        <li>Framework : Flight PHP (MVC)</li>
        <li>Statut : page d'accueil affichée</li>
    </ul>
</div>
<?php $content = ob_get_clean();
$title = $title ?? 'Accueil';
include __DIR__ . '/layout.php'; ?>
