<?php
namespace App\Controllers;

use Flight;

class TourneeController
{
    public function createForm(): void
    {
        Flight::render('tournee/create', $this->viewData());
    }

    public function store(): void
    {
        $request = Flight::request();
        $values = [
            'id_moto' => trim((string) $request->data->id_moto),
            'id_livreur' => trim((string) $request->data->id_livreur),
            'date_heure_debut' => trim((string) $request->data->date_heure_debut),
            'date_heure_fin' => trim((string) $request->data->date_heure_fin),
            'recette' => trim((string) $request->data->recette),
            'carburant' => trim((string) $request->data->carburant),
        ];

        $errors = $this->validate($values);

        if (!empty($errors)) {
            $data = $this->viewData();
            $data['errors'] = $errors;
            $data['values'] = $values;
            Flight::render('tournee/create', $data);
            return;
        }

        $sql = 'INSERT INTO tournee (id_moto, id_livreur, date_heure_debut, date_heure_fin, recette, carburant)
                VALUES (:id_moto, :id_livreur, :debut, :fin, :recette, :carburant)';
        Flight::db()->prepare($sql)->execute([
            ':id_moto' => $values['id_moto'],
            ':id_livreur' => $values['id_livreur'],
            ':debut' => $values['date_heure_debut'],
            ':fin' => $values['date_heure_fin'],
            ':recette' => $values['recette'],
            ':carburant' => $values['carburant'],
        ]);

        Flight::redirect('/tournees/create');
    }

    private function viewData(): array
    {
        return [
            'title' => 'Saisie d\'une tournée',
            'errors' => [],
            'values' => [],
            'motos' => Flight::db()->query('SELECT id_moto, immatriculation FROM moto ORDER BY immatriculation')->fetchAll(),
            'livreurs' => Flight::db()->query('SELECT id_livreur, nom, prenom FROM livreur ORDER BY nom, prenom')->fetchAll(),
        ];
    }

    private function validate(array $values): array
    {
        $errors = [];

        if (empty($values['id_moto'])) {
            $errors[] = 'Choisissez une moto.';
        }
        if (empty($values['id_livreur'])) {
            $errors[] = 'Choisissez un livreur.';
        }

        $debut = strtotime($values['date_heure_debut']);
        $fin = strtotime($values['date_heure_fin']);

        if ($debut === false) {
            $errors[] = 'Date et heure de début invalides.';
        }
        if ($fin === false) {
            $errors[] = 'Date et heure de fin invalides.';
        }
        if ($debut !== false && $fin !== false && $fin <= $debut) {
            $errors[] = 'La date/heure de fin doit être postérieure à la date/heure de début.';
        }
        if (!is_numeric($values['recette']) || (float) $values['recette'] < 0) {
            $errors[] = 'La recette doit être un montant positif.';
        }
        if (!is_numeric($values['carburant']) || (float) $values['carburant'] < 0) {
            $errors[] = 'Le carburant doit être un montant positif.';
        }

        // Un livreur ne change pas de moto en cours de tournée :
        // on refuse deux tournées qui se chevauchent pour le même livreur avec des motos différentes.
        if (!empty($values['id_livreur']) && !empty($values['id_moto']) && $debut !== false && $fin !== false) {
            $sql = 'SELECT id_moto FROM tournee
                    WHERE id_livreur = :id_livreur
                      AND id_moto <> :id_moto
                      AND date_heure_debut < :fin
                      AND date_heure_fin > :debut';
            $stmt = Flight::db()->prepare($sql);
            $stmt->execute([
                ':id_livreur' => $values['id_livreur'],
                ':id_moto' => $values['id_moto'],
                ':debut' => $values['date_heure_debut'],
                ':fin' => $values['date_heure_fin'],
            ]);
            if ($stmt->fetch()) {
                $errors[] = 'Un livreur ne peut pas changer de moto en cours de tournée.';
            }
        }

        return $errors;
    }
}
