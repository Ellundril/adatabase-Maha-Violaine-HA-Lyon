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

-- taux réussite global

-- Question 9 : Quels bénévoles ont la compétence « électricité » ?

SELECT b.nom, b.prenom, c.nom
FROM benevole b
JOIN benevoleCompetence bc ON b.id =bc.benevole_id
JOIN competence c ON bc.competence_id = c.id
WHERE c.nom = 'électricité';

--Question 10 : Quels objets sont en rayon depuis plus de six mois et devraient être sortis ?





