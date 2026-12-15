CREATE TYPE reparation_ok AS ENUM ('réussie', 'échouée');
CREATE TYPE lieu_depot AS ENUM ('domicile', 'boutique');
CREATE TYPE statut AS ENUM ('arrivé', 'en réparation', 'en rayon', 'vendu', 'recyclé');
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
    personne_id INTEGER REFERENCES personne(id)
);

CREATE TABLE atelier (
    id SERIAL PRIMARY KEY,
    dateAtelier DATE NOT NULL,
    intitule VARCHAR(100) NOT NULL,
    duree NUMERIC(4,2),
    nbPlaces INTEGER, 
    benevole_id INTEGER REFERENCES benevole(id)
);

CREATE TABLE benevoleCompetence (
    competence_id INTEGER REFERENCES competence(id),
    benevole_id INTEGER REFERENCES benevole(id),
    PRIMARY KEY (competence_id, benevole_id)
);

CREATE TABLE inscriptionPA (
    personne_id INTEGER REFERENCES personne(id),
    atelier_id INTEGER REFERENCES atelier(id),
    PRIMARY KEY (personne_id, atelier_id),
    estPresent BOOLEAN DEFAULT TRUE,
    dateInscription DATE NOT NULL
);

CREATE TABLE objet (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    statut statut NOT NULL,
    etatArrivee etat NOT NULL,
    poids NUMERIC(15,3) NOT NULL,
    dateMiseEnRayon DATE NOT NULL,
    prixEtiquette NUMERIC(10,2) NOT NULL,
    prixPaye NUMERIC(10,2) NOT NULL,
    depot_id INTEGER REFERENCES depot(id),
    vente_id INTEGER REFERENCES vente(id),
    categorie_id INTEGER REFERENCES categorie(id)
);
CREATE TABLE reparation (
    id SERIAL PRIMARY KEY,
    duree NUMERIC(4,2) NOT NULL,
    dateReparation DATE NOT NULL,
    reparationOk reparation_ok,
    objet_id INTEGER REFERENCES objet(id),
    benevole_id INTEGER REFERENCES benevole(id)
);