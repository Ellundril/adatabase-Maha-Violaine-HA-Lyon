# Décisions de conception

- Décision n°1
  - Faire une entité personne qui comprend toutes les personnes qui déposent des objets, en achètent ou participent aux ateliers.
  - Faire une entité bénévole distincte de personne. Celle-ci concerne uniquement les bénévoles qui animent les ateliers ou font les réparations.

  Conséquence : un bénévole qui dépose ou achète aussi des objets sera présent dans les deux tables.

- Décision n°2 :
  - Nous n'avons pas relié les personnes aux ventes. Nous n'avons pas de moyen de savoir qui a acheté quel objet. Malika n'a pas demandé d'informations à ce sujet donc on a considéré qu'elles n'étaient pas nécessaires.

- Décision n°3 :
  - Les coordonnées des personnes et des bénévoles comprennent : nom, prenom, adresse, mail, téléphone.
