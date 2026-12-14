# Dictionnaire de données

| NOM             | DESCRIPTION                           | TYPE      | TAILLE                   | CONTRAINTES              | REMARQUES                                                               |
| --------------- | ------------------------------------- | --------- | ------------------------ | ------------------------ | ----------------------------------------------------------------------- |
| **DEPOT**       |
| idDepot         | identifiant du depot                  | NUMERIQUE |                          | Identifiant, automatique |
| lieuDepot       | lieu de la collecte                   | TEXT      | 50                       | Obligatoire              | domicile, boutique                                                      |
| dateDepot       | Date du depot                         | DATE      |                          | Obligatoire              |
| **OBJET**       |
| idObjet         |                                       | NUMERIQUE |                          | Identifiant, automatique |
| nom             | nom de l'objet                        | TEXTE     | 255                      | Obligatoire              |
| statut          | là où en est l'objet dans le parcours | TEXTE     | 20                       | Obligatoire              | arrivé, en réparation, en rayon, vendu, recyclé                         |
| etatArrivee     | etat de l'objet à l'arrivée           | TEXTE     | 15                       | Obligatoire              | bon état, à réparer, hors service                                       |
| poids           | poids de l'objet en kg                | NUMERIQUE |                          | Obligatoire              |
| dateMiseEnRayon | date de la mise en rayon de l'objet   | DATE      |                          | Obligatoire              |
| prixEtiquette   | prix de mise en vente                 | NUMERIQUE |                          | défaut: null             |
| prixPaye        | prix en euro                          | numric    |                          | positif                  | peut étre inférieur au prix étiquette                                   |
| **REPARATION**  |
| idReparation    | numéro de la réparation               | NUMERIQUE |                          | Identifiant, automatique |
| reparationOk    | la réparation est-elle réussie ?      | BOOLEEN   |                          | Obligatoire              | false par défaut                                                        |
| duree           | durée de la réparation en heures      | NUMERIQUE |                          | Obligatoire              |
| date            | date d'arrivée à l'atelier            | DATE      |                          | Obligatoire              |
| **VENTE**       |
| idVente         | identifiant de la vente               | NUMERIQUE | identifiant, automatique |
| date_vente      | Date du passage en caisse             | DATE      |                          | obligatoire              | vide tant que l'objet n'est pas en rayon                                |
| modePaiement    | moyen paiement                        | NUMERIC   |                          | obligatoire, posiif      | Espéces , carte ou chéque                                               |
| **CATEGORIE**   |
| idCategorie     | identifiant de la catégorie           | NUMERIQUE |
| nom             | catégorie de l'objet                  | TEXTE     | 20                       | Obligatoire              | mobilier, électroménager, livres, vaisselle, textile, jouets, bricolage |
| **BENEVOLE**    |
| idBenevole      |
| nom             | Nom du bénévole                       | texte     | 50                       | obligatoire              |
| prenom          | Prénom du bénévole                    | texte     | 50                       | obligatoire              |
| adresse         | Adresse postale du bénévole           | texte     | 50                       | obligatoire              |
| mail            | Adresse e-mail du bénévole            | texte     | 50                       | unique                   |
| telephone       | Numéro de téléphone du bénévole       | texte     | 50                       | obligatoire              | il commence par 0                                                       |
| dateAdhesion    | Date à laquelle il a rejoint l'asso   | DATE      |                          | obligatoire              |
| **competence**  |
| idCompetence    |
| nom             | Savoir-faire d'un bénévole            | texte     | 100                      | obligatoire, unique      | couture, électricité, ......                                            |
| **ATELIERS**    |
| idAtelier       |
| intitule        | Titre de l'atelier                    | texte     | 100                      | obligatoire              |
| date            | Date de l'atelier                     | DATE      |                          | obligatoire              | peut revenir à une autre date                                           |
| duree           | Durée de l'atelier en heures          | NUMERIC   |                          | obligatoire, positif     |
| nbPlaces        | Nombre de places disponibles          | NUMRIC    |                          | obligatoire, positif     | animé par une seul benevole                                             |
| **INSCRITIOPN** |
| dateInscription | Date à laquelle la personne s'inscrit | DATE      |                          | obligatoire              |
| estPresent      | La personne est venue ou non          | BOOLEAN   |                          | PAR défaut: faux         |
| **Personne**    |
| idPersonne      |
| nom             | Nom de la personne                    | texte     | 50                       | obligatoire              |
| prenom          | Prénom de la personne                 | texte     | 50                       | obligatoire              |
| telephone       | Numéro de téléphone de la personne    | texte     | 50                       | obligatoire              | il commence par 0                                                       |
| adresse         | Adresse postale de la personne        | texte     | 50                       | obligatoire              |
| mail            | Adresse e-mail de la personne         | texte     | 50                       | unique                   |
| estAdherent     | la personne est-elle adhérente ?      | BOOLEEN   |                          | Obligatoire              | false par défaut                                                        |
