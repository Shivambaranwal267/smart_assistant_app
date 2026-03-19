# 🤖 Smart Assistant App

> A Flutter mobile application simulating a real-world AI assistant experience.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![BLoC](https://img.shields.io/badge/BLoC-Pattern-blueviolet?style=for-the-badge)
![SharedPreferences](https://img.shields.io/badge/SharedPreferences-Offline-green?style=for-the-badge)

---

## 📱 Screens

| Home Screen | Chat Screen | History Screen |
|---|---|---|
| Paginated suggestions list | Chat UI with assistant | Previous conversations |
| Shimmer loading | Animated bubbles | Offline persistence |
| Infinite scroll | Loading indicator | Clear history |

---

## ✨ Features

### Core
- Paginated suggestions list (50 items across 5 pages)
- Infinite scroll — auto-loads next page on scroll
- Pull-to-refresh on suggestions list
- Chat screen with send and receive messages
- Random smart replies simulating AI assistant
- Chat history screen with full conversation log
- Clear chat with confirmation dialog
- Error handling with retry on all screens

### Bonus (All Implemented ✅)
- **Offline chat persistence** using SharedPreferences
- **Dark mode** support via `ThemeMode.system`
- **Animated chat bubbles** (slide-in animation)
- **Shimmer loading** effect on suggestions
- **Unit tests** for SuggestionBloc

---

## 🏗️ Architecture

The project follows **Clean Architecture** with clear separation of concerns:

```
UI (Screens/Widgets)
       │ dispatches Events
       ▼
    BLoC
       │ calls
       ▼
  Repository
    /       \
ApiService   LocalStorageService
(Dummy Data) (SharedPreferences)
```

### 3 Independent BLoCs
- **SuggestionBloc** — Fetches paginated suggestions, handles load more and refresh
- **ChatBloc** — Manages chat messages, sending, loading, and clearing
- **HistoryBloc** — Loads and clears chat history

---

## 📁 Folder Structure

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   │   ├── api_constants.dart
│   │   └── app_constants.dart
│   └── theme/
│       └── app_theme.dart
├── data/
│   ├── models/
│   │   ├── suggestion_model.dart
│   │   ├── chat_message_model.dart
│   │   └── pagination_model.dart
│   ├── repositories/
│   │   ├── suggestion_repository.dart
│   │   └── chat_repository.dart
│   └── services/
│       ├── api_service.dart
│       └── local_storage_service.dart
└── presentation/
    ├── blocs/
    │   ├── suggestion/  (bloc, event, state)
    │   ├── chat/        (bloc, event, state)
    │   └── history/     (bloc, event, state)
    ├── screens/
    │   ├── home/        (home_screen, suggestion_card)
    │   ├── chat/        (chat_screen, chat_bubble, chat_input)
    │   └── history/     (history_screen, history_tile)
    └── widgets/
        ├── app_loader.dart
        └── error_widget.dart
```

---

## 🛠️ Tech Stack

| Package | Version | Purpose |
|---|---|---|
| flutter_bloc | ^8.1.3 | BLoC state management |
| equatable | ^2.0.5 | Value equality for states/events |
| shared_preferences | ^2.2.2 | Offline local storage |
| http | ^1.1.0 | HTTP client |
| google_fonts | ^6.1.0 | Poppins typography |
| shimmer | ^3.0.0 | Shimmer loading effect |
| bloc_test | ^9.1.5 | Unit testing for BLoC |
| mocktail | ^1.0.1 | Mock objects for tests |

---

## 🚀 Setup & Installation

### Prerequisites
- Flutter SDK (latest stable)
- Dart SDK
- Android Studio or VS Code
- Android emulator or physical device

### Steps

```bash
# 1. Clone the repository
git clone https://github.com/your-username/smart_assistant.git
cd smart_assistant

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run

# 4. Run unit tests
flutter test
```

---

## 🔌 API Details

The app uses a local dummy data service simulating real API responses with 800ms delay.

| Method | Endpoint | Description |
|---|---|---|
| GET | `/suggestions?page={page}&limit={limit}` | Returns 50 paginated suggestions (10/page, 5 pages) |
| POST | `/chat` | Sends message, returns random smart reply |
| GET | `/chat/history` | Returns pre-loaded chat history |

---

## ✅ Evaluation Criteria Coverage

| Area | Implementation | Status |
|---|---|---|
| Flutter Basics | Stateful/Stateless widgets, ListView, ScrollController, lifecycle | ✅ |
| Code Quality | Repository pattern, clean naming, modular structure | ✅ |
| API Handling | Async/await, try-catch, loading states | ✅ |
| State Management | BLoC with Events/States, Equatable, 3 independent BLoCs | ✅ |
| Navigation & Routing | MaterialPageRoute, data passing, back navigation | ✅ |
| Theming & Styling | ThemeData, light/dark theme, Google Fonts | ✅ |
| Pagination | Infinite scroll, LoadNextPage event, shimmer | ✅ |
| UI/UX | Animations, error/empty states, loading indicators | ✅ |

---

## 🎁 Bonus Features

| Feature | Status |
|---|---|
| Offline chat history (SharedPreferences) | ✅ Implemented |
| Dark mode support | ✅ Implemented |
| Animations in chat (slide-in bubbles) | ✅ Implemented |
| Unit tests (SuggestionBloc) | ✅ Implemented |

---

## 👨‍💻 Developer

**Shivam** — Associate Software Engineer  
Flutter • React.js • Spring Boot • Laravel
