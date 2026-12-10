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

## 🔗 State Management: Riverpod v3.0.3

### Provider Types Used

#### 1. StateNotifierProvider (Network Status)
```dart
final networkStatusProvider = StateNotifierProvider<NetworkStatusProvider, bool>((ref) => NetworkStatusProvider());
```
- Purpose: Manages network connectivity state
- State Type: `bool` (true = connected, false = disconnected)

#### 2. NotifierProvider (Async Data)
```dart
final homePageProvider = NotifierProvider<HomePageProvider, HomePageProviderState>(() => HomePageProvider());
```
- Purpose: Fetches and manages asynchronous data
- Uses `AsyncValue<T>` (loading, success, error)

### Provider Design Principles
1. Single Responsibility: Each provider manages one domain
2. Auto-dispose: Background providers use auto-dispose
3. Separation: State vs Data providers kept separate
4. Lazy Initialization: Providers initialized only when watched

### Repository Pattern

```dart
abstract class AuthRepo {
  Stream<bool> authStateChanged();
  Future<UserModel?> getAuthedUser(); // TODO: Not implemented
  Future<void> login(String username, String password);
  Future<void> logout(String token);
}
```

Repositories are provided via Riverpod with DioService injection.

## 🌐 API Client Layer: Dio with Interceptors

### CacheInterceptor Responsibilities
1. Authorization: Inject Bearer token from Appconfig (skipAuth option)
2. Header Normalization: Set Accept, Accept-Language headers
3. Error Handling:
   - SocketException → Network offline
   - 401 → Logout user, show auth error
   - 500 → Log error
   - BadResponse → Extract message from response body
4. Network Status: Update NetworkStatusProvider

### Error Model Wrapper
```dart
class ErrorModel implements Exception {
  final String error;
  final int statusCode;
}
```

## 🎨 UI Composition Pattern

### ConsumerWidget Pattern
UI components that need to consume Riverpod state:

```dart
class HomePage extends ConsumerStatefulWidget {
  @override
  ConsumerState<HomePage> createState() => _StateHomePage();
}

class _StateHomePage extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    final homeProvider = ref.watch(homePageProvider);
    ref.listen(authProvider, (prev, next) { /* ... */ });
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

## 🎯 Provider Disposal Pattern

Background providers use `dispose: true` for auto-dispose when unused.

## 📐 Widget Composition Hierarchy

```
Material App → GoRouter → BottomNavigationBar → Scaffold → 
CustomScrollView → SliverAppBar/ListView → ConsumerWidget → ref.watch
```