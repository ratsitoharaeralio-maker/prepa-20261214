-- Jeu de données de test — Coopérative de livraison à moto
-- À exécuter après create_tables.sql

USE coop_livraison;

-- Motos
INSERT INTO moto (immatriculation, marque_modele, actif) VALUES
  ('AB 1234 V', 'Honda PCX', 1),
  ('AB 5678 V', 'Yamaha NMAX', 1),
  ('AB 9012 V', 'Suzuki Burgman', 1),
  ('AB 3456 V', 'Honda Zoomer', 1);

-- Livreurs
INSERT INTO livreur (nom, prenom, telephone) VALUES
  ('Rakoto', 'Andria', '032 11 22 33 44'),
  ('Rabe', 'Hery', '033 12 23 34 45'),
  ('Rasoamanana', 'Tovo', '034 13 24 35 46'),
  ('Randrianasolo', 'Miora', '035 14 25 36 47');
