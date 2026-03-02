# 📚 AI Study Companion

An enterprise-grade Flutter application that helps students capture, organize, and summarize study notes using AI and on-device machine learning.

---

## ✨ Features

- 📷 **Scan text from images** using Google ML Kit Text Recognition (Android/iOS)
- 🤖 **AI-powered summarization** via Google Gemini API
- 💾 **Offline-first** — all notes stored locally, works without internet
- 🔍 **Search notes** by title or content
- 🌙 **Dark/Light theme** toggle with persistence
- ⚡ **Smart caching** — AI summaries cached in Hive to avoid redundant API calls

---

## 🏗️ Architecture

This project follows **Clean Architecture** with clear separation of concerns:

```
lib/
├── core/                          # Shared utilities, error handling, networking
│   ├── error/                     # Failure & Exception classes (dartz)
│   ├── network/                   # Dio client + Interceptors
│   ├── theme/                     # AppTheme + ThemeCubit
│   ├── usecase/                   # Abstract UseCase base class
│   └── utils/                     # Constants
│
├── features/
│   ├── notes/
│   │   ├── domain/                # Entities, Repository interfaces, Use Cases
│   │   ├── data/                  # Models, Datasources (Local/Remote/Cache/ML Kit), Repository Impl
│   │   └── presentation/          # BLoC, Pages, Widgets
│   │
│   └── settings/
│       └── presentation/          # Settings page (theme toggle)
│
├── injection_container.dart       # get_it dependency injection
├── app_router.dart                # auto_route navigation
└── main.dart
```

### Layers
| Layer | Responsibility |
|---|---|
| **Domain** | Pure Dart — Entities, Repository interfaces, Use Cases with `Either<Failure, T>` |
| **Data** | Repository implementations, Models, Datasources (SQLite, Hive, Dio, ML Kit) |
| **Presentation** | BLoC/Cubit, Pages, Widgets |

---

## 🛠️ Tech Stack

| Category | Package |
|---|---|
| State Management | `flutter_bloc`, `bloc` |
| Navigation | `auto_route` |
| Dependency Injection | `get_it` |
| Functional Programming | `dartz` |
| Networking | `dio` |
| JSON Serialization | `json_serializable`, `freezed` |
| Local Database | `sqflite` |
| Key-Value Storage | `hive`, `shared_preferences` |
| ML Kit | `google_mlkit_text_recognition` |
| LLM API | Google Gemini 2.0 Flash |
| Testing | `flutter_test`, `bloc_test`, `mocktail` |

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`
- A [Google Gemini API Key](https://aistudio.google.com/app/apikey)

### 1. Clone the repository
```bash
git clone https://github.com/6614110002-arch/ai_study_companion.git
cd ai_study_companion
```

### 2. Create `.env` file at project root
```
GEMINI_API_KEY=your_gemini_api_key_here
```

### 3. Install dependencies
```bash
flutter pub get
```

### 4. Run code generation
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 5. Run the app
```bash
# Android (recommended for full ML Kit support)
flutter run

# Windows
flutter run -d windows
```

---

## 🧪 Running Tests

```bash
# Unit + Widget tests
flutter test

# Integration test (requires connected device)
flutter test integration_test/app_test.dart -d windows
```

### Test Coverage
| Type | Files | Description |
|---|---|---|
| Unit | `get_all_notes_test.dart`, `add_note_test.dart`, `summarize_note_test.dart` | Use Case logic with mocked repositories |
| Unit | `note_bloc_test.dart`, `summary_cubit_test.dart` | BLoC/Cubit state transitions |
| Widget | `add_note_form_test.dart` | Form validation behavior |
| Integration | `app_test.dart` | End-to-End: open app → create note → verify in list |

---

## 📱 Platform Support

| Platform | CRUD | Theme | AI Summary | ML Kit (Camera/Gallery) |
|---|---|---|---|---|
| Android | ✅ | ✅ | ✅ | ✅ |
| iOS | ✅ | ✅ | ✅ | ✅ |
| Windows | ✅ | ✅ | ✅ | ⚠️ Not supported |
| Web | ❌ | ✅ | ✅ | ❌ |

---

## ⚙️ Core Technical Requirements Checklist

- ✅ **Clean Architecture** — Domain / Data / Presentation layers
- ✅ **Dependency Injection** — `get_it`
- ✅ **Functional Error Handling** — `dartz` `Either<Failure, Success>`
- ✅ **State Management** — BLoC + Cubit
- ✅ **Navigation** — `auto_route` with parameter passing
- ✅ **Local Database** — `sqflite` (offline-first)
- ✅ **Key-Value Storage** — `hive` (AI summary caching) + `shared_preferences` (theme)
- ✅ **Networking** — `dio` with `AuthInterceptor` + `LoggingInterceptor`
- ✅ **JSON Serialization** — `json_serializable`
- ✅ **On-device ML** — Google ML Kit Text Recognition
- ✅ **Cloud LLM** — Google Gemini 2.0 Flash API
- ✅ **Form Validation** — `GlobalKey<FormState>`
- ✅ **Implicit Animation** — `AnimatedContainer` (scan indicator, summary expand/collapse)
- ✅ **Explicit Animation** — `Hero` widget (note list → detail transition)
- ✅ **Unit Tests** — with `mocktail` mocking
- ✅ **Widget Tests** — form validation testing
- ✅ **Integration Tests** — end-to-end flow

---

## 🔒 Security

- API keys are stored in `.env` file (gitignored)
- Never commit `.env` to version control

---

## 👨‍💻 Developer

**Student ID:** 6614110002  
**GitHub:** [@6614110002-arch](https://github.com/6614110002-arch)