# CarCentric Technology Context

## 📦 Dependencies & Technologies

### Flutter SDK & Platform
- **Flutter SDK**: ≥3.10.0 (stable channel)
- **Flutter Version**: Used in pubspec.yaml constraints
- **Material Version**: Material 3 design system
- **Cupertino Widgets**: For iOS-native UI components

### Core Frameworks
| Package | Version | Purpose |
|---------|---------|---------|
| `flutter_riverpod` | ^3.0.3 | State management (v3 syntax) |
| `go_router` | ^18.1.4 | Declarative routing with StatefulNavigationShell |
| `dio` | ^5.9.2 | HTTP client with interceptors |

### UI Components
| Package | Version | Purpose |
|---------|---------|---------|
| `material_ui` | ^0.13.0 | Material Design 3 implementation |
| `flutter_screenutil` | ^1.2.2 | Responsive design scaling |
| `carousel_slider` | ^5.0.0 | Horizontal image/carousel slider |

### Network & Data
| Package | Version | Purpose |
|---------|---------|---------|
| `cached_network_image` | ^3.3.1 | Cached image loading from URLs |
| `connectivity_plus` | ^6.1.1 | Network connectivity detection |
| `shared_preferences` | ^2.2.2 | Local key-value storage |

### Location & Maps
| Package | Version | Purpose |
|---------|---------|---------|
| `google_maps_flutter` | ^2.5.0 | Google Maps platform integration |
| `geolocator` | ^10.1.0 | Device location services |
| `location` | ^7.0.3 | Location permissions/requests |

### File & Image Handling
| Package | Version | Purpose |
|---------|---------|---------|
| `image_picker` | ^1.0.7 | Camera/gallery image selection |
| `flutter_svg` | ^2.1.0 | SVG image rendering |
| `cached_network_image` | ^3.3.1 | Image caching |

### Utilities
| Package | Version | Purpose |
|---------|---------|---------|
| `equatable` | ^2.0.5 | Value equality for models |
| `crypto` | ^3.0.3 | Cryptographic operations |
| `fpdart` | ^1.0.0 | Functional programming helpers |
| `flutter_dotenv` | ^5.1.0 | Environment variable loading |
| `path_provider` | ^2.1.2 | Platform file paths |
| `mime` | ^1.0.4 | MIME type detection |

### Platform Channels (Optional/Unknown)
- FCM / Firebase (likely used for push notifications - not in pubspec yet?)

## 🔌 Backend Integration

### API Configuration
```dart
final String baseUrl = 'http://localhost:3000/';
final String minioBaseUrl = 'http://localhost:9000/';
```

### Backend Technology Stack (Inferred from context)
- **Framework**: NestJS (mentioned in backend section)
- **Port**: 3000
- **Storage**: MinIO object storage on port 9000

### HTTP Client Setup
```dart
Dio dio = Dio();
// Interceptor chain:
// 1. CacheInterceptor.onRequest - Add headers (Auth, Accept, Accept-Language)
// 2. CacheInterceptor.onResponse - Process responses
// 3. CacheInterceptor.onError - Handle errors (logout on 401)
```

### Authentication Flow
- JWT Bearer tokens
- Token stored in SharedPreferences under 'authToken'
- Automatic token injection via Dio interceptor
- Logout triggered on 401 Unauthorized errors

## 🎨 Design System Configuration

### Theme Provider (AppThemeData)
- Manages dark/light theme states
- Provides Material3 ThemeData instances
- Uses primary color: Yellow/Gold (#FFB9BCBB variant)

### Color Palette (AppColors)
```dart
// Light Theme
- Scaffold background: #F9F9F9
- Accent/Primary: B9BCBB
- Container background: light gray variant

// Dark Theme  
- Scaffold background: #242A32
- Accent/Primary: FFB9BCBB
- Container background: dark gray variant

// Navigation States
- Focused button: AppColors.focueButtonColor (yellow/gold)
- Unfocused button: AppColors.unFocuButtonColor
```

### Typography (Material 3)
Uses `textTheme` from Material UI:
- `displaySmall`: Large headings (Login page logo text)
- `headlineLarge`: Medium-large text (splash screen)
- `headlineMedium`: Medium text (section titles)
- `bodyMedium`: Body text with color customization

## 📱 Platform Configuration

### Android
- Material 3 implementation
- AndroidX compatibility
- Native Android widgets via platform channels (if needed)

### iOS  
- Cupertino widgets for native feel
- iOS-specific rendering optimizations
- ScreenUtil handles responsive scaling

### Web
- Canvas rendering fallback
- Touch event emulation
- Responsive breakpoints handled by ScreenUtil

## 🌐 Internationalization

### Supported Languages
```dart
enum AppLang { fa, ps, en }
```
- `fa`: Persian (Farsi) - Default
- `ps`: Pashto
- `en`: English

### Language Storage
- Language preference stored in SharedPreferences
- Key: 'appLang'
- Provider: `appLangProvider` manages locale state

## 🔐 Environment Configuration

### Environment Variables (via .env)
```dart
class Appconfig {
  final String baseUrl = env['BASE_URL'] ?? 'http://localhost:3000/';
  final String minioBaseUrl = env['MINIO_BASE_URL'] ?? 'http://localhost:9000/';
}
```

### Hardcoded Values (Not Configurable)
- Afghanistan province list (14 provinces)
- Afghanistan border coordinates (polygon points)
- Year range: 1990-2026

## 🧪 Testing & Development

### Development Flags
- Production debug mode can be enabled/disabled via `Appconfig().isProd`

### Logging
- Error handling via Dio interceptors
- ErrorModel wrapper for consistent error format
- Network status provider updates for offline detection

## 📊 Known Technology Gaps

1. **FCM/Firebase**: Push notifications likely needed but not confirmed in dependencies
2. **Payment Gateway**: Not integrated (for future monetization)
3. **Real-time Updates**: WebSocket or polling not implemented
4. **Analytics**: No analytics SDK found in dependencies
5. **Crash Reporting**: No crash reporting (Firebase Crashlytics, Sentry, etc.)

## 🔄 Dependency Management

### pubspec.yaml Organization
- `dependencies`: Runtime only
- No `dev_dependencies` shown in current inspection
- All UI/framework versions use semantic versioning with upper bounds