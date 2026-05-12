# EzyCourse

A Flutter mobile application built around a social learning platform — featuring a newsfeed, post creation, and comment system — implemented with Clean Architecture and a strict separation of concerns.

---

## Table of Contents

- [Getting Started](#getting-started)
- [Architecture](#architecture)
- [Project Structure](#project-structure)
- [State Management](#state-management)
- [Navigation](#navigation)
- [Dependency Injection](#dependency-injection)
- [Design Decisions](#design-decisions)
- [Dependencies](#dependencies)

---

## Getting Started

### Prerequisites

- Flutter SDK `>=3.6.1`
- Dart SDK `>=3.6.1`
- Android Studio / Xcode (for device/emulator)

### Installation

```bash
# Clone the repository
git clone <repo-url>
cd ezycourse

# Install dependencies
flutter pub get

# Run on a connected device or emulator
flutter run
```

### Build

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

---

## Architecture

The project follows **Clean Architecture** with three distinct layers. Each layer has a single responsibility and depends only on layers below it.

```
┌─────────────────────────────────────┐
│         Presentation Layer          │  UI, ViewModels, Navigation
├─────────────────────────────────────┤
│           Domain Layer              │  Entities, Repository Interfaces
├─────────────────────────────────────┤
│            Data Layer               │  API Services, DTOs, Repo Implementations
└─────────────────────────────────────┘
         ↕ Dependency Injection (GetIt)
```

### Domain Layer (`lib/domain/`)

The innermost layer. Contains pure Dart business objects with zero Flutter or third-party dependencies.

- **Entities** — immutable data models representing business concepts (`PostEntity`, `CommentEntity`, `TokenEntity`)
- **Repository Interfaces** — abstract contracts that define what data operations are available (`AuthRepository`, `NewsfeedRepository`, `CommentRepository`)

The domain layer never knows how data is fetched or stored. It only describes *what* is needed.

### Data Layer (`lib/data/`)

Implements the domain's repository interfaces. Responsible for all I/O.

- **API Services** — abstract interface + concrete implementation pairs, using Dio for HTTP. A `TokenInterceptor` automatically attaches the auth token to every request.
- **DTOs (Data Transfer Objects)** — mirror API response shapes and expose a `toEntity()` method to convert to domain entities. Business logic like date formatting lives here.
- **Local Storage** — abstracted behind a typed `AppStorageManager` hierarchy. `SecureTokenManager` wraps `flutter_secure_storage` for auth tokens.
- **Repository Implementations** — wire together API services and local storage to fulfill domain contracts.

### Presentation Layer (`lib/presentation/`)

Organized **feature-first**. Each feature is self-contained with its own view, viewmodel, state definitions, and feature-local DI binding.

```
presentation/feature/{feature}/
├── binding/       # Registers feature-specific ViewModels into GetIt
├── view/          # Screen widget
├── viewmodel/     # Cubit (ViewModel) + sealed state class
└── widgets/       # Feature-local reusable widgets
```

### Core (`lib/core/`)

Cross-cutting concerns that don't belong to any single layer:

- **Theme** — abstract factory pattern; `AppTheme(Brightness)` produces a complete `ThemeData`
- **Exceptions** — typed `NetworkException` with HTTP status helpers
- **Widgets** — shared UI components (`CoreTextField`, etc.)

---

## Project Structure

```
lib/
├── core/
│   ├── exceptions/
│   ├── theme/
│   │   ├── colors/
│   │   ├── components/
│   │   ├── typography/
│   │   └── variants/          # light_theme.dart, dark_theme.dart
│   ├── values/
│   └── widgets/
├── data/
│   ├── datasource/
│   │   ├── local/
│   │   │   ├── secure_storage/
│   │   │   └── shared_preference/
│   │   └── remote/
│   │       ├── api_client/    # Base Dio client + interceptors
│   │       └── api_service/   # Endpoint definitions
│   ├── dtos/
│   └── repositories/
├── di/
│   ├── di_module/
│   └── register_modules/      # service / api_service / repositories
├── domain/
│   ├── entities/
│   └── repositories/
└── presentation/
    ├── feature/
    │   ├── splash/
    │   ├── login/
    │   ├── newsfeed/
    │   ├── create_post/
    │   └── comment/
    └── navigation/
```

---

## State Management

State is managed with **flutter_bloc** using the **Cubit** variant (no event classes required).

Each feature's ViewModel:
- Extends `Cubit<SomeState>`
- Exposes async methods that drive state transitions
- Uses a **sealed class** for states, enabling exhaustive pattern matching in the UI

```dart
// Example sealed state
sealed class LoginState {}
class LoginInitial extends LoginState {}
class LoginLoading extends LoginState {}
class LoginSuccess extends LoginState {}
class LoginFailure extends LoginState { final String message; ... }
```

The screen wraps its subtree in a `BlocBuilder` (or `BlocConsumer` for side effects like navigation) and switches on the current state.

ViewModels are resolved from GetIt inside feature Bindings, so the widget tree itself never calls constructors directly.

---

## Navigation

Routing uses **GoRouter** with named routes.

```
/splash       → SplashScreen
/login        → LoginScreen
/newsFeed     → NewsfeedScreen
/createPost   → CreatePostScreen
```

`AppNavigator` is a singleton initialized at startup. It wraps GoRouter's context-free navigation API, keeping navigation calls out of ViewModels entirely:

```dart
AppNavigator.instance.navigateToNewsfeed();
AppNavigator.instance.navigateToCreatePost();   // push (preserves back stack)
AppNavigator.instance.back();
```

The splash screen checks auth state on the first frame and redirects to either `/login` or `/newsFeed`.

---

## Dependency Injection

GetIt is used as a **service locator**, wrapped in a thin `DIModule` utility that adds named registration variants.

Initialization runs before `runApp` in three ordered phases:

```
InjectionContainer.injectDependencies()
  1. ServiceRegisterModule      → SecureTokenManager
  2. ApiServiceRegisterModule   → Dio client, interceptors, API services
  3. RepositoriesRegisterModule → concrete repository implementations
```

**Feature-level DI** is deferred: each screen's `initState` calls its feature Binding to register the ViewModel lazily, and `dispose` tears it down. This keeps short-lived objects out of the global container.

```dart
@override
void initState() {
  super.initState();
  LoginBinding().injectDependencies();
}

@override
void dispose() {
  locator.disposeViewModel<LoginViewModel>();
  super.dispose();
}
```

---

## Design Decisions

### Why Clean Architecture?

The primary goal was to keep business logic framework-agnostic and independently testable. Domain entities and repository interfaces have no Flutter imports — they can be unit-tested without a device or emulator.

### Why Cubit over full BLoC?

The features in this app have straightforward, linear state transitions that don't benefit from the event→state indirection of full BLoC. Cubit eliminates boilerplate while keeping state explicit and predictable.

### Why GoRouter?

GoRouter's URL-based, declarative approach integrates cleanly with Flutter's Navigator 2.0, supports deep linking by default, and keeps route definitions in a single place rather than scattered across the widget tree.

### Why GetIt over Riverpod/Provider?

GetIt's service locator pattern decouples ViewModels from the widget tree. ViewModels don't need to be aware of `BuildContext` or `WidgetRef`, which makes them easier to test and reuse. Feature-level Bindings give fine-grained control over object lifetimes.

### DTO/Entity separation

API response shapes change independently of business logic. DTOs absorb serialization concerns (field naming, null handling, date formatting) so that entities stay clean. The `toEntity()` boundary is where that translation happens — once.

### Storage abstraction

`AppStorageManager<T>` + `JsonMappableStorageManager<T>` form a typed hierarchy so that the rest of the app never touches raw storage keys or serialization. Swapping the underlying storage backend (e.g., migrating from SharedPreferences to Hive) requires changing only the concrete class, not the callers.

---

## Dependencies

| Package | Version | Purpose |
|---|---|---|
| `flutter_bloc` | 9.1.1 | State management (Cubit) |
| `go_router` | 14.8.1 | Declarative routing |
| `dio` | 5.8.0+1 | HTTP client |
| `get_it` | 8.0.3 | Service locator / DI |
| `flutter_secure_storage` | 10.1.0 | Encrypted token storage |
| `shared_preferences` | 2.5.5 | Simple key-value persistence |
| `cupertino_icons` | 1.0.8 | iOS-style icon set |
