-- Question 1 : Combien d'objets avons-nous reçus le mois dernier, et quel poids total ?
SELECT count(o.id) AS nb_objets, SUM(o.poids) AS poids_kg
FROM objet o
JOIN depot d ON o.depot_id = d.id
WHERE d.dateDepot >= date_trunc('month', CURRENT_DATE - INTERVAL '1 month') AND d.dateDepot < date_trunc('month', CURRENT_DATE);

-- Question 2 : Quels objets sont actuellement en rayon, et depuis combien de temps ?
SELECT id, nom, CURRENT_DATE - dateMiseEnRayon + 1 AS duree_en_rayon_en_jour
FROM objet
WHERE statut = 'en rayon';

--Question 3 : Quelle catégorie se vend le mieux ? Laquelle rapporte le plus ?
SELECT c.nom, count(o.id) AS nb_objets
FROM categorie c
JOIN objet o ON c.id = o.categorie_id
WHERE o.statut = 'vendu'
GROUP BY c.nom
ORDER BY nb_objets DESC;

--Question 4 : Combien d'heures de bénévolat ont été consacrées à la réparation cette année ?
SELECT SUM(duree) AS total_benevolat_heure
FROM reparation;

--Question 5 : Quel est le taux de réussite des réparations, par bénévole et globalement ?
SELECT b.nom, b.prenom, ROUND(100.0 * COUNT(reparationOk) FILTER(WHERE reparationOk = 'réussie')/ count(*),1) AS taux_reussite
FROM benevole b
JOIN reparation r ON b.id =r.benevole_id 
GROUP BY b.nom, b.prenom;
-- taux réussite global
SELECT ROUND(100.0 * COUNT(reparationOk) FILTER(WHERE reparationOk = 'réussie')/ count(*),1) AS taux_reussite
FROM reparation;

 --Question 6 : Quelles personnes nous ont fait plus de trois dépôts ?
SELECT p.nom, p.prenom ,count(*) AS nb_depot
FROM personne p
JOIN depot d ON p.id = d.personne_id
GROUP BY p.nom, p.prenom
HAVING count(*) > 3;

 --Question 7 : Quel poids total avons-nous détourné de la déchetterie (tout ce qui n'est pas recyclé) ?
SELECT  sum(poids) AS poids_total
FROM objet 
where statut != 'recyclé';


 --Question 8 : Quel est le taux de présence réelle sur nos ateliers ?
SELECT intitule , ROUND(100.0 * COUNT(*) FILTER(WHERE estPresent= true)/ count(*),1) AS taux_presence
FROM atelier a
JOIN inscriptionPA i ON a.id = i.atelier_id 
GROUP BY intitule;

-- Question 9 : Quels bénévoles ont la compétence « électricité » ?

SELECT b.nom, b.prenom, c.nom
FROM benevole b
JOIN benevoleCompetence bc ON b.id =bc.benevole_id
JOIN competence c ON bc.competence_id = c.id
WHERE c.nom = 'électricité';

--Question 10 : Quels objets sont en rayon depuis plus de six mois et devraient être sortis ?
SELECT id, nom, dateMiseEnRayon
FROM objet
WHERE statut = 'en rayon' AND objet.dateMiseEnRayon <= date_trunc('month', CURRENT_DATE - INTERVAL '6 month'); 




