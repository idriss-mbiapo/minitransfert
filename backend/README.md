# MiniTransfer - Backend

Ce dossier contient l'API RESTful pour l'application MiniTransfer, développée avec Spring Boot.

## Technologies

- **Java 21**
- **Spring Boot 3**
- **Spring Security** (pour l'authentification et l'autorisation)
- **JWT (JSON Web Tokens)** pour la gestion des sessions stateless.
- **Maven** pour la gestion des dépendances.
- **Lombok** pour réduire le code boilerplate.
- **MongoDB** comme base de données NoSQL pour stocker les données.

## Choix de Modélisation

### Solde de l'utilisateur

Pour ce projet, le solde (`balance`) de l'utilisateur est stocké directement dans le document `User` plutôt que dans une collection `wallets` séparée. Ce choix a été fait pour les raisons suivantes :

- **Simplicité** : Dans le cadre d'une application de "mini transfert", chaque utilisateur ne possède qu'un seul portefeuille. Intégrer le solde directement dans le modèle `User` simplifie grandement le schéma de la base de données et le code, en évitant la complexité d'une collection supplémentaire et des relations entre elles.

- **Performance** : L'accès au solde est une opération très fréquente. En le stockant avec les informations de l'utilisateur, une seule requête à la base de données est nécessaire pour récupérer toutes les informations essentielles, ce qui est plus performant qu'une seconde requête vers une collection de portefeuilles.

- **Adéquation au besoin** : Cette approche est parfaitement adaptée à la portée du projet. Une collection `wallets` séparée serait une sur-ingénierie et ne deviendrait pertinente que si l'application devait gérer plusieurs portefeuilles par utilisateur (par exemple, pour différentes devises).

## Prérequis

- JDK 21
- Maven

## Base de données (MongoDB)

Le moyen le plus simple de lancer une instance de MongoDB pour le développement local est d'utiliser Docker.

1.  Assurez-vous que Docker Desktop est installé et en cours d'exécution.
2.  Exécutez la commande suivante pour démarrer un conteneur MongoDB :
    ```sh
    docker run --name mongo-minitransfert -p 27017:27017 -d mongo
    ```

L'application se connectera par défaut à cette instance locale sur le port `27017`.

## Configuration

La configuration principale se trouve dans `src/main/resources/application.yaml`. Vous pouvez y modifier :
- Le port du serveur (`server.port`).
- La configuration de la connexion à MongoDB (`spring.data.mongodb.host`, `port`, et `database`).
- Le secret et la durée d'expiration du JWT (`jwt.secret`, `jwt.expiration`).

## Lancement de l'application

Pour démarrer le serveur backend, exécutez la commande suivante à la racine du dossier `backend` :

```sh
mvn spring-boot:run
```

Le serveur sera accessible par défaut à l'adresse `http://localhost:8080`.

## Exécution des tests

Pour lancer la suite de tests unitaires, utilisez la commande :

```sh
mvn test
```

## Endpoints de l'API

- `POST /api/auth/register` : Inscription d'un nouvel utilisateur.
- `POST /api/auth/login` : Connexion d'un utilisateur et récupération d'un token JWT.
- `GET /api/wallet/balance` : Obtenir le solde de l'utilisateur connecté.
- `POST /api/transfers` : Effectuer un transfert d'argent.
- `GET /api/transfers/history` : Obtenir l'historique des transactions de l'utilisateur connecté.