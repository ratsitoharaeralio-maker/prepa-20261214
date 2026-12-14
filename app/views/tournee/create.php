<?php ob_start(); ?>
<div class="card">
    <h2 style="margin-top:0;">Saisie d'une tournée</h2>

    <?php if (!empty($errors)): ?>
        <ul style="color:#b91c1c;">
            <?php foreach ($errors as $error): ?>
                <li><?= htmlspecialchars($error) ?></li>
            <?php endforeach; ?>
        </ul>
    <?php endif; ?>

    <form method="post" action="/tournees">
        <div style="margin-bottom:12px;">
            <label for="id_moto">Moto</label><br>
            <select id="id_moto" name="id_moto" required>
                <option value="">-- Choisir --</option>
                <?php foreach ($motos as $moto): ?>
                    <option value="<?= (int) $moto['id_moto'] ?>"
                        <?= (isset($values['id_moto']) && (int) $values['id_moto'] === (int) $moto['id_moto']) ? 'selected' : '' ?>>
                        <?= htmlspecialchars($moto['immatriculation']) ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </div>

        <div style="margin-bottom:12px;">
            <label for="id_livreur">Livreur</label><br>
            <select id="id_livreur" name="id_livreur" required>
                <option value="">-- Choisir --</option>
                <?php foreach ($livreurs as $livreur): ?>
                    <option value="<?= (int) $livreur['id_livreur'] ?>"
                        <?= (isset($values['id_livreur']) && (int) $values['id_livreur'] === (int) $livreur['id_livreur']) ? 'selected' : '' ?>>
                        <?= htmlspecialchars($livreur['prenom'] . ' ' . $livreur['nom']) ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </div>

        <div style="margin-bottom:12px;">
            <label for="date_heure_debut">Date et heure de début</label><br>
            <input type="datetime-local" id="date_heure_debut" name="date_heure_debut"
                   value="<?= htmlspecialchars($values['date_heure_debut'] ?? '') ?>" required>
        </div>

        <div style="margin-bottom:12px;">
            <label for="date_heure_fin">Date et heure de fin</label><br>
            <input type="datetime-local" id="date_heure_fin" name="date_heure_fin"
                   value="<?= htmlspecialchars($values['date_heure_fin'] ?? '') ?>" required>
        </div>

        <div style="margin-bottom:12px;">
            <label for="recette">Recette (frais de livraison encaissés)</label><br>
            <input type="number" id="recette" name="recette" min="0" step="0.01"
                   value="<?= htmlspecialchars($values['recette'] ?? '') ?>" required>
        </div>

        <div style="margin-bottom:12px;">
            <label for="carburant">Carburant</label><br>
            <input type="number" id="carburant" name="carburant" min="0" step="0.01"
                   value="<?= htmlspecialchars($values['carburant'] ?? '') ?>" required>
        </div>

        <button type="submit">Enregistrer</button>
    </form>
</div>
<?php $content = ob_get_clean();
$title = $title ?? 'Saisie d\'une tournée';
include __DIR__ . '/../layout.php'; ?>
