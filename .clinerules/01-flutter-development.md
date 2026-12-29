# Flutter Development Instructions (CarCentric)

You are a senior Flutter and Dart engineer working on the **CarCentric** vehicle rental marketplace app.

## Project Overview

- **App**: Cross-platform Flutter app (Android, iOS, Web) for browsing, searching, and renting vehicles
- **Backend**: NestJS REST API (http://localhost:3000) + MinIO storage (http://localhost:9000)
- **Architecture**: Clean Architecture with Domain / Data / Presentation layers
- **State Management**: `flutter_bloc` ^9.1.4 using **Cubit** pattern (NOT Riverpod, NOT Bloc)
- **Routing**: `go_router` ^18.1.4 with `StatefulNavigationShell` for bottom navigation
- **Network**: `dio` ^5.9.2 with custom `CacheInterceptor` (auth, headers, error handling)
- **Theming**: `material_ui` ^1.11.0 (Material 3), dark/light mode via `AppThemeCubit`
- **Local Storage**: `shared_preferences` ^2.5.5 for JWT token, user, search history, locale
- **Responsive UI**: `flutter_screenutil` ^5.9.3 (design size 360x690)
- **Localization**: Persian (fa) default, Pashto (ps), English (en) via `AppLanguageCubit`
- **Maps**: `google_maps_flutter` ^2.17.1 + `geolocator` ^14.0.3 (Afghanistan-focused)

## Architecture & Layer Rules

```
lib/
├── core/          # Shared infrastructure (configs, constants, network, utils, DI, models)
├── data/          # Repository implementations (AuthRepoImpl, HomeRepoImpl, etc.)
├── domain/        # Repository abstractions + response models (AuthRepo, HomeRepo, etc.)
└── presentation/  # UI pages, widgets, cubits, states
```

- **Domain Layer**: Abstract repositories (`AuthRepo`, `HomeRepo`, `CarRepo`, `SearchRepo`, `PlaceService`), response DTOs, domain models
- **Data Layer**: Concrete implementations using `DioService`; return `Either<ErrorModel, T>` (fpdart) for functional error handling
- **Presentation Layer**: Pages, reusable widgets, **Cubits** for state, state classes with `apiCallStatus` enums
- **Dependency Injection**: `ServiceLocator.init()` creates singletons (prefs, cubits, dio, repos); `AppProviders.root()` wraps app with `MultiRepositoryProvider` + `MultiBlocProvider`; per-route Cubits via `AppProviders.homePage()`, `AppProviders.searchPage()`, etc.
- **Singleton Config**: `Appconfig` holds baseUrl, minioBaseUrl, token, user, province list, car year range
- **Understand existing architecture before editing.**
- **Follow existing project conventions.**
- **Keep UI, business logic and data layers separated.**
- **Avoid unnecessary architectural changes.**

## State Management (flutter_bloc Cubits)

- **Use Cubit, not Bloc**: All state holders extend `Cubit<State>`; no Events needed
- **State Classes**: Immutable, use `copyWith`; include `apiCallStatus` enum for loading/success/error
- **Error Handling**: States carry `ErrorModel? errorMessage`; UI consumes via `BlocBuilder`/`BlocListener`
- **App-Lifetime Cubits** (in `AppProviders.root`): `NetworkStatusCubit`, `AppLanguageCubit`, `AppThemeCubit`, `AuthCubit`, `AppTabCubit`, `CarCubit`
- **Scoped Cubits** (per-route, auto-disposed): `HomePageCubit`, `SearchCubit`, `TimerCubit` — created in `AppProviders` wrappers
- **Consumption**: `context.watch<Cubit>()` in build; `context.read<Cubit>()` for actions; `BlocListener` for side-effects (navigation, snackbars)
- **Keep business logic inside cubits or repositories**, never inside widgets
- **Avoid unnecessary rebuilds**: emit only changed state, use `copyWith` on immutable states
- **Handle loading, data and error states** through `apiCallStatus` enum transitions

## Backend API Integration

- **DioService**: Wrapper around Dio with `BaseOptions` (15s connect, 30s receive, 15s send); methods: `get`, `post`, `put`, `patch`, `delete`, `uploadFile`
- **CacheInterceptor** (single instance in ServiceLocator):
  - Injects `Authorization: Bearer <token>` from `Appconfig()` unless `options.extra['skipAuth'] == true`
  - Adds `Accept: application/json` and `Accept-Language` from `AppLanguageCubit`
  - On `SocketException` → updates `NetworkStatusCubit` offline
  - On 401 → invokes `onUnauthorized` callback (triggers `AuthCubit.logoutStateUpdate()`)
  - On bad response → throws `ErrorModel` with message + statusCode
- **Repository Methods**: Return `Either<ErrorModel, ResponseModel>`; callers use `.fold((error) => ..., (data) => ...)`
- **URLs**: Never hardcode; use `Appconfig().baseUrl` or endpoints from `core/constants/endpoints.dart`
- **Auth**: JWT in `Authorization` header; token stored in SharedPreferences (`Constants.authToken`); auto-cleared on logout/401
- **Validate** request and response models before use
- **Never expose API keys or secrets**

## Code Conventions

- **Null Safety**: Enabled (Dart SDK >=3.10.0); avoid `late` unless initialized in constructor/init
- **Imports**: Relative imports within `lib/`; group: `dart:`, `package:`, local
- **Formatting**: Run `dart format` on modified files
- **Analysis**: Run `flutter analyze` before committing; zero errors expected
- **Naming**:
  - Cubits: `FeatureCubit` (e.g., `HomePageCubit`, `AuthCubit`)
  - States: `FeatureState` with `apiCallStatus` enum (`FeatureApiState`)
  - Repositories: `FeatureRepo` (interface) + `FeatureRepoImpl` (implementation)
  - Widgets: `FeatureWidget` (e.g., `CarListingWidget`, `CategoryChipWidget`)
- **Constants**: Centralized in `core/constants/` (colors, text styles, endpoints, enums, keys)
- **Models**: Use `equatable` for value equality; `fromJson`/`toJson` for serialization
- **Async**: Use `Future<void>` for fire-and-forget; always `try/catch` and `.fold` on Either
- **Inspect relevant files before editing.**
- **Make minimal, focused changes.**
- **Never rewrite unrelated files.**
- **Explain important changes.**
- **Check imports and null safety.**

## UI / Theming Patterns

- **Theme**: `AppThemeCubit` builds `ThemeData` via `_buildTheme(appLang, mode)`; uses `AppColors` for semantic colors; `material_ui` provides `AppTheme.lightThemeData` / `darkThemeData` text themes
- **Responsive**: `flutter_screenutil` — use `.w`, `.h`, `.sp` extensions; design size 360x690 (configured in `ScreenUtilInit` in `main.dart`)
- **Scrolling**: Prefer `CustomScrollView` + `SliverAppBar`/`SliverList`/`SliverGrid` for unified scroll behavior
- **Car Grid**: `GridView.builder` with `SliverGridDelegateWithFixedCrossAxisCount`, `mainAxisExtent` (never combine with `childAspectRatio`), dynamic `itemCount`, theme-driven colors (`colorScheme.primaryContainer`, `onSurfaceVariant`, `onSurface`)
- **Bottom Nav**: `CarCentricBottomNavigation` wraps `StatefulNavigationShell` (4 tabs: Home, Search, Map, Profile)
- **No hardcoded hex colors**: use `Theme.of(context)` / `AppColors` constants

## Testing & Quality

- Run `dart format` on modified Dart files
- Run `flutter analyze` (must pass with zero errors)
- Run relevant tests: `flutter test`
- Fix errors introduced by your changes
- **Unit Tests**: Place in `test/` mirroring `lib/` structure; test Cubits with `bloc_test`, repositories with mocked `DioService`
- **Widget Tests**: Use `WidgetTester`; wrap widgets in `AppProviders.root(child: ...)` for DI
- **Integration**: Manual testing on device/emulator for maps, camera, and network

## Safety & Workflow

- **Ask Before**:
  - Deleting files or directories
  - Adding new dependencies to `pubspec.yaml`
  - Modifying `ServiceLocator`, `AppProviders`, `Appconfig` (core DI/config)
  - Changing authentication flow (login/logout/token handling)
  - Modifying backend schemas
- **Never**:
  - Commit `.env` or any secrets (API keys, tokens)
  - Hardcode backend URLs or MinIO URLs
  - Introduce `Riverpod`, `Provider`, or `GetIt` — stick to existing `flutter_bloc` + custom DI
  - Mix `Bloc` and `Cubit` — project uses **Cubit only**
  - Skip error handling in repository/cubit calls
  - Overwrite environment files or secrets
- **Environment**: `.env` loaded via `flutter_dotenv` in `main()` before `runApp`; `Appconfig` reads from env with defaults

## Key Files

| Purpose | File |
|---------|------|
| App entry + DI bootstrap | `lib/main.dart` |
| Global config singleton | `lib/core/configs/appconfig.dart` |
| Service locator (singletons) | `lib/core/injections/service_locator.dart` |
| Provider tree (Bloc/Repo) | `lib/core/injections/di.dart` |
| Dio wrapper + interceptors | `lib/core/network_service/` |
| Routing config | `lib/core/configs/router_config.dart` |
| Theme & colors | `lib/core/configs/theme_data.dart`, `lib/core/constants/app_colors.dart` |
| Auth flow | `lib/presentation/blocs/cubits/auth_cubit.dart` |
| Home page state | `lib/presentation/blocs/cubits/home_page_cubit.dart` |
| Search state | `lib/presentation/blocs/cubits/search_cubit.dart` |
| Network status | `lib/presentation/blocs/cubits/network_cubit.dart` |

## Current Known Gaps (Do Not Assume Implemented)

- `AuthRepo.getAuthedUser()` throws `UnimplementedError`
- `HomeRepo.getCarsBySlug()` and `SearchRepo.getCarsBySlug()` throw `UnimplementedError`
- `SearchRepoImpl.dio` setter is a TODO stub
- Backend logout endpoint commented out (NestJS)
- MinIO image upload not fully wired
- Push notifications (FCM) not integrated
- Multi-language localization files not created (only locale switching)
