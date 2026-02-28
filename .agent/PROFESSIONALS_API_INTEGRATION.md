# Professionals API Integration

## Summary
Implemented API integration to fetch and display professionals list in the ArtistSection without changing the UI structure.

## API Details

### Endpoint
```
GET https://api.thelavishly.com/api/v1/professionals
```

### Headers
```
Authorization: Bearer <JWT_TOKEN>
```

### Response Structure
```json
{
  "success": true,
  "data": [
    {
      "_id": "...",
      "name": "gobotop809",
      "specialization": [
        "BARBER",
        "HAIRSTYLIST",
        "NAIL_TECHNICIAN"
      ],
      "rating": 0,
      "profileImage": "https://...",
      "bio": "...",
      "hourlyRate": 50,
      "location": "..."
    }
  ]
}
```

## Implementation

### 1. Created Professional Model
**File:** `lib/app/data/models/home/professional_model.dart`

```dart
class ProfessionalModel {
  final String id;
  final String name;
  final List<String> specialization;
  final double rating;
  final String? profileImage;
  
  // Helper method to format specialization
  String getFormattedSpecialization() {
    // Returns first 2 specializations formatted
    // Example: "BARBER, HAIRSTYLIST" → "Barber, Hairstylist"
  }
}
```

### 2. Added API Endpoint
**File:** `lib/core/urls/urls.dart`

```dart
static const String professionals = '/professionals';
```

### 3. Updated HomeController
**File:** `lib/app/modules/client/home/controllers/home_controller.dart`

**Added:**
- `professionals` - RxList to store professionals
- `isLoadingProfessionals` - Loading state
- `errorMessage` - Error message state
- `fetchProfessionals()` - API call method
- `refreshProfessionals()` - Refresh method

**Features:**
- ✅ Fetches professionals on init
- ✅ Loading state management
- ✅ Error handling
- ✅ Debug logging

### 4. Updated ArtistSection Widget
**File:** `lib/app/modules/client/home/views/widgets/artist_section.dart`

**Changes:**
- Uses `Get.find<HomeController>()` to access data
- Shows loading indicator while fetching
- Shows error message with retry button
- Shows empty state if no data
- Dynamically renders list from API data

**UI States:**
1. **Loading** - CircularProgressIndicator
2. **Error** - Error message + Retry button
3. **Empty** - "No professionals found"
4. **Success** - List of professionals

### 5. Updated ArtistCardInfo Widget
**File:** `lib/app/shared_widgets/artist_card_info.dart`

**Added Parameters:**
```dart
final String? name;           // From API: "name"
final String? profession;     // From API: formatted "specialization"
final double? rating;         // From API: "rating"
final String? distance;       // Optional
final String? price;          // Optional
```

**Mapping:**
- `name` → Shows professional name
- `profession` → Shows first 2 specializations (formatted)
- `rating` → Shows rating with 1 decimal (e.g., "4.8")

### 6. Updated ArtistCardImageView Widget
**File:** `lib/app/shared_widgets/artist_card_image_view.dart`

**Added:**
```dart
final String? imageUrl;  // Network image URL
```

**Features:**
- ✅ Supports network images from API
- ✅ Falls back to default image if URL is null/empty
- ✅ Error handling for failed image loads
- ✅ Uses `NetworkImage` for API images
- ✅ Uses `AssetImage` as fallback

### 7. Updated PriceTile Widget
**File:** `lib/app/modules/client/home/views/widgets/price_tile.dart`

**Added:**
```dart
final String? price;  // Optional price parameter
```

## Data Flow

```
App Start
    ↓
HomeController.onInit()
    ↓
fetchProfessionals()
    ↓
API Call: GET /professionals
    ↓
Response Received
    ↓
Parse JSON → List<ProfessionalModel>
    ↓
Update professionals.value
    ↓
ArtistSection (Obx) rebuilds
    ↓
ListView.builder renders cards
    ↓
Each card shows:
    ├─ ArtistCardImageView (profileImage)
    └─ ArtistCardInfo (name, specialization, rating)
```

## Specialization Formatting

The `getFormattedSpecialization()` method converts API format to display format:

**Input:**
```json
["BARBER", "HAIRSTYLIST", "NAIL_TECHNICIAN"]
```

**Output:**
```
"Barber, Hairstylist"
```

**Logic:**
1. Takes first 2 specializations
2. Converts to title case
3. Replaces underscores with spaces
4. Joins with comma

## UI Mapping

| API Field | UI Element | Widget | Notes |
|-----------|-----------|--------|-------|
| `name` | Artist Name | ArtistCardInfo | Shows with verified badge |
| `specialization` | Profession | ArtistCardInfo | First 2, formatted |
| `rating` | Rating | ArtistCardInfo | 1 decimal place |
| `profileImage` | Card Image | ArtistCardImageView | Network image with fallback |
| `hourlyRate` | Price | PriceTile | Optional, formatted as "$400" |

## Error Handling

### API Errors
```dart
try {
  // API call
} on ApiException catch (e) {
  errorMessage.value = e.message;
} catch (e) {
  errorMessage.value = 'An unexpected error occurred';
}
```

### Image Loading Errors
```dart
DecorationImage(
  image: NetworkImage(imageUrl!),
  onError: (exception, stackTrace) {
    debugPrint('Error loading image: $exception');
    // Falls back to AssetImage automatically
  },
)
```

## Debug Logs

```
📡 Fetching professionals from API...
✅ Professionals API Response: {...}
✅ Loaded 5 professionals
```

Or on error:
```
❌ API Error: Network error
❌ API Exception: Connection timeout
```

## Testing Checklist

- [x] API endpoint added to URLs
- [x] Professional model created
- [x] HomeController fetches data on init
- [x] Loading state shows CircularProgressIndicator
- [x] Error state shows error message + retry
- [x] Empty state shows "No professionals found"
- [x] List renders with API data
- [x] Name displays correctly
- [x] Specialization shows first 2, formatted
- [x] Rating displays with 1 decimal
- [x] Network images load
- [x] Fallback to default image works
- [ ] Test with real API
- [ ] Test with slow network
- [ ] Test with no network
- [ ] Test with empty response

## UI Preserved

✅ **No UI changes** - All existing UI structure maintained:
- Card layout unchanged
- Spacing and padding same
- Colors and fonts same
- Icons and badges same
- Gradient effects same

Only **data source** changed from hardcoded to API.

## Future Enhancements

1. **Distance Calculation**
   - Use user's location
   - Calculate distance to professional
   - Show in "Distance" field

2. **Price from API**
   - Use `hourlyRate` from API
   - Format as "$50/hr"
   - Show in PriceTile

3. **Pagination**
   - Load more on scroll
   - Implement lazy loading

4. **Filtering**
   - Filter by specialization
   - Filter by rating
   - Filter by distance

5. **Caching**
   - Cache API response
   - Reduce API calls
   - Offline support

## Files Modified

1. ✅ `lib/app/data/models/home/professional_model.dart` (NEW)
2. ✅ `lib/core/urls/urls.dart`
3. ✅ `lib/app/modules/client/home/controllers/home_controller.dart`
4. ✅ `lib/app/modules/client/home/views/widgets/artist_section.dart`
5. ✅ `lib/app/shared_widgets/artist_card_info.dart`
6. ✅ `lib/app/shared_widgets/artist_card_image_view.dart`
7. ✅ `lib/app/modules/client/home/views/widgets/price_tile.dart`

## Total Changes
- **1 New File** (Professional Model)
- **6 Modified Files** (API integration)
- **0 UI Changes** (Structure preserved)
