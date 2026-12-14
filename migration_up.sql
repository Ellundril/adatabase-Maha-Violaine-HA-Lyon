CREATE TYPE reparationOk AS ENUM ('réussie', 'échouée');
CREATE TYPE lieu_depot AS ENUM ('domicile', 'boutique');
CREATE TYPE status AS ENUM ('arrivé', 'en réparation', 'en rayon', 'vendu', 'recyclé');
CREATE TYPE etat AS ENUM ('bon état', 'à réparer', 'hors service');
CREATE TYPE paiement AS ENUM ('espèces', 'cartes', 'chèques');

CREATE TABLE personne (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    telephone VARCHAR(50) NOT NULL,
    adresse VARCHAR(250) NOT NULL,
    mail VARCHAR(50) NOT NULL UNIQUE,
    estAdherent BOOLEAN DEFAULT false
);
CREATE TABLE benevole (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    telephone VARCHAR(50) NOT NULL,
    adresse VARCHAR(250) NOT NULL,
    mail VARCHAR(50) NOT NULL UNIQUE,
    dateAdhesion DATE NOT NULL
);
CREATE TABLE vente (
    id SERIAL PRIMARY KEY,
    dateVente DATE NOT NULL,
    modePaiement paiement NOT NULL
);
CREATE TABLE competence (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);
CREATE TABLE categorie (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE depot (
    id SERIAL PRIMARY KEY,
    dateDepot DATE NOT NULL,
    lieuDepot lieu_depot NOT NULL,
    FOREIGN KEY (personne_id) REFERENCES personne(id)
);

CREATE TABLE atelier (
    id SERIAL PRIMARY KEY,
    dateAtelier DATE NOT NULL,
    intitule VARCHAR(100) NOT NULL,
    duree NUMERIC(4,2),
    nbPlaces INTEGER, 
    FOREIGN KEY (benevole_id) REFERENCES benevole(id)
);

CREATE TABLE benevoleCompetence (
    FOREIGN KEY (competence_id) REFERENCES competence(id),
    FOREIGN KEY (benevole_id) REFERENCES benevole(id),
    PRIMARY KEY (competence_id, benevole_id)
);

CREATE TABLE inscriptionPA (
    FOREIGN KEY (personne_id) REFERENCES personne(id),
    FOREIGN KEY (atelier_id) REFERENCES atelier(id),
     FOREIGN KEY (atelier_date) REFERENCES atelier(dateAtelier),
    PRIMARY KEY (personne_id, atelier_id, atelier_date)
    estPresent BOOLEAN DEFAULT TRUE,
    dateInscription DATE NOT NULL
);