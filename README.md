<img src="assets/icon/app_icon.png" width="96" alt="Flashcard Quiz icon">

# Flashcard Quiz

![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Kotlin](https://img.shields.io/badge/Kotlin-7F52FF?style=for-the-badge&logo=kotlin&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-DD2C00?style=for-the-badge&logo=firebase&logoColor=white)

A Flutter app for making flashcards, studying them by topic, and tracking what you have mastered.

## Screenshots

| Study | Topics | Add a card | Dark mode |
| --- | --- | --- | --- |
| <img src="docs/screenshots/cards.png" width="200" alt="Study mode with a question card"> | <img src="docs/screenshots/topics.png" width="200" alt="Mastery progress for each category"> | <img src="docs/screenshots/add.png" width="200" alt="Form for adding a flashcard"> | <img src="docs/screenshots/dark.png" width="200" alt="Study mode in dark mode"> |

## Features

- Email sign-up and login; every account has its own deck, synced with Cloud Firestore
- Starter deck in 7 categories: AI, Web Dev, Algorithms, Programming, Database, Dart and General
- Add, edit, delete, search and favorite cards, with suggested topics and questions
- Study mode: reveal the answer, then rate the card Hard, Learning or Mastered
- Filter by status, category or favorites, in card or list view
- Day streak, daily goal and mastery progress per category
- Dark mode, six accent colors and three text sizes

## Built with

**Languages**

- Dart: the whole app, including screens, logic and tests
- Kotlin: sound effects on Android

**Frameworks and services**

- Flutter
- GetX for state, routing and dependency injection
- Firebase Auth and Cloud Firestore for accounts and sync
- GetStorage for settings saved on the device

## Project structure

```
lib/
  app/        routes, bindings and theme
  core/       services, shared widgets and constants
  data/       models, Firebase providers, repositories and starter cards
  features/   splash, onboarding, auth, home and flashcards
```

## Run it

```
flutter pub get
flutter run
flutter test
```

To use your own Firebase project, run `flutterfire configure`, then enable Email/Password sign-in and Cloud Firestore.
