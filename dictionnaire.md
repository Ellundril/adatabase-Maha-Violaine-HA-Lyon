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
|    |
| **BOUTIQUE**         |
| prixEtiquette        |  prix de passage en caisse | NUMRIQUE |    |  obligatoire |
| date_vente           |  Date du passage en caisse | DATE |     | obligatoire | vide tant que l'objet n'est pas en rayon
| prixPaye             |  prix en euro |numric |    | positif | peut étre inférieur au prix étiquette
| modePaiement         | moyen paiement | NUMERIC |    |  obligatoire, posiif |   |  Espéces , carte ou chéque 
| **BENEVOLE**         |
| nomBenevole          | Nom du bénévole | texte | 50   |  obligatoire
| prenomBenevole       | Prénom du bénévole |  texte |  50  |  obligatoire
| adresse              | Adresse postale du bénévole | texte | 50 |obligatoire
| mail                 | Adresse e-mail du bénévole  | texte | 50 | unique
| telephone            | Numéro de téléphone du bénévole | texte | 50 | obligatoire | il commence par 0
| date_arrive          | Date à laquelle il a rejoint l'asso | DATE |    | obligatoire
| **competence**       |
| nomCompetence        | Savoir-faire d'un bénévole | texte | 100 |obligatoire, unique  | couture, électricité, ......
| **ATELIERS**         |
| intitule             |  Titre de l'atelier | texte |  100  |obligatoire
| dateAtelier          |  Date de l'atelier  |DATE |    |obligatoire | peut revenir à une autre date 
| dureeAtelier         | Durée de l'atelier en heures | NUMERIC |  | obligatoire, positif | 
| nb_places            | Nombre de places disponibles |NUMRIC |  | obligatoire, positif | animé par une seul benevole
| **INSCRITIOPN**      |
| dateInscription      | Date à laquelle la personne s'inscrit | DATE |  | obligatoire
| estPresent           | La personne est venue ou non   | BOOLEAN |      |  PAR défaut: faux
