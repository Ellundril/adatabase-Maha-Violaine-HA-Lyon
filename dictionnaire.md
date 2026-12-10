# Dictionnaire de données

| NOM                | DESCRIPTION                             | TYPE      | TAILLE | CONTRAINTES              | REMARQUES                                                               |
| ------------------ | --------------------------------------- | --------- | ------ | ------------------------ | ----------------------------------------------------------------------- |
| **COLLECTE**       |
| idDon              | identifiant du don                      | NUMERIQUE |        | Identifiant, automatique |
| nomDonnateur       | nom du donnateur                        | TEXT      | 50     | Obligatoire              |
| telephone          | telephone du donnateur                  | TEXTE     | 50     | Obligatoire              |
| estAdherent        | le donnateur est-il adhérent ?          | BOOLEEN   |        | Obligatoire              | false par défaut                                                        |
| dateDon            | Date du don                             | DATE      |        | Obligatoire              |
| **OBJET**          |
| lieuCollecte       | lieu de la collecte                     | Texte     | 20     | Obligatoire              | boutique/domicile                                                       |
| nomObjet           | nom de l'objet                          | TEXTE     | 255    | Obligatoire              |
| numEtiquette       | numéro de l'étiquette de l'objet        | NUMERIQUE |        | Identifiant, automatique |
| categorieObjet     | catégorie de l'objet                    | TEXTE     | 20     | Obligatoire              | mobilier, électroménager, livres, vaisselle, textile, jouets, bricolage |
| etatArrivee        | etat de l'objet à l'arrivée             | TEXTE     | 15     | Obligatoire              | bon état, à réparer, hors service                                       |
| poids              | poids de l'objet en kg                  | NUMERIQUE |        | Obligatoire              |
| parcours           | là où en est l'objet dans le parcours   | TEXTE     | 20     | Obligatoire              | arrivé, en réparation, en rayon, vendu, recyclé                         |
| **REPARATION**     |
| idReparation       | numéro de la réparation                 | NUMERIQUE |        | Identifiant, automatique |
| nomBenevole        | nom du bénévole chargé de la réparation | TEXTE     | 50     | Obligatoire              |
| dateMiseEnRayon    | date de la mise en rayon de l'objet     | DATE      |        | Obligatoire              |
| dateArriveeAtelier | date d'arrivée à l'atelier              | DATE      |        | Obligatoire              |
| dateSortieAtelier  | date de sortie de l'atelier             | DATE      |        | Obligatoire              |
| tempsReparation    | durée de la réparation en heures        | NUMERIQUE |        | Obligatoire              |
| reparationOk       | la réparation est-elle réussie ?        | BOOLEEN   |        | Obligatoire              | false par défaut                                                        |
| **BOUTIQUE**       |
| prixEtiquette      | prix de passage en caisse               | NUMRIQUE  |        | obligatoire              |
| date_vente         | Date du passage en caisse               | DATE      |        | obligatoire              | vide tant que l'objet n'est pas en rayon                                |
| prixPaye           | prix en euro                            | numric    |        | positif                  | peut étre inférieur au prix étiquette                                   |
| modePaiement       | moyen paiement                          | NUMERIC   |        | obligatoire, posiif      | Espéces , carte ou chéque                                               |
| **BENEVOLE**       |
| nomBenevole        | Nom du bénévole                         | texte     | 50     | obligatoire              |
| prenomBenevole     | Prénom du bénévole                      | texte     | 50     | obligatoire              |
| adresse            | Adresse postale du bénévole             | texte     | 50     | obligatoire              |
| mail               | Adresse e-mail du bénévole              | texte     | 50     | unique                   |
| telephone          | Numéro de téléphone du bénévole         | texte     | 50     | obligatoire              | il commence par 0                                                       |
| date_arrive        | Date à laquelle il a rejoint l'asso     | DATE      |        | obligatoire              |
| **competence**     |
| nomCompetence      | Savoir-faire d'un bénévole              | texte     | 100    | obligatoire, unique      | couture, électricité, ......                                            |
| **ATELIERS**       |
| intitule           | Titre de l'atelier                      | texte     | 100    | obligatoire              |
| dateAtelier        | Date de l'atelier                       | DATE      |        | obligatoire              | peut revenir à une autre date                                           |
| dureeAtelier       | Durée de l'atelier en heures            | NUMERIC   |        | obligatoire, positif     |
| nb_places          | Nombre de places disponibles            | NUMRIC    |        | obligatoire, positif     | animé par une seul benevole                                             |
| **INSCRITIOPN**    |
| dateInscription    | Date à laquelle la personne s'inscrit   | DATE      |        | obligatoire              |
| estPresent         | La personne est venue ou non            | BOOLEAN   |        | PAR défaut: faux         |
