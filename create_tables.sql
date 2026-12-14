-- Coopérative de livraison à moto (Antananarivo)
-- Script de création des tables - MySQL / MariaDB

CREATE DATABASE IF NOT EXISTS coop_livraison
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE coop_livraison;

DROP TABLE IF EXISTS tournee;
DROP TABLE IF EXISTS panne;
DROP TABLE IF EXISTS distance;
DROP TABLE IF EXISTS zone_livraison;
DROP TABLE IF EXISTS depot;
DROP TABLE IF EXISTS livreur;
DROP TABLE IF EXISTS moto;

-- Référentiels (dépendances de la table tournee)
CREATE TABLE moto (
  id_moto INT AUTO_INCREMENT PRIMARY KEY,
  immatriculation VARCHAR(30) NOT NULL UNIQUE,
  marque_modele VARCHAR(100),
  actif TINYINT(1) NOT NULL DEFAULT 1
);

CREATE TABLE livreur (
  id_livreur INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  prenom VARCHAR(100) NOT NULL,
  telephone VARCHAR(30)
);

CREATE TABLE depot (
  id_depot INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  adresse VARCHAR(255)
);

CREATE TABLE zone_livraison (
  id_zone INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  description VARCHAR(255)
);

-- Distance en km par couple (dépôt de départ, zone de livraison)
CREATE TABLE distance (
  id_distance INT AUTO_INCREMENT PRIMARY KEY,
  id_depot INT NOT NULL,
  id_zone INT NOT NULL,
  km DECIMAL(8,2) NOT NULL,
  UNIQUE (id_depot, id_zone),
  FOREIGN KEY (id_depot) REFERENCES depot(id_depot),
  FOREIGN KEY (id_zone) REFERENCES zone_livraison(id_zone)
);

-- Table des tournées
-- 1 tournée = 1 moto + 1 livreur + 1 dépôt + 1 zone (pas de changement de moto en cours de tournée)
CREATE TABLE tournee (
  id_tournee INT AUTO_INCREMENT PRIMARY KEY,
  id_moto INT NOT NULL,
  id_livreur INT NOT NULL,
  id_depot INT NOT NULL,
  id_zone INT NOT NULL,
  date_heure_debut DATETIME NOT NULL,
  date_heure_fin DATETIME NOT NULL,
  recette DECIMAL(12,2) NOT NULL,
  carburant DECIMAL(12,2) NOT NULL,
  FOREIGN KEY (id_moto) REFERENCES moto(id_moto),
  FOREIGN KEY (id_livreur) REFERENCES livreur(id_livreur),
  FOREIGN KEY (id_depot) REFERENCES depot(id_depot),
  FOREIGN KEY (id_zone) REFERENCES zone_livraison(id_zone),
  FOREIGN KEY (id_depot, id_zone) REFERENCES distance(id_depot, id_zone)
);

-- Table des pannes de moto
-- date_fin NULL = panne en cours ; une panne peut chevaucher deux mois
CREATE TABLE panne (
  id_panne INT AUTO_INCREMENT PRIMARY KEY,
  id_moto INT NOT NULL,
  date_debut DATE NOT NULL,
  date_fin DATE NULL,
  FOREIGN KEY (id_moto) REFERENCES moto(id_moto)
);

-- Paramètres du salaire (historisés par date_application) : 25 % / 8 % (Joyo)
CREATE TABLE parametre_salaire (
  id_parametre INT AUTO_INCREMENT PRIMARY KEY,
  date_application DATETIME NOT NULL,
  versement_minimum DECIMAL(12,2) NOT NULL,
  pct_si_min_atteint DECIMAL(5,2) DEFAULT 25.00,
  pct_si_min_non_atteint DECIMAL(5,2) DEFAULT 8.00
);
