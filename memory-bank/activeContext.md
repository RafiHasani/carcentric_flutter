# CarCentric Active Context

## 📁 Current Focus

The CarCentric Flutter app is a **vehicle browsing and rental marketplace** application. The primary focus areas are:

1. **User Authentication**: Complete login/signup/forget password flows
2. **Vehicle Browsing**: Home page with car brand filtering and recently added carousel
3. **Search Functionality**: Category-based search with location filtering
4. **Profile Management**: User profile viewing and settings

## 🚧 Recent Development Status

### Implemented Features (Working)
- ✅ Splash screen with token persistence
- ✅ Login/Signup/Forget password authentication flows
- ✅ Home page with car browsing interface
- ✅ Car brand filtering with chip selection
- ✅ Recently added cars carousel
- ✅ Search page with category chips
- ✅ Location-based filtering via Afghanistan map
- ✅ Profile management UI
- ✅ Theme switching (dark/light)
- ✅ Network status monitoring

### Features with Known Issues (Partially Working)

#### 1. Authentication API Endpoint
```dart
@override
Future<void> logout(String token) async {
  await dio.post('/user/logout', data: {'token': token});
}
```
- **Status**: Backend logout endpoint is commented out
- **Impact**: Logout flow not functional

#### 2. getCarsBySlug Method
```dart
class HomePageProvider extends Notifier<HomePageProviderState> {
  Future<void> getCarBrands() async {} // TODO: Not implemented
}
```
- **Status**: `getCarBrands()` is stubbed (empty implementation)
- **Impact**: Car brands not fetched yet

## 🎯 Current Known Issues List

### Critical Issues
1. **Logout Not Triggered**: Backend logout endpoint commented out
2. **Car Brands Stubbed**: `getCarBrands()` method throws UnimplementedError
3. **getAuthedUser() Not Implemented**: Throws UnimplementedError in AuthRepo

## 🔍 Areas Under Investigation

1. Backend API endpoints for car details (getCarsBySlug, searchProducts)
2. Image upload MinIO integration status
3. Push notification implementation (FCM?)
4. Real-time inventory updates mechanism

## 📝 Recent Decisions

### Architecture Decisions
1. **Clean Architecture**: Layered structure (domain/data/presentation)
2. **Bloc**: Chose Bloc for state management
3. **Dio with Interceptors**: Custom HTTP client with built-in error handling
4. **GoRouter 18**: Declarative navigation with StatefulNavigationShell

### UI/UX Decisions
1. **Floating AppBar**: Used `SliverAppBar(floating: true)` for modern look
2. **Material 3 Design**: Native Material design tokens and color system
3. **Dark Theme Default**: Chose dark theme as default (user preference)
4. **Afghanistan-Focused**: Geospatial features scoped to Afghanistan
5. **Theme-driven colors in car details grid**: Card background uses `theme.colorScheme.primaryContainer` (mapped to AppColors.containerBackroundColor/containerBackroundColorLight in theme_data.dart); labels use `onSurfaceVariant`, values use `onSurface` for automatic light/dark adaptation

### Latest Changes (Car Details Page)
- Rebuilt GridView.builder in CarDetailsPage to show real car data (Brand, Model, Year, Type via CarType label, Price per day, Availability) instead of hardcoded "Transmission" placeholders
- Fixed grid design issues: removed conflicting `childAspectRatio: 0.1` with `mainAxisExtent`, added main/cross axis spacing, removed duplicate double padding, dynamic `itemCount`
- Fixed "Availalbe" typo → dynamic 'Available'/'Unavailable' text
- Removed unused imports (app_colors, carousel_slider, go_router)

### Technical Decisions
1. **Singleton Appconfig**: Central configuration management
2. **SharedPreferences for Auth**: Token storage in local storage