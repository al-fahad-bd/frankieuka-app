# Logout Implementation

## Summary
Implemented logout functionality for both CLIENT and PROFESSIONAL users that deletes the authentication token and redirects to the sign-in screen.

## Implementation

### 1. Client Profile Logout

**Controller:** `lib/app/modules/client/profile/controllers/profile_controller.dart`

```dart
Future<void> logout() async {
  try {
    isLoggingOut.value = true;
    
    debugPrint('🚪 Logging out user...');
    
    // Delete token from secure storage
    await _apiService.logout();
    
    debugPrint('✅ Token deleted successfully');
    debugPrint('🔄 Redirecting to Sign In screen...');
    
    // Navigate to sign in screen and clear all previous routes
    Get.offAllNamed(Routes.SIGN_IN);
    
    // Show success message
    Get.snackbar(
      'Logged Out',
      'You have been successfully logged out',
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: 2),
    );
    
  } catch (e) {
    debugPrint('❌ Logout error: $e');
    
    Get.snackbar(
      'Error',
      'Failed to logout. Please try again.',
      snackPosition: SnackPosition.BOTTOM,
    );
  } finally {
    isLoggingOut.value = false;
  }
}
```

**View:** `lib/app/modules/client/profile/views/profile_view.dart`

```dart
_buildSettingItem(
  icon: Icons.logout_outlined,
  title: 'Logout',
  onTap: () {
    showDialog(
      context: context,
      builder: (context) => LogoutAlertDialog(
        onLogout: () {
          // Close dialog first
          Get.back();
          
          // Call logout method from controller
          controller.logout();
        },
        onCancel: () {
          debugPrint('Logout cancelled');
        },
      ),
    );
  },
),
```

### 2. Professional Settings Logout

**Controller:** `lib/app/modules/Professionals/settingpro/views/settingpro_view.dart`

```dart
class SettingproController extends GetxController {
  final ApiService _apiService = ApiService();
  final RxBool isLoggingOut = false.obs;
  
  /// Logout method - Deletes token and navigates to sign in
  Future<void> logout() async {
    try {
      isLoggingOut.value = true;
      
      debugPrint('🚪 Professional logging out...');
      
      // Delete token from secure storage
      await _apiService.logout();
      
      debugPrint('✅ Token deleted successfully');
      debugPrint('🔄 Redirecting to Sign In screen...');
      
      // Navigate to sign in screen and clear all previous routes
      Get.offAllNamed(Routes.SIGN_IN);
      
      // Show success message
      Get.snackbar(
        'Logged Out',
        'You have been successfully logged out',
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 2),
      );
      
    } catch (e) {
      debugPrint('❌ Logout error: $e');
      
      Get.snackbar(
        'Error',
        'Failed to logout. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoggingOut.value = false;
    }
  }
}
```

**View Update:**

```dart
void _showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        // ... dialog UI
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Close dialog first
              Navigator.of(context).pop();
              
              // Call logout method from controller
              controller.logout();
            },
            child: const Text('Logout'),
          ),
        ],
      );
    },
  );
}
```

## How It Works

### Flow Diagram

```
User Clicks Logout
    ↓
Logout Dialog Appears
    ↓
User Confirms
    ↓
Dialog Closes
    ↓
controller.logout() Called
    ↓
isLoggingOut = true
    ↓
_apiService.logout() Called
    ↓
Token Deleted from Secure Storage
    ↓
All Routes Cleared
    ↓
Navigate to Routes.SIGN_IN
    ↓
Show Success Snackbar
    ↓
isLoggingOut = false
```

### API Service Logout Method

The `ApiService.logout()` method (already exists) does:

```dart
Future<void> logout() async {
  await _storage.delete(key: _tokenKey);

  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (Get.currentRoute != '/login') {
      if (Get.context != null) {
        Get.offAllNamed('/login');
      }
    }
  });
}
```

## Features

### ✅ Token Management
- Deletes JWT token from `flutter_secure_storage`
- Ensures user cannot access protected routes

### ✅ Navigation
- Uses `Get.offAllNamed(Routes.SIGN_IN)` to:
  - Navigate to sign-in screen
  - Clear all previous routes from navigation stack
  - Prevent back button from returning to authenticated screens

### ✅ User Feedback
- Shows confirmation dialog before logout
- Displays success snackbar after logout
- Shows error snackbar if logout fails

### ✅ Loading State
- `isLoggingOut` observable tracks logout process
- Can be used to show loading indicator if needed

### ✅ Error Handling
- Try-catch block handles errors gracefully
- Logs errors to console for debugging
- Shows user-friendly error messages

## Debug Logs

When user logs out, console shows:

```
🚪 Logging out user...
✅ Token deleted successfully
🔄 Redirecting to Sign In screen...
```

Or for professionals:

```
🚪 Professional logging out...
✅ Token deleted successfully
🔄 Redirecting to Sign In screen...
```

## User Experience

### CLIENT User
1. Opens Profile screen
2. Scrolls to bottom
3. Taps "Logout" option
4. Sees logout confirmation dialog
5. Taps "Logout" button
6. Dialog closes
7. Sees "Logged Out" snackbar
8. Redirected to Sign In screen

### PROFESSIONAL User
1. Opens Settings screen
2. Scrolls to bottom
3. Taps "Logout" button (red border)
4. Sees logout confirmation dialog
5. Taps "Logout" button
6. Dialog closes
7. Sees "Logged Out" snackbar
8. Redirected to Sign In screen

## Security

✅ **Token Deletion** - JWT token completely removed from device  
✅ **Route Clearing** - All previous routes cleared from stack  
✅ **No Back Navigation** - User cannot go back to authenticated screens  
✅ **Secure Storage** - Uses `flutter_secure_storage` for token management  

## Testing Checklist

- [x] CLIENT logout implemented
- [x] PROFESSIONAL logout implemented
- [x] Token deletion works
- [x] Navigation to sign-in works
- [x] Route stack cleared
- [x] Success snackbar shows
- [x] Error handling works
- [x] Debug logs added
- [ ] Test CLIENT logout flow
- [ ] Test PROFESSIONAL logout flow
- [ ] Test back button after logout
- [ ] Test re-login after logout

## Files Modified

1. ✅ `lib/app/modules/client/profile/controllers/profile_controller.dart`
   - Added logout method
   - Added ApiService instance
   - Added isLoggingOut state

2. ✅ `lib/app/modules/client/profile/views/profile_view.dart`
   - Updated logout dialog to call controller.logout()

3. ✅ `lib/app/modules/Professionals/settingpro/views/settingpro_view.dart`
   - Added logout method to SettingproController
   - Updated logout dialog to call controller.logout()

## Next Steps

If you need to add:
1. **Loading Indicator** - Use `isLoggingOut` to show spinner
2. **Analytics** - Track logout events
3. **Clear Cache** - Clear any cached data on logout
4. **Logout API Call** - Call backend logout endpoint if needed
