# Dictionnaire de données

| NOM                  | DESCRIPTION       | TYPE  | TAILLE | CONTRAINTES | REMARQUES |
| -------------------- | ----------------- | ----- | ------ | ----------- | --------- |
| **DONNATEUR**        |
| nom_donnateur        |
| telephone            |
| estAdherent          |
| nb_de_venues         |
| **OBJET**            |
| lieu_collecte        | boutique/domicile | Texte | 10     | Obligatoire |
| nom_objet            |
| numEtiquette         |
| type_objet           |
| etat_arrivee         |
| poids                |
| parcours             |
| **REPARATION**       |
| nom_benevole         |
| date_mise_en_rayon   |
| date_arrivee_atelier |
| date_depart_atelier  |
| temps_reparation     |
| identifiant_objet    |
| reparationOk         |
| prix_objet           |
| **BOUTIQUE**         |
| date_vente           |
| prix_vente           |
| mode paiement        |
| nb_d'objets_achetes  |
| identifiant_vente    |
| **BENEVOLE**         |
| nom                  |
| prenom               |
| adresse              |
| mail                 |
| telephone            |
| date_arrive          |
| competence           |
| **ATELIERS**         |
| nom                  |
| date_atelier         |
| duree                |
| nb_places            |
| nom_benevole         |
| date_inscription     |
| est_venu             |
| id_atelier           |
