# ChatSphere — Frontend Flutter

Frontend mobile Flutter de ChatSphere : interface sombre, accents violet/cyan,
boîte de réception et conversations interactives en mode démo.

## Stack
- Flutter (stable) + Dart null-safety
- Architecture feature-first : `lib/features/<feature>/presentation/...`
- State management : Riverpod (`StateProvider` pour l'état local)
- Navigation : `go_router`
- Fonts : Google Fonts (Poppins titres, Inter corps)
- Icônes : `lucide_icons_flutter`
- Bordure pointillée : `dotted_border`

## Arborescence
```
lib/
├── main.dart                         # branche ThemeData + go_router
├── core/
│   ├── theme/app_theme.dart
│   ├── router/app_router.dart
│   └── widgets/
└── features/
    ├── splash/presentation/splash_screen.dart
    ├── auth/presentation/
    │   ├── register_screen.dart
    │   └── login_screen.dart
    └── chat/
        ├── data/demo_conversations.dart
        └── presentation/
            ├── inbox_screen.dart
            └── chat_screen.dart
```

## Démarrage
```bash
flutter pub get
flutter run
```

## Écrans
- **Accueil** (`/splash`) : écran de bienvenue avec accès à l'inscription ou
  à la connexion.
- **Connexion** (`/login`) : formulaire validé côté client et accès à la démo.
- **Inscription** (`/register`) : formulaire de création avec validation.
- **Messages** (`/home`) : recherche, filtres, contacts en ligne et conversations
  d'exemple.
- **Conversation** (`/chat/:conversationId`) : historique de démonstration et
  envoi de messages en mémoire.

Les écrans de messagerie utilisent des données de démonstration en mémoire.
L'authentification, les messages et les conversations ne sont pas encore reliés à l'API.
