CREATE TYPE reparationOk AS ENUM ('réussie', 'échouée');
CREATE TYPE lieu_depot AS ENUM ('domicile', 'boutique');
CREATE TYPE status AS ENUM ('arrivé', 'en réparation', 'en rayon', 'vendu', 'recyclé');
CREATE TYPE etat AS ENUM ('bon état', 'à réparer', 'hors service');
CREATE TYPE paiement AS ENUM ('espèces', 'cartes', 'chèques');

CREATE TABLE personne (
    idPersonne SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    telephone VARCHAR(50) NOT NULL,
    adresse VARCHAR(250) NOT NULL,
    mail VARCHAR(50) NOT NULL UNIQUE,
    estAdherent BOOLEAN DEFAULT false
);
CREATE TABLE benevole (
    idBenevole SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    telephone VARCHAR(50) NOT NULL,
    adresse VARCHAR(250) NOT NULL,
    mail VARCHAR(50) NOT NULL UNIQUE,
    dateAdhesion DATE NOT NULL
);
CREATE TABLE vente (
    idVente SERIAL PRIMARY KEY,
    dateVente DATE NOT NULL,
    modePaiement paiement NOT NULL
);
CREATE TABLE competence (
    idCompetence SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);
CREATE TABLE categorie (
    idCategorie SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);
