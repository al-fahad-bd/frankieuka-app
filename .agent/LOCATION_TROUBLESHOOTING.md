# Location Not Working - Troubleshooting Guide

## Issue
Location is showing "San Francisco" instead of actual device location.

## Fixes Applied

### 1. ✅ Added Location Permissions

**File:** `android/app/src/main/AndroidManifest.xml`

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### 2. ✅ Added Tap-to-Refresh

**File:** `lib/app/modules/client/home/views/home_view.dart`

```dart
GestureDetector(
  onTap: () {
    // Tap location to refresh
    controller.refreshLocation();
  },
  child: Obx(() => Row(...))
)
```

## Steps to Test

### 1. **Rebuild the App**
The AndroidManifest.xml changes require a full rebuild:

```bash
flutter clean
flutter pub get
flutter run
```

### 2. **Grant Location Permission**
When the app starts:
1. App will request location permission
2. Tap "Allow" or "While using the app"
3. Location should update automatically

### 3. **Manual Refresh**
If location doesn't update:
1. Tap on the location text in the AppBar
2. This will trigger `refreshLocation()`
3. Watch for loading spinner

### 4. **Check Console Logs**
Look for these debug messages:

**Success:**
```
📍 Fetching current location...
✅ Position: 23.8103, 90.4125
✅ Current location: Dhaka
📍 Full address: Gulshan Avenue, Dhaka, Bangladesh
```

**Permission Denied:**
```
📍 Fetching current location...
❌ Location permission denied
```

**Location Services Off:**
```
📍 Fetching current location...
❌ Location services are disabled
```

## Common Issues & Solutions

### Issue 1: Still Shows "San Francisco"

**Possible Causes:**
1. App not rebuilt after AndroidManifest changes
2. Location permission not granted
3. Location services disabled on device

**Solutions:**
```bash
# Full clean rebuild
flutter clean
flutter pub get
flutter run
```

### Issue 2: Shows "Getting location..."

**Possible Causes:**
1. GPS signal weak/unavailable
2. Network issue (reverse geocoding needs internet)
3. Permission dialog not answered

**Solutions:**
1. Go outside for better GPS signal
2. Check internet connection
3. Check app permissions in device settings

### Issue 3: Shows "Location permission denied"

**Possible Causes:**
1. User denied permission
2. Permission permanently denied

**Solutions:**
1. Tap location text to request again
2. Go to device Settings → Apps → Frankieuka → Permissions → Location → Allow

### Issue 4: Shows "Location services disabled"

**Possible Causes:**
1. GPS/Location turned off in device settings

**Solutions:**
1. Enable Location in device quick settings
2. Settings → Location → Turn ON

## Testing on Emulator

If testing on Android Emulator:

1. **Set Mock Location:**
   - Open emulator extended controls (...)
   - Go to Location tab
   - Enter coordinates or search for a city
   - Click "Send"

2. **Enable Location:**
   - Swipe down from top
   - Enable Location services

## Expected Behavior

### On First Launch
```
Your location
📍 Getting location... ⟳
```
↓ (After permission granted)
```
Your location
📍 [Your City Name]
```

### On Tap
```
Your location
📍 [Your City] ⟳
```
↓ (After refresh)
```
Your location
📍 [Updated City]
```

## Debug Checklist

- [ ] AndroidManifest.xml has location permissions
- [ ] App rebuilt after manifest changes (`flutter clean`)
- [ ] Location permission granted in app
- [ ] Location services enabled on device
- [ ] Internet connection available
- [ ] GPS signal available (not indoors)
- [ ] Console shows location fetch logs
- [ ] Tap location text triggers refresh

## Quick Test Commands

```bash
# 1. Clean and rebuild
flutter clean
flutter pub get

# 2. Run with verbose logging
flutter run -v

# 3. Check if permissions are in APK
flutter build apk
# Then check AndroidManifest in build/app/outputs
```

## Fallback Behavior

If location cannot be fetched, the app will:
1. Show "San Francisco" as fallback
2. Log error to console
3. Allow manual refresh by tapping

## Next Steps

1. **Rebuild the app** with `flutter clean && flutter run`
2. **Grant permission** when prompted
3. **Tap location** if it doesn't update
4. **Check console** for error messages
5. **Enable GPS** if disabled

## Production Recommendations

1. **Add Permission Rationale:**
   ```dart
   // Show dialog explaining why location is needed
   showDialog(
     context: context,
     builder: (context) => AlertDialog(
       title: Text('Location Permission'),
       content: Text('We need your location to show nearby beauty professionals'),
       actions: [
         TextButton(
           onPressed: () => requestPermission(),
           child: Text('Allow'),
         ),
       ],
     ),
   );
   ```

2. **Add Settings Button:**
   ```dart
   // If permission denied, show button to open settings
   ElevatedButton(
     onPressed: () => Geolocator.openLocationSettings(),
     child: Text('Open Settings'),
   )
   ```

3. **Cache Last Location:**
   ```dart
   // Save last known location
   final prefs = await SharedPreferences.getInstance();
   await prefs.setString('last_location', location);
   ```

## Files Modified

1. ✅ `android/app/src/main/AndroidManifest.xml` - Added permissions
2. ✅ `lib/app/modules/client/home/views/home_view.dart` - Added tap-to-refresh
3. ✅ `lib/app/modules/client/home/controllers/home_controller.dart` - Location logic
4. ✅ `pubspec.yaml` - Added geolocator package

## Important Notes

⚠️ **Must rebuild after AndroidManifest changes**  
⚠️ **Emulator needs mock location**  
⚠️ **Reverse geocoding needs internet**  
⚠️ **GPS works better outdoors**  

## Contact for Help

If still not working, provide:
1. Console logs
2. Device type (emulator/physical)
3. Android version
4. Permission status
5. Location services status
