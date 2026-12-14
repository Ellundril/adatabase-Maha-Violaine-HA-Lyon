CREATE TYPE categorie AS ENUM ('mobilier', 'électroménager', 'livres', 'vaisselle', 'textile', 'jouets', 'bricolage');
CREATE TYPE lieu_depot AS ENUM ('domicile', 'boutique');
CREATE TYPE status AS ENUM ('arrivé', 'en réparation', 'en rayon', 'vendu', 'recyclé');
CREATE TYPE etat AS ENUM ('bon état', 'à réparer', 'hors service');

