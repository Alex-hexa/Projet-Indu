# BlueHorse

## Attention : 
### Ne jamais push sur dev ou prod !!! Toujours créer une branche en suivant la convention de branche pour chaque fonctionnalité / page. Si vous avez des questions, vous pouvez vous référer au chef de projet Alexandre, ou à Cyprien.
### Ne pas utiliser les IA bêtement. C'est un outil qui ne doit pas vous remplacer. Vous devez comprendre ce que vous faites sinon on se retrouvera très vite avec des problèmes sur le projet. Merci

## Push
Avant de push vos modifications, il faut créer une branche (en suivant la convention de branche). 
Exemple : Je veux dev la page "Compte". Avant de commencer mon travail, je créer ma branche "feature/page-compte" et je travail depuis cette branche.

## Pull Request
Lorsque que vous faites un push de votre branche, vous devez créer une Pull Request de votre branche vers dev depuis l'interface web de git. Alexandre et/ou Cyprien vérifiront la conformité et le bon fonctionnement du code avant de valider votre MR. Si il y à des choses qui ne vont pas, ils laisserons des commentaires et vous pourrez modifier en conséquance.
Rappel : Vous créez votre Pull Request mais pas votre Merge Request.

## Variable, fonction...
Les variables, fonctions et autres, doivent-être en anglais.

## Convention de branche
| Type |  Utilisation  | Exemple |
|:-----|:--------:|------:|
| **feature**   | Nouvelle fonctionnalité pour l'utilisateur | `feature/auth: ajout du formulaire de login` |
| **fix**   | Correction d'un bug | `fix/api: correction erreur 500 sur /users` |
| **docs**   | Modification de la documentation technique | `docs: ajout des étapes d'installation` |
| **ci**   | Modification sur la CI/CD ou Docker | `ci/docker: ajout de...` |
| **refactor**   | Amélioration du code sans changer le comportement | `refactor/user: simplification de...` |

## Commit
Les commits doivent être compréhensibles pour tout le monde. Pensez à détailler un minimum ce que vous avez fait. Quelqu'un qui ne sait pas quelle était votre tâche doit comprendre ce qui a été fait en lisant le commit.

___

## Commande pour lancer le projet (toujours à la racine du projet)

#### Pour initialiser le projet (une seule fois)
```
docker compose up --build
docker compose exec backend composer require symfony/orm-pack
docker compose exec backend composer require --dev symfony/maker-bundle
```
#### Dans backend/config/packages/doctrine.yaml, ajoute cette ligne sous dbal (si il n'y est pas déjà) :
```
schema_filter: ~^[^.]+$~
```

### Docker
#### Pour lancer les conteneurs
```
docker compose up
```
#### Pour arrêter les conteneurs
```
docker compose down
```
___

### Symfony
```
http://localhost:8000
```
#### Pour voir les logs
```
docker compose logs -f backend
```
### React 
```
http://localhost:5173
```
___

## Mettre à jour la base de donnée
```
docker compose exec backend php bin/console make:migration
```
et
```
docker compose exec backend php bin/console doctrine:migrations:migrate
```

### Vérifier si les migrations ont été appliquées
```
docker compose exec backend php bin/console doctrine:migrations:status
```

### Vérifier si les entités et la base de données sont synchronisées
```
docker compose exec backend php bin/console doctrine:schema:validate
```
___
