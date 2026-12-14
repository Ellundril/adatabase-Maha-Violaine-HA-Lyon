CREATE TYPE reparationOk AS ENUM ('réussie', 'échouée');
CREATE TYPE lieu_depot AS ENUM ('domicile', 'boutique');
CREATE TYPE status AS ENUM ('arrivé', 'en réparation', 'en rayon', 'vendu', 'recyclé');
CREATE TYPE etat AS ENUM ('bon état', 'à réparer', 'hors service');
CREATE TYPE paiement AS ENUM ('espèces', 'cartes', 'chèques');

