# Role-Based Navigation Implementation

## Summary
Implemented JWT token role checking to navigate users to appropriate screens based on their role (CLIENT or PROFESSIONAL).

## Changes Made

### 1. API Service Enhancement
**File:** `lib/core/services/api_services/api_service.dart`

Added new method `decodeTokenRole()` to extract user role from JWT token:

```dart
String? decodeTokenRole(String token) {
  try {
    final parts = token.split('.');
    if (parts.length != 3) return null;

    final payload = json.decode(
      utf8.decode(
        base64Url.decode(base64Url.normalize(parts[1])),
      ),
    );

    // Extract role from token payload
    final role = payload['role'] as String?;
    debugPrint('🔐 Decoded Token Role: $role');
    return role;
  } catch (e) {
    debugPrint('❌ Error decoding token role: $e');
    return null;
  }
}
```

### 2. Sign In Controller Update
**File:** `lib/app/modules/auth/sign_in/controllers/sign_in_controller.dart`

Updated the `signIn()` method to:
- Decode the JWT token after successful login
- Extract the user role from token payload
- Navigate based on role:
  - **CLIENT** → `Routes.PARENT_SCREEN` (Client Home with bottom navigation)
  - **PROFESSIONAL** → `Routes.HOME_SCREEN` (Professional Dashboard)
  - **Unknown/Missing Role** → Default to `Routes.PARENT_SCREEN`

**Navigation Logic:**
```dart
// Decode token to get user role
final userRole = _apiService.decodeTokenRole(token);

// Navigate based on role
if(userRole != null){
  if(userRole.toUpperCase() == 'CLIENT'){
    Get.offAllNamed(Routes.PARENT_SCREEN);
  } else if(userRole.toUpperCase() == 'PROFESSIONAL'){
    Get.offAllNamed(Routes.HOME_SCREEN);
  } else {
    Get.offAllNamed(Routes.PARENT_SCREEN);
  }
}
```

### 3. Splash Controller Update
**File:** `lib/app/modules/splash/controllers/splash_controller.dart`

Updated the `checkLoginStatus()` method to:
- Check for valid token on app startup
- Decode token role if valid
- Navigate to appropriate screen based on role
- Navigate to Sign In if role is missing or invalid

**Auto-Login Logic:**
```dart
final String? token = await apiService.getValidToken();

if(token != null){
  final userRole = apiService.decodeTokenRole(token);
  
  if(userRole != null){
    if(userRole.toUpperCase() == 'CLIENT'){
      Get.offAllNamed(Routes.PARENT_SCREEN);
    } else if(userRole.toUpperCase() == 'PROFESSIONAL'){
      Get.offAllNamed(Routes.HOME_SCREEN);
    } else {
      Get.offAllNamed(Routes.SIGN_IN);
    }
  } else {
    Get.offAllNamed(Routes.SIGN_IN);
  }
}
```

## How It Works

### JWT Token Structure
The JWT token contains a payload with user information including the role:
```json
{
  "userId": "123",
  "email": "user@example.com",
  "role": "CLIENT",  // or "PROFESSIONAL"
  "exp": 1234567890
}
```

### Flow Diagram

```
User Login
    ↓
API Response with JWT Token
    ↓
Save Token to Secure Storage
    ↓
Decode Token Payload
    ↓
Extract "role" field
    ↓
Check Role Value
    ├─→ "CLIENT" → Navigate to PARENT_SCREEN (lib/app/modules/client/home/views/home_view.dart)
    ├─→ "PROFESSIONAL" → Navigate to HOME_SCREEN (lib/app/modules/Professionals/homeScreen/views/home_screen_view.dart)
    └─→ Unknown/Missing → Navigate to PARENT_SCREEN (default)
```

### App Startup Flow

```
App Starts
    ↓
Splash Screen
    ↓
Check Onboarding Status
    ├─→ Not Seen → Show Onboarding
    └─→ Already Seen
            ↓
        Check Token Validity
            ├─→ Invalid/Missing → Sign In Screen
            └─→ Valid Token
                    ↓
                Decode Role
                    ├─→ "CLIENT" → Client Home
                    ├─→ "PROFESSIONAL" → Professional Home
                    └─→ Unknown → Sign In Screen
```

## Benefits

1. **Role-Based Access Control** - Users automatically directed to appropriate interface
2. **Secure Navigation** - Role extracted from signed JWT token
3. **Better UX** - No manual role selection needed
4. **Persistent Sessions** - Role-based navigation works on app restart
5. **Error Handling** - Graceful fallback for missing/invalid roles

## Testing Checklist

- [ ] Test CLIENT role login → Should navigate to PARENT_SCREEN
- [ ] Test PROFESSIONAL role login → Should navigate to HOME_SCREEN
- [ ] Test app restart with CLIENT token → Should auto-navigate to PARENT_SCREEN
- [ ] Test app restart with PROFESSIONAL token → Should auto-navigate to HOME_SCREEN
- [ ] Test invalid token → Should navigate to Sign In
- [ ] Test missing role in token → Should handle gracefully
- [ ] Test token expiration → Should logout and navigate to Sign In

## Debug Logs

The implementation includes debug logs for tracking:
- `🔐 Decoded Token Role: [role]` - When role is extracted
- `👤 User Role: [role]` - User role during sign in
- `🏠 Navigating to Client Home...` - CLIENT navigation
- `💼 Navigating to Professional Home...` - PROFESSIONAL navigation
- `⚠️ Unknown role...` - Unknown role warning
- `❌ Error decoding token role: [error]` - Decoding errors

## Routes Reference

- **PARENT_SCREEN** (`/parent-screen`) - Client bottom navigation container
  - Contains: Home, Bookings, AI Chat, Near By, Profile
  
- **HOME_SCREEN** (`/home-screen`) - Professional dashboard
  - Contains: Statistics, Pending Bookings, Service Management
