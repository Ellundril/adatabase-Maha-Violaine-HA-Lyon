# Adatabase

## Introduction

La Remise est une ressourcerie associative. Adatabase crée une base de données qui va permettre de proposer ensuite un outil aux bénévoles de l'association pour gérer la Remise de façon plus simple que sur cahier et tableur.

## Initialisation de la base

Pour initialiser la base il faut suivre les commandes suivantes :

1.

```bash
docker compose up -d
```

2.

```bash
docker compose exec -T db psql -U ada -d laremise < migration_down.sql
```

3.

```bash
docker compose exec -T db psql -U ada -d laremise < migration_up.sql
```

3.

```bash
docker compose exec -T db psql -U ada -d laremise < seed.sql
```

## Lancement des requêtes

Pour lancer les requêtes et obtenir les résultats dans un fichier texte :

```bash
docker compose exec -T db psql -U ada -d laremise < queries.sql > resultats.txt
```
