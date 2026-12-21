# CarCentric Product Context

## 📋 Product Description
CarCentric is a vehicle rental marketplace application that enables users to browse, search, and interact with available cars for rental. The app connects car renters with vehicle listings and provides functionality for managing rental operations.

## 👥 Target Users
- **Car Renters**: Individuals browsing and renting vehicles
- **Admin/Operators**: Managing car inventory and adding new listings

## 🎯 Core Use Cases

### 1. User Onboarding & Authentication
**Flow**: Splash → Login/Signup
- **SplashPage**: Shows app branding, checks stored auth tokens
- **LoginPage**: Tab-based interface with Login | Forget Password | Signup
  - LoginSheetWidget: Authenticate existing users (username + password)
  - SignupPage: Register new users
  - ForgetPasswordSheetWidget: Password recovery

### 2. Vehicle Browsing
**Flow**: Home → Browse Cars by Brand/Category
- **HomePage**: Main browsing screen
  - Top search bar for quick queries
  - Horizontal scrollable car brands (Chip widget)
  - Recently added cars carousel
  - Pull-to-refresh for content reloading

### 3. Search Functionality
**Flow**: Home → SearchPage
- Category chips (All, Cars, Trucks, etc.)
- Search history integration
- Location-based filtering with Afghanistan map
- Search results with car details

### 4. Car Details View
**Features per car listing**:
- Brand badge
- Model information
- Price range / availability
- Image gallery
- Full details view
- Map location indicator

### 5. Map Integration
**Purpose**: Visual location representation
- Afghanistan border coordinates (hardcoded polygon)
- Point-in-polygon validation for location detection
- Location-based filtering capabilities

### 6. Profile Management
**Features**:
- User authentication status display
- Profile information viewing/editing
- Search history management
- Theme preferences persistence

### 7. Car Inventory Management
**For admin users**:
- Add new car listings
- Upload car images with progress tracking
- Set car specifications (model, year, price)
- Associate with locations in Afghanistan

## 🔄 Key User Flows

### Authentication Flow
```
Splash Page
    ↓
Check Local Storage (token + user)
    ├─ Has Auth → Navigate to HomePage
    └─ No Auth → Navigate to LoginPage
        ↓
    Login/Signup Form
        ↓
Submit Credentials
    ↓
Success → Store Token/User → HomePage
    ↓ (Fail)
Error Message
```

### Browsing Flow
```
HomePage
    ├─ Click Car Brand → Filter by Brand
    └─ Click "Recently Added" → See Carousel
        ↓
    Click Car Card → CarListingWidget
        ↓
    View Details → Navigate to CarDetailPage (if exists)
```

### Search Flow
```
Click Search Icon
    ↓
SearchPage opens with Category Chips
    ↓
User enters query / selects category
    ↓
Filter by location (optional)
    ↓
View Results List
    ↓
Click Result → Details View
```

## 🧭 Navigation Structure

### Bottom Navigation (4 tabs)
| Index | Icon | Purpose |
|-------|------|---------|
| 0 | `Icons.home_outlined` | Home / Browse |
| 1 | `Icons.search_outlined` | Search |
| 2 | `Icons.map_outlined` | Map / Locations |
| 3 | `Icons.person_outlined` | Profile |

### Route Paths
- `/splashpage`: Splash screen (entry point)
- `/home`: Home page with car listings
- `/login`: Login/signup flow
- `/search`: Search functionality
- `/map`: Map view
- `/profile`: User profile

## 🎨 UI/UX Principles

### Theme System
- **Dark Theme (Default)**: Background #242A32, Accent #FFB9BCBB
- **Light Theme**: Background #F9F9F9, Accent #B9BCBB
- Material 3 typography via `textTheme` from Material UI

### State Management Patterns Used
1. **BlocBuilder**: Stateful Bloc consumers for UI state
2. **BlocProvider**: State management via Bloc pattern
3. **Sliver-based scrolling**: CustomScrollView for app-wide scrollbars
4. **ValueNotifier**: For selecting brands/filter state
5. **PageController**: For carousel/slider components

### Component Reuse
- `CarListingWidget`: Standardized car card display
- `CategoryChipWidget`: Filter chips with selection state
- `HomePageAppbarWidget`: Reusable app bar component
- `SplashDotsLoaderWidget`: Loading indicator

## ⚙️ Business Rules (Known)

1. **Password Limit**: Max 25 characters
2. **Username Limit**: Max 10 characters
3. **Province Selection**: Afghanistan provinces available for location filtering
4. **Year Range**: Cars from 1990-2026 (configurable via Appconfig)
5. **Language Support**: Persian (fa), Pashto (ps), English (en) - defaults to fa

## 📊 Data Requirements

### Entity Relationships
```
User (1) — (N) SearchHistory
Car (N) — (1) Brand
Car (1) — (1) Category
Car (1) — (0..1) Image(s)
Car (1) — (0..1) Location
```

### Required Data Models
- **User**: id, username, password, role (parent/child)
- **Car**: id, brand, model, year, price, images, status
- **Brand**: name, slug
- **Category**: name, slug
- **Address**: lat, lng, province, city
- **SearchHistory**: query, timestamp

## 🚧 Future Enhancements (Not Yet Implemented)
1. Multi-language localization files
2. Push notifications for new car listings
3. Chat/messaging with car owners
4. Payment integration
5. Booking calendar system
6. User reviews and ratings
7. Favorite/Saved cars feature
8. Filter combinations (price range, year range, etc.)