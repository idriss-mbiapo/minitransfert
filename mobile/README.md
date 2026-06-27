# MiniTransfer - Application Mobile

Ce dossier contient l'application mobile pour MiniTransfer, développée avec Flutter.

## Technologies

- **Flutter 3**
- **Dart 3**
- **Provider** : Pour une gestion d'état simple et efficace.
- **Dio** : Pour effectuer les appels réseau vers l'API backend.
- **flutter_secure_storage** : Pour stocker de manière sécurisée le token d'authentification (JWT).
- **intl** : Pour le formatage des dates et des nombres (notamment dans l'historique des transactions).
- **Mockito** : Pour la simulation ("mocking") des dépendances dans les tests unitaires.

## Prérequis

- Flutter SDK

## Configuration

1.  **Installer les dépendances** :
    Exécutez la commande suivante à la racine du dossier `mobile` :
    ```sh
    flutter pub get
    ```

2.  **Configuration de l'API** :
    L'URL de base de l'API est définie dans `lib/config/api_constants.dart`. Assurez-vous qu'elle correspond à l'adresse de votre backend en cours d'exécution. Par défaut, elle est configurée pour l'émulateur Android (`http://10.0.2.2:8080/api`) et aussi pour le web (`http://localhost:8080/api`).

## Lancement de l'application

Si vous utilisez un émulateur attendez qu'il soit en cours d'exécution ou qu'un appareil physique est connecté, puis lancez l'application avec :

```sh
flutter run
```

chez moi mon emulateur avait des bugs je suis passer sur le web 
```sh
flutter run  ou flutter run -d chrome
```
puis j'ai choisis l'option 2 (chrome) et ce s'ouvre directeemnt sur le navigateur

## Exécution des tests

Pour lancer les tests de widgets et unitaires, utilisez la commande :

```sh
flutter test
```

### Génération des fichiers de simulation (Mocks)

Si vous modifiez les classes simulées dans les tests, vous devez régénérer les fichiers de mock avec `build_runner` :
```sh
dart run build_runner build --delete-conflicting-outputs
```