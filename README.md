# Magazine Infos : gestion des rédacteurs

Activité 3 du cours Développement Mobile D-CLIC (niveau approfondi), réalisée par Harmonic Hounleba.

## Fonctionnalités
L'application permet d'ajouter, de lister en temps réel, de modifier et de supprimer des rédacteurs enregistrés dans Cloud Firestore, collection `redacteurs` (champs `nom` et `specialite`).

## Architecture MVC
- `lib/models` : la classe Redacteur
- `lib/controllers` : RedacteurController, seul point d'accès à Firestore
- `lib/views` : les pages de l'application
- `lib/widgets` : les composants réutilisables

## Lancement
Placer `google-services.json` dans `android/app/`, puis exécuter `flutter pub get` et `flutter run` sur un appareil Android.
