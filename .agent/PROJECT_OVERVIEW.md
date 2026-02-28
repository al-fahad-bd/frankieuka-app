# Frankieuka Project Overview

## Project Information

**Project Name:** Frankieuka (Lavishly)  
**Description:** A Flutter-based beauty services marketplace application  
**Tagline:** "Beauty. Delivered. Anytime, Anywhere."  
**Version:** 1.0.0+1  
**Flutter SDK:** ^3.9.2  

---

## Application Purpose

Frankieuka (branded as "Lavishly") is a dual-sided marketplace platform connecting beauty service clients with professional beauty service providers. The app enables:

- **Clients** to discover, book, and pay for beauty services at their location
- **Professionals** to manage their services, bookings, and earnings
- Real-time location-based service discovery
- Secure payment processing
- AI-powered chatbot assistance
- In-app messaging between clients and professionals

---

## Architecture & Design Patterns

### Architecture Pattern
- **GetX MVC Pattern** - The app follows a clean MVC architecture using GetX for state management
- **Modular Structure** - Features are organized into self-contained modules

### Project Structure
```
lib/
├── app/
│   ├── data/           # Data models
│   ├── modules/        # Feature modules
│   ├── routes/         # Navigation routes
│   └── shared_widgets/ # Reusable UI components
├── core/
│   ├── constants/      # App constants (colors, icons, images)
│   ├── services/       # API and storage services
│   ├── theme/          # App theming
│   ├── urls/           # API endpoints
│   └── utils/          # Utility functions
└── main.dart           # App entry point
```

---

## Key Technologies & Dependencies

### State Management & Navigation
- **get: ^4.7.3** - State management, dependency injection, and routing
- **get_storage: ^2.1.1** - Local storage for app preferences

### UI & Design
- **flutter_screenutil: ^5.9.3** - Responsive UI sizing
- **pin_code_fields: ^8.0.1** - OTP input fields
- **dotted_border: ^3.1.0** - Decorative borders
- **flutter_rating_bar: ^4.0.1** - Rating display and input
- **hexagon: ^0.2.0** - Hexagonal avatar shapes

### Networking & API
- **dio: ^5.9.0** - HTTP client for API calls
- **flutter_secure_storage: ^9.2.4** - Secure token storage

### Maps & Location
- **google_maps_flutter: ^2.14.0** - Google Maps integration
- **flutter_map: ^8.2.2** - Alternative map implementation
- **flutter_map_tile_caching: ^10.1.1** - Map tile caching
- **geocoding: ^4.0.0** - Address to coordinates conversion

### Media & Files
- **image_picker: ^1.2.1** - Image selection from gallery/camera
- **file_picker: ^10.3.7** - File selection

### Utilities
- **intl: ^0.20.2** - Internationalization and date formatting

---

## User Roles

### 1. Client
**Features:**
- Browse beauty services by category
- Search for nearby professionals
- View professional profiles and ratings
- Book services with date/time selection
- Make secure payments
- Chat with professionals
- Track booking status
- Leave reviews and ratings
- Manage profile and preferences

### 2. Professional
**Features:**
- Create and manage service listings
- Set availability and pricing
- Accept/reject booking requests
- Track earnings and statistics
- View booking calendar
- Chat with clients
- Manage profile and portfolio
- Receive notifications for new bookings

---

## Application Flow

### Authentication Flow
1. **Splash Screen** → Initial app loading
2. **Onboarding** → 4-screen introduction (first-time users)
3. **Sign In / Sign Up** → Email/password authentication
4. **Email Verification** → OTP verification
5. **Profile Setup** → User details, location, and role selection
6. **Enable Location** → Location permissions
7. **Payment Method** → Payment setup (optional)
8. **Main App** → Role-based home screen

### Client Flow
```
Home → Browse Categories → Artist Details → Booking → Payment → Confirmation
  ↓
Near By → Map View → Select Artist → Booking
  ↓
Bookings → View Status → Chat with Professional
  ↓
Profile → Edit Profile → Settings
```

### Professional Flow
```
Home Screen → View Statistics → Pending Bookings → Accept/Reject
  ↓
Services → Add/Edit Services → Set Pricing
  ↓
Bookings → View Calendar → Manage Appointments
  ↓
Earnings → View Revenue → Transaction History
  ↓
Profile → Portfolio → Settings
```

---

## API Integration

### Base URL
```
https://api.thelavishly.com/api/v1
```

### Authentication Endpoints
- `POST /users/register` - User registration
- `POST /auth/login` - User login
- `POST /otp/verify` - OTP verification

### Service Endpoints
- `GET /services` - Fetch available services

### Token Management
- JWT-based authentication
- Tokens stored securely using `flutter_secure_storage`
- Automatic token injection via Dio interceptors
- Token expiration validation
- Auto-logout on 401 responses

### API Service Features
- Centralized API service (Singleton pattern)
- Request/response interceptors
- Automatic token refresh
- Error handling with custom exceptions
- Debug logging in development mode
- Network timeout handling (30 seconds)

---

## Screen Modules

### Authentication Module
- **Splash** - App initialization
- **Onboarding** - Feature introduction
- **Sign In** - Email/password login with social options
- **Sign Up** - New user registration
- **Email Verification** - OTP input
- **Forgot Password** - Password recovery
- **Profile Setup** - Initial profile configuration

### Client Module
- **Home** - Service categories, featured professionals
- **Category** - Browse by service type
- **Near By** - Map view of nearby professionals
- **Artist Details** - Professional profile, services, reviews
- **Filter** - Search filters (location, price, rating)
- **Booking Invoice** - Booking summary and payment
- **Payment** - Payment method selection
- **Profile** - User profile management
- **Edit Profile** - Update user information
- **Friend List** - Social connections
- **Chatbot** - AI assistant
- **Chat with Prof** - Direct messaging

### Professional Module
- **Home Screen** - Dashboard with statistics
- **Service** - Service management
- **Booking Info** - Booking details and management
- **Earning Screen** - Revenue tracking
- **Profile Pro** - Professional profile
- **Setting Pro** - Professional settings

### Shared Modules
- **Parent Screen** - Bottom navigation container
- **Notification** - Push notifications
- **Enable Location** - Location permissions
- **Add Payment Method** - Payment setup

---

## Design System

### Color Palette
```dart
Primary Color:     #CCA76A (Gold)
Background:        #000C2B (Dark Blue)
Surface:           #1F3265 (Blue)
Input Text:        #8E98FF (Light Purple)
Text White:        #E2E2E3
Paragraph:         #717182 (Gray)
Subtitle:          #C4C4C7
Error:             #FF0004 (Red)
```

### Gradients
- **Gradient 1:** `#3E64CB → #1F3265`
- **Border Gradient:** `#323446 → #7B80AC`

### Typography
- **Font Family:** Urbanist (Variable Weight)
- **Heading Large:** 30sp, Weight 600
- **Heading Medium:** 26sp, Weight 600
- **Heading Small:** 24sp, Weight 600
- **Title Large:** 22sp, Weight 700
- **Title Medium:** 20sp, Weight 700
- **Title Small:** 18sp, Weight 500
- **Body Large:** 16sp, Weight 500
- **Body Medium:** 14sp, Weight 400
- **Body Small:** 12sp, Weight 400

### UI Components
- **Responsive Design:** Using ScreenUtil (360x690 base)
- **Custom Buttons:** Primary button with gradient support
- **Text Fields:** Styled input fields with icons
- **Dropdowns:** Custom styled dropdown menus
- **Gradient Icons:** Circular icons with gradient borders
- **Hexagon Avatars:** Unique hexagonal profile pictures
- **Artist Cards:** Professional listing cards
- **Service Cards:** Service display cards
- **Rating Bars:** Star rating displays

---

## Navigation Structure

### Routes (GetX)
```dart
Routes.SPLASH              → /splash
Routes.ONBOARDING          → /onboarding
Routes.SIGN_IN             → /sign-in
Routes.SIGN_UP             → /sign-up
Routes.EMAIL_VERIFICATION  → /email-verification
Routes.PROFILE_SETUP       → /profile-setup
Routes.FORGOT_PASSWORD     → /forgot-password
Routes.ENABLE_LOCATION     → /enable-location
Routes.PAYMENT_METHOD      → /payment-method

// Client Routes
Routes.HOME                → /home
Routes.PARENT_SCREEN       → /parent-screen (Bottom Nav)
Routes.CATEGORY            → /category
Routes.NEAR_BY             → /near-by
Routes.ARTIST_DETAILS      → /artist-details
Routes.FILTER              → /filter
Routes.CHATBOT             → /chatbot
Routes.CHAT_WITH_PROF      → /chat-with-prof
Routes.BOOKING_INVOICE     → /booking-invoice
Routes.PAYMENT             → /payment
Routes.PROFILE             → /profile
Routes.EDIT_PROFILE        → /edit-profile
Routes.FRIEND_LIST         → /friend-list
Routes.NOTIFICATION        → /notification

// Professional Routes
Routes.HOME_SCREEN         → /home-screen
Routes.SERVICE             → /service
Routes.BOOKING_INFO        → /booking-info
Routes.EARNING_SCREEN      → /earning-screen
Routes.PROFILE_PRO         → /profile-pro
Routes.SETTINGPRO          → /settingpro
```

---

## Data Models

### Artist Model
```dart
class Artist {
  final String id;
  final String name;
  final String location;
  final LatLng position;
  final String? imageUrl;
}
```

### Top Category Item
```dart
class TopCategoryItem {
  final String icon;
  final String title;
  final Color color;
}
```

---

## Assets Structure

### Icons (57 files)
- Authentication icons (email, password, social login)
- Navigation icons (home, booking, profile, etc.)
- Service category icons (haircut, makeup, nail, etc.)
- UI icons (notification, filter, location, etc.)
- Payment icons (cards, PayPal, etc.)

### Images (23 files)
- Onboarding images (4 screens)
- Profile images
- Service category images
- Payment provider logos
- Decorative elements (helix, eclipse)

### Fonts
- **Urbanist** - Variable weight font

---

## Storage & Persistence

### Secure Storage
- Authentication tokens (JWT)
- User credentials (if "Remember Me" enabled)

### Local Storage (GetStorage)
- Onboarding completion status
- User preferences
- App settings
- Cache data

---

## Key Features Implementation

### 1. Location Services
- Real-time location tracking
- Geocoding (address to coordinates)
- Reverse geocoding (coordinates to address)
- Map integration with markers
- Nearby professional discovery

### 2. Image Handling
- Profile picture upload
- Service portfolio images
- Image picker from gallery/camera
- Image compression and optimization

### 3. Form Validation
- Email validation
- Password strength validation
- Phone number validation
- Required field validation
- Custom validators in `utils/validators.dart`

### 4. Payment Integration
- Multiple payment methods
- Stripe integration
- Card management
- Payment history

### 5. Real-time Features
- Booking status updates
- Chat messaging
- Notification system

---

## Security Features

1. **Secure Token Storage** - Using flutter_secure_storage
2. **JWT Validation** - Token expiration checking
3. **API Interceptors** - Automatic token injection
4. **HTTPS Communication** - All API calls over HTTPS
5. **Input Validation** - Form validation on all inputs
6. **Auto Logout** - On token expiration or 401 errors

---

## Development Setup

### Prerequisites
- Flutter SDK 3.9.2 or higher
- Dart SDK
- Android Studio / VS Code
- Android SDK / Xcode (for iOS)

### Installation
```bash
# Clone repository
git clone <repository-url>

# Install dependencies
flutter pub get

# Run app
flutter run
```

### Build Commands
```bash
# Debug build
flutter run

# Release build (Android)
flutter build apk --release

# Release build (iOS)
flutter build ios --release
```

---

## Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ Linux
- ✅ macOS

---

## Bottom Navigation (Client)

**Tabs:**
1. Home - Browse services
2. Bookings - View appointments
3. AI Chat - Chatbot (center FAB)
4. Near By - Map view
5. Profile - User settings

**Icons:** Custom PNG assets with gradient styling

---

## Bottom Navigation (Professional)

**Tabs:**
1. Home - Dashboard
2. Bookings - Manage appointments
3. Services - Service management (center FAB)
4. Earnings - Revenue tracking
5. Settings - Professional settings

---

## Error Handling

### API Exceptions
- Network errors
- Timeout errors
- Server errors (with status codes)
- Validation errors
- Custom error messages

### User Feedback
- Snackbar notifications
- Loading indicators
- Error dialogs
- Success confirmations

---

## State Management Pattern

### GetX Controllers
Each module has its own controller:
- Reactive state variables (`.obs`)
- Business logic separation
- Lifecycle management (`onInit`, `onClose`)
- Dependency injection via bindings

### Example Controller Structure
```dart
class SignInController extends GetxController {
  // Observables
  final isLoading = false.obs;
  
  // Controllers
  late TextEditingController emailController;
  
  // Methods
  Future<void> signIn() async { }
  
  @override
  void onInit() { }
  
  @override
  void onClose() { }
}
```

---

## Shared Widgets

1. **Artist Card** - Professional listing display
2. **Service Card** - Service item display
3. **User Card** - User profile card
4. **Custom Alert Dialog** - Styled dialogs
5. **Logout Alert Dialog** - Confirmation dialog
6. **Add Service Dialog** - Service creation modal
7. **Custom Search Bar** - Search input
8. **Hexagon Avatar** - Unique profile pictures
9. **Bottom Nav** - Navigation bar
10. **Gradient Circular Icon** - Icon with gradient border

---

## Testing

### Test Structure
```
test/
└── widget_test.dart
```

Currently includes basic widget tests. Recommended to add:
- Unit tests for controllers
- Widget tests for UI components
- Integration tests for user flows
- API mock tests

---

## Future Enhancements (Potential)

1. **Social Features**
   - Friend referrals
   - Social sharing
   - Reviews and ratings expansion

2. **Advanced Booking**
   - Recurring appointments
   - Group bookings
   - Waitlist management

3. **Analytics**
   - User behavior tracking
   - Professional performance metrics
   - Revenue analytics

4. **Notifications**
   - Push notifications
   - Email notifications
   - SMS reminders

5. **Multi-language Support**
   - Using intl package
   - Localization files

---

## Known Considerations

1. **API Base URL** - Currently pointing to production (`api.thelavishly.com`)
2. **Google Maps API Key** - Required for map functionality
3. **Payment Gateway** - Stripe integration needs configuration
4. **Social Login** - Google, Facebook, Apple sign-in needs setup
5. **Push Notifications** - Firebase setup required

---

## Code Quality

### Linting
- Using `flutter_lints: ^5.0.0`
- Analysis options configured in `analysis_options.yaml`

### Best Practices
- Responsive design with ScreenUtil
- Separation of concerns (MVC)
- Reusable components
- Consistent naming conventions
- Code documentation

---

## Contact & Support

**API Base:** https://api.thelavishly.com/api/v1  
**App Name:** Lavishly  
**Package Name:** frankieuka  

---

## Summary

Frankieuka is a well-structured Flutter application for beauty service marketplace with:
- Clean architecture using GetX
- Dual-role support (Client & Professional)
- Location-based service discovery
- Secure authentication and payments
- Real-time chat and notifications
- Professional UI with custom design system
- Comprehensive API integration
- Multi-platform support

The app is production-ready with proper error handling, state management, and user experience considerations.
