-- Script de création des tables — Coopérative de livraison à moto
-- Partie Joyo : tables de référence, distances, paramètres du salaire

CREATE DATABASE IF NOT EXISTS coop_livraison;
USE coop_livraison;

CREATE TABLE moto (
    id_moto INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(30) NOT NULL,
    marque_modele VARCHAR(100),
    actif INT DEFAULT 1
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

CREATE TABLE distance (
    id_distance INT AUTO_INCREMENT PRIMARY KEY,
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,
    km DECIMAL(10,2) NOT NULL
);

CREATE TABLE parametre_salaire (
    id_parametre INT AUTO_INCREMENT PRIMARY KEY,
    date_application DATETIME NOT NULL,
    versement_minimum DECIMAL(12,2) NOT NULL,
    pct_si_min_atteint DECIMAL(5,2) DEFAULT 25.00,
    pct_si_min_non_atteint DECIMAL(5,2) DEFAULT 8.00
);
