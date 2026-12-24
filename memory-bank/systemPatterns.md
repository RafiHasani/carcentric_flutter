# CarCentric System Architecture Patterns

## 🏛️ Architectural Layers

The project follows a layered architecture:

```
lib/
├── core/          # Shared infrastructure (constants, providers, utils)
├── data/          # Data layer - Repository implementations
├── domain/        # Domain layer - Models, repository abstractions
└── presentation/  # Presentation layer - UI, widgets, pages
```

## State Management: Flutter Bloc ^9.1.4

### Provider Types Used

#### 1. Bloc (Network Status)
```dart
class NetworkStatusEvent {}
class NetworkStatusState { final bool isConnected; NetworkStatusState({required this.isConnected}); }
final networkStatusBloc = Bloc<NetworkStatusEvent, NetworkStatusState>(NetworkStatusState(isConnected: false));
```
- Purpose: Manages network connectivity state using Bloc
- State Type: `NetworkStatusState` with `isConnected` boolean

#### 2. BlocProvider (Async Data)
```dart
class HomePageEvent {}
class HomePageState { final AsyncValue data; }
final homePageBloc = Bloc<HomePageEvent, HomePageState>(HomePageState(data: const AsyncValue.data(null)));
```
- Purpose: Fetches and manages asynchronous data using Bloc
- Uses `AsyncValue<T>` (loading, success, error)

### Bloc Design Principles
1. Single Responsibility: Each Bloc manages one domain
2. Stream Disposal: Background Blocs properly close subscriptions
3. Separation: Events, States, and Blocs kept separate
4. Lazy Initialization: Blocs initialized only when accessed via BlocProvider

### Repository Pattern

```dart
abstract class AuthRepo {
  Stream<bool> authStateChanged();
  Future<UserModel?> getAuthedUser(); // TODO: Not implemented
  Future<void> login(String username, String password);
  Future<void> logout(String token);
}
```

Repositories are provided via Bloc with DioService injection.

## 🌐 API Client Layer: Dio with Interceptors

### CacheInterceptor Responsibilities
1. Authorization: Inject Bearer token from Appconfig (skipAuth option)
2. Header Normalization: Set Accept, Accept-Language headers
3. Error Handling:
   - SocketException → Network offline
   - 401 → Logout user, show auth error
   - 500 → Log error
   - BadResponse → Extract message from response body
4. Network Status: Update NetworkStatusBloc

### Error Model Wrapper
```dart
class ErrorModel implements Exception {
  final String error;
  final int statusCode;
}
```

## 🎨 UI Composition Pattern

### BlocBuilder Pattern
UI components that need to consume Bloc state:

```dart
class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final homeState = context.watch<HomePageBloc>().state;
    context.listen<AuthBloc>((prev, next) { /* ... */ });
    return Scaffold(body: ...);
  }
}
```

### PageController for Carousels
```dart
final PageController controller = PageController(
  initialPage: 10,
  viewportFraction: 0.60,
);
```

## 🔄 Singleton Pattern (Appconfig)

```dart
class Appconfig {
  static final Appconfig _singleton = Appconfig._internal();
  factory Appconfig() => _singleton;
  
  final String baseUrl = 'http://localhost:3000/';
  final String minioBaseUrl = 'http://localhost:9000/';
  String? token;
  UserModel? user;
}
```

## 💾 Local Storage Pattern (SharedPreferences)

### Key Constants
- `appLang`: App language preference
- `authToken`: JWT token
- `user`: Authenticated user
- `searchHistory`: Search history list

## 🗺️ Geographic Coordinate Pattern (Afghanistan Map)

Hardcoded Afghanistan border coordinates as Set<LatLng> with 118 coordinate points for location-based filtering using ray casting algorithm.

## 🎯 Bloc Disposal Pattern

Background Blocs properly close streams when unused using the `close()` method or through Bloc lifecycle management.

## 📐 Widget Composition Hierarchy

```
Material App → GoRouter → BottomNavigationBar → Scaffold → 
CustomScrollView → SliverAppBar/ListView → BlocBuilder → context.watch
```

## 🔲 Grid View Pattern for Car Details (GridView.builder)

- **Layout**: 2-column grid with `SliverGridDelegateWithFixedCrossAxisCount`, fixed row height (`mainAxisExtent: 72.h`), `mainAxisSpacing: 8.h` / `crossAxisSpacing: 8.w`, `shrinkWrap: true` + `NeverScrollableScrollPhysics` inside non-scrollable Column
- **Data**: dynamic `itemCount` from a private `_CarDetailItem(label, value)` list built from `CarModel` fields (Brand, Model, Year, Type via `CarTypeExtension.label`, Price/day, Availability)
- **Colors (theme-driven, no hardcoded hex)**:
  - Card background: `theme.colorScheme.primaryContainer` (maps to AppColors.containerBackroundColor in dark / containerBackroundColorLight in light, via theme_data.dart)
  - Label text: `theme.textTheme.bodySmall` with `onSurfaceVariant`
  - Value text: `theme.textTheme.bodyMedium` with `onSurface`
- **Anti-patterns avoided**: do not combine `childAspectRatio` with `mainAxisExtent` (mutually exclusive); do not hardcode `itemCount`; avoid nested duplicate paddings