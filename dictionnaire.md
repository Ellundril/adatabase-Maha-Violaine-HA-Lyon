# Dictionnaire de données

| NOM                 | DESCRIPTION                             | TYPE      | TAILLE | CONTRAINTES              | REMARQUES                                                               |
| ------------------- | --------------------------------------- | --------- | ------ | ------------------------ | ----------------------------------------------------------------------- |
| **COLLECTE**        |
| idDon               | identifiant du don                      | NUMERIQUE |        | Identifiant, automatique |
| nomDonnateur        | nom du donnateur                        | TEXT      | 50     | Obligatoire              |
| telephone           | telephone du donnateur                  | TEXTE     | 50     | Obligatoire              |
| estAdherent         | le donnateur est-il adhérent ?          | BOOLEEN   |        | Obligatoire              | false par défaut                                                        |
| dateDon             | Date du don                             | DATE      |        | Obligatoire              |
| **OBJET**           |
| lieuCollecte        | lieu de la collecte                     | Texte     | 20     | Obligatoire              | boutique/domicile                                                       |
| nomObjet            | nom de l'objet                          | TEXTE     | 255    | Obligatoire              |
| numEtiquette        | numéro de l'étiquette de l'objet        | NUMERIQUE |        | Identifiant, automatique |
| categorieObjet      | catégorie de l'objet                    | TEXTE     | 20     | Obligatoire              | mobilier, électroménager, livres, vaisselle, textile, jouets, bricolage |
| etatArrivee         | etat de l'objet à l'arrivée             | TEXTE     | 15     | Obligatoire              | bon état, à réparer, hors service                                       |
| poids               | poids de l'objet en kg                  | NUMERIQUE |        | Obligatoire              |
| parcours            | là où en est l'objet dans le parcours   | TEXTE     | 20     | Obligatoire              | arrivé, en réparation, en rayon, vendu, recyclé                         |
| **REPARATION**      |
| idReparation        | numéro de la réparation                 | NUMERIQUE |        | Identifiant, automatique |
| nomBenevole         | nom du bénévole chargé de la réparation | TEXTE     | 50     | Obligatoire              |
| dateMiseEnRayon     | date de la mise en rayon de l'objet     | DATE      |        | Obligatoire              |
| dateArriveeAtelier  | date d'arrivée à l'atelier              | DATE      |        | Obligatoire              |
| dateSortieAtelier   | date de sortie de l'atelier             | DATE      |        | Obligatoire              |
| tempsReparation     | durée de la réparation en heures        | NUMERIQUE |        | Obligatoire              |
| reparationOk        | la réparation est-elle réussie ?        | BOOLEEN   |        | Obligatoire              | false par défaut                                                        |
| **BOUTIQUE**        |
| prixObjet           |
| date_vente          |
| prix_vente          |
| mode paiement       |
| nb_d'objets_achetes |
| identifiant_vente   |
| **BENEVOLE**        |
| nom                 |
| prenom              |
| adresse             |
| mail                |
| telephone           |
| date_arrive         |
| competence          |
| **ATELIERS**        |
| nom                 |
| date_atelier        |
| duree               |
| nb_places           |
| nom_benevole        |
| date_inscription    |
| est_venu            |
| id_atelier          |
