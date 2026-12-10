# CarCentric Flutter Project Brief

## 📱 Product Overview
CarCentric is a cross-platform Flutter mobile application for browsing, searching, and renting vehicles (cars). The app serves as the client layer for a NestJS backend API.

## 🎯 Purpose
Provide a unified codebase experience across Android, iOS, and Web platforms for vehicle picking, tracking, and rental operations.

## 🏗️ Architecture
Follows Clean Architecture principles with:
- **Domain Layer**: Abstract repositories and models
- **Data Layer**: Repository implementations using Dio HTTP client
- **Presentation Layer**: UI pages with Riverpod state management

## 🔧 Tech Stack Summary
- **Language**: Dart (Flutter SDK ≥3.10.0)
- **UI Framework**: Material UI (Material 3)
- **State Management**: Flutter Riverpod v3.0.3
- **Routing**: GoRouter v18.1.4
- **Network Client**: Dio v5.9.2 with custom interceptors
- **Backend Communication**: REST API via Dio
- **Image Handling**: cached_network_image, flutter_image_compress, image_picker
- **Maps**: google_maps_flutter

## 📂 Project Structure
```
lib/
├── core/                    # Shared constants, utils, providers
│   ├── configs/            # Router, theme, app config
│   ├── constants/          # Colors, text styles, endpoints, enums
│   ├── models/             # Domain models (User, Car, Address)
│   ├── network/            # Dio client and interceptors
│   ├── utils/              # Helper functions
│   └── app_providers/      # Riverpod providers
├── data/                   # Repository implementations
├── domain/                 # Repository abstractions & response models
├── presentation/           # UI pages, widgets, providers
└── main.dart              # App entry point

memory-bank/               # Project documentation (this directory)
```

## 🌐 API Configuration
- **Backend URL**: http://localhost:3000/ (configurable via .env)
- **Minio Storage URL**: http://localhost:9000/
- Authentication: JWT Bearer tokens injected via Dio interceptor

## 🚀 Key Features
1. User authentication (login/signup)
2. Browse cars by brand and category
3. Search functionality with history
4. Car details view
5. Map integration for location viewing
6. Profile management
7. Add new car listings
8. Dark/Light theme support
9. Network status monitoring
10. File upload progress tracking

## 📦 Dependencies (pubspec.yaml)
- **Core**: flutter_riverpod, go_router, dio, equatable
- **UI**: material_ui, flutter_screenutil, carousel_slider
- **Network**: cached_network_image, connectivity_plus
- **Maps**: google_maps_flutter, geolocator
- **Storage**: shared_preferences, flutter_dotenv
- **Image**: image_picker, flutter_svg, cached_network_image
- **Utilities**: fpdart (functional programming), crypto, mime

## 🔐 Security & Auth
- JWT token handling via Dio interceptor
- Automatic logout on 401 responses
- Token stored in SharedPreferences
- Network status awareness with offline handling

## 📱 Platforms Supported
- Android (Material 3)
- iOS (Cupertino)
- Web (HTML5 Canvas)

## ⚠️ Known Issues
- `getAuthedUser()` method in AuthRepo is not implemented (throws UnimplementedError)
- Some TextEditingController initializations use `.new()` instead of proper constructors
- Logout endpoint API implementation commented out
- Some TODO items remain (getCarsBySlug, searchProducts)

## 🎨 Design System
- Primary accent color: Yellow/Gold (#FFB9BCBB for light theme)
- Dark theme default: #242A32 background
- Light theme default: #F9F9F9 background
- Material 3 components throughout

## 🔧 Development Notes
- Uses singleton pattern for Appconfig
- Riverpod with auto-dispose for background providers
- Custom error handling with ErrorModel wrapper
- Afghanistan province list hardcoded in AppConfig