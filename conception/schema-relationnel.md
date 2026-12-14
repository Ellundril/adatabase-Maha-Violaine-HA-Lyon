# Schéma relationnel

Depot ( <u>idDepot</u>, lieuDepot, dateDepot, #idPersonne ) R1 + R2

Personne ( <u>idPersonne</u>, nom, prenom, telephone, adresse, mail, estAdherent ) R1

Atelier ( <u>idAtelier</u>, intitule, date, duree, nbPlaces, #idBenevole ) R1 + R2

Benevole ( <u>idBenevole</u>, nom, prenom, telephone, adresse, mail, dateAdhesion ) R1

Objet ( <u>idObjet</u>, nom, statut, etatArrivee, poids, dateMiseEnRayon, prixEtiquette, prixPaye, #idDepot, #idVente, #idCategorie ) R1 + R2

Vente ( <u>idVente</u>, date, modePaiement ) R1

Reparation ( <u>idReparation</u>, duree, date, reparationOk, #idObjet, #idBenevole ) R1 + R2

Competence ( <u>idCompetence</u>, nom ) R1

Categorie ( <u>idCategorie</u>, nom ) R1

InscriptionPA ( <u>#idPersonne, #idAtelier, #dateAtelier</u>, estPresent, dateInscription ) R3

BenevoleCompetence ( <u>#idCompetence, #idBenevole</u> ) R3


