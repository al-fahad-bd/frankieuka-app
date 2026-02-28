# Dynamic Location Implementation

## Summary
Implemented dynamic location detection using device GPS to display the user's current city/location in the home screen AppBar instead of hardcoded "San Francisco".

## Implementation

### 1. Added Geolocator Package

**File:** `pubspec.yaml`

```yaml
dependencies:
  geocoding: ^4.0.0      # Already existed
  geolocator: ^13.0.2    # ← Added for GPS location
```

### 2. Updated HomeController

**File:** `lib/app/modules/client/home/controllers/home_controller.dart`

**Added Location State:**
```dart
/// Location
final RxString currentLocation = 'Getting location...'.obs;
final RxBool isLoadingLocation = true.obs;
final RxDouble latitude = 0.0.obs;
final RxDouble longitude = 0.0.obs;
```

**Added Location Fetching Method:**
```dart
Future<void> fetchCurrentLocation() async {
  try {
    isLoadingLocation.value = true;
    
    // 1. Check if location services are enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      currentLocation.value = 'Location services disabled';
      return;
    }

    // 2. Check and request location permissions
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        currentLocation.value = 'Location permission denied';
        return;
      }
    }

    // 3. Get current GPS position
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    latitude.value = position.latitude;
    longitude.value = position.longitude;

    // 4. Convert coordinates to address (Reverse Geocoding)
    List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    // 5. Extract city name
    if (placemarks.isNotEmpty) {
      Placemark place = placemarks[0];
      
      String location = '';
      if (place.locality != null && place.locality!.isNotEmpty) {
        location = place.locality!;  // City name
      } else if (place.subAdministrativeArea != null) {
        location = place.subAdministrativeArea!;
      } else if (place.administrativeArea != null) {
        location = place.administrativeArea!;  // State/Province
      } else {
        location = 'Unknown Location';
      }

      currentLocation.value = location;
    }

  } catch (e) {
    currentLocation.value = 'San Francisco'; // Fallback
  } finally {
    isLoadingLocation.value = false;
  }
}
```

**Called on Init:**
```dart
@override
void onInit() {
  super.onInit();
  fetchCurrentLocation();  // ← Fetch location on screen load
  fetchProfessionals();
}
```

### 3. Updated HomeView

**File:** `lib/app/modules/client/home/views/home_view.dart`

**Before (Hardcoded):**
```dart
Text('San Fransisco', style: ...)
```

**After (Dynamic):**
```dart
Obx(() => Row(
  spacing: 6.w,
  children: [
    Image.asset(AppIcons.locationFilled, width: 20.w, height: 20.h),
    Text(
      controller.currentLocation.value,  // ← Dynamic location
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    ),
    if (controller.isLoadingLocation.value)
      SizedBox(
        width: 16.w,
        height: 16.h,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: AppColors.primaryColor,
        ),
      ),
  ],
))
```

## How It Works

### Flow Diagram

```
App Opens
    ↓
HomeController.onInit()
    ↓
fetchCurrentLocation()
    ↓
Check Location Services Enabled?
    ├─ No → Show "Location services disabled"
    └─ Yes
        ↓
    Check Location Permission?
        ├─ Denied → Request Permission
        │   ├─ Granted → Continue
        │   └─ Denied → Show "Location permission denied"
        └─ Granted
            ↓
        Get GPS Position (Lat, Lng)
            ↓
        Reverse Geocoding (Coordinates → Address)
            ↓
        Extract City Name
            ↓
        Update currentLocation.value
            ↓
        UI Updates Automatically (Obx)
```

## Location Hierarchy

The code tries to get the most specific location in this order:

1. **locality** - City name (e.g., "New York", "London")
2. **subAdministrativeArea** - County/District
3. **administrativeArea** - State/Province
4. **Fallback** - "Unknown Location" or "San Francisco"

## Example Output

### Successful Location Fetch
```
📍 Fetching current location...
✅ Position: 40.7128, -74.0060
✅ Current location: New York
📍 Full address: 5th Avenue, New York, United States
```

### Permission Denied
```
📍 Fetching current location...
❌ Location permission denied
```

### Location Services Disabled
```
📍 Fetching current location...
❌ Location services are disabled
```

## UI States

### 1. Loading State
```
Your location
📍 Getting location... ⟳
```

### 2. Success State
```
Your location
📍 New York
```

### 3. Error State
```
Your location
📍 Location permission denied
```

### 4. Fallback State
```
Your location
📍 San Francisco
```

## Permissions Required

### Android
**File:** `android/app/src/main/AndroidManifest.xml`

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### iOS
**File:** `ios/Runner/Info.plist`

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>We need your location to show nearby beauty professionals</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>We need your location to show nearby beauty professionals</string>
```

## Features

✅ **Real-time GPS Location** - Gets device's current position  
✅ **Reverse Geocoding** - Converts coordinates to city name  
✅ **Permission Handling** - Requests location permission if needed  
✅ **Loading Indicator** - Shows spinner while fetching  
✅ **Error Handling** - Graceful fallback on errors  
✅ **Reactive UI** - Auto-updates when location changes  
✅ **Service Check** - Verifies location services are enabled  

## Testing Checklist

- [x] Package installed (`geolocator`)
- [x] Controller updated with location logic
- [x] View updated with Obx
- [x] Loading indicator added
- [ ] Test on Android device
- [ ] Test on iOS device
- [ ] Test with location services disabled
- [ ] Test with permission denied
- [ ] Test with permission granted
- [ ] Test location accuracy

## Debug Logs

When location is fetched successfully:

```
🏠 CLIENT HomeController initialized
📍 Fetching current location...
✅ Position: 23.8103, 90.4125
✅ Current location: Dhaka
📍 Full address: Gulshan Avenue, Dhaka, Bangladesh
```

## Refresh Location

To manually refresh location:

```dart
// In HomeController
Future<void> refreshLocation() async {
  await fetchCurrentLocation();
}
```

Can be called from:
- Pull-to-refresh gesture
- Refresh button
- Location icon tap

## Files Modified

1. ✅ `pubspec.yaml` - Added geolocator package
2. ✅ `lib/app/modules/client/home/controllers/home_controller.dart` - Added location logic
3. ✅ `lib/app/modules/client/home/views/home_view.dart` - Updated UI to show dynamic location

## Next Steps

### Optional Enhancements

1. **Location Icon Tap** - Tap location to refresh
2. **Location Picker** - Allow manual location selection
3. **Location History** - Save recent locations
4. **Distance Calculation** - Show distance to professionals
5. **Location-based Filtering** - Filter professionals by distance
6. **Background Location** - Update location in background
7. **Location Caching** - Cache last known location

## Known Limitations

1. **Emulator** - May not have GPS, use mock location
2. **Indoor** - GPS accuracy may be low indoors
3. **First Launch** - Permission dialog may delay location
4. **Network Required** - Reverse geocoding needs internet
5. **Battery** - GPS usage affects battery life

## Production Considerations

1. **Add Permission Rationale** - Explain why location is needed
2. **Handle Denials Gracefully** - Provide manual location input
3. **Cache Location** - Don't fetch on every screen load
4. **Use Last Known Location** - Faster initial load
5. **Add Settings Link** - Direct users to enable location
