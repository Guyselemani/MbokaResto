# MbokaResto

Une application Flutter pour la gestion d'un restaurant.

> Comme à la maison, servi plus vite.

## Fonctionnalités

- Page de bienvenue animée
- Connexion par rôle : admin, serveur, cuisinier, caissier
- Page d'accueil adaptée au rôle de la personne connectée

## Lancer le projet

```bash
flutter pub get
flutter run
```

## Structure

```
lib/
├── main.dart             # Point d'entrée
├── theme.dart            # Couleurs, thème et transitions
├── page_bienvenue.dart   # Écran de bienvenue
├── login_page.dart       # Connexion
├── page_accueil.dart     # Accueil selon le rôle
└── widgets/
    └── animations.dart   # Animations réutilisables
```
