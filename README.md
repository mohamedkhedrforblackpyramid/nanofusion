# NanoFusion - Car Care Mobile App

A comprehensive Flutter mobile application for car care services, inspired by the Dettaglio Auto website. This app provides a complete solution for car care services including thermal tinting, nano ceramic coating, paint protection film, and polishing services.

## Features

### 🏠 Home Screen
- Hero section with carousel showcasing services
- Popular services overview
- Company statistics and achievements
- Customer testimonials
- Call-to-action sections

### 🛠️ Services
- **Thermal Tint**: UV protection up to 99.9%
- **Nano Ceramic**: 5-year warranty coating
- **Paint Protection Film (PPF)**: Self-healing technology
- **Polishing**: Professional car detailing

### 📸 Gallery
- Photo gallery with masonry layout
- Video gallery with play functionality
- **Car Gallery**: Real car data from API Ninjas
- **Car Details**: Complete car specifications and information
- Before & after showcases
- Full-screen image viewing

### 📅 Booking System
- Service selection
- Branch selection
- Date and time picker
- Customer information form
- Car details collection
- Booking confirmation

### 🏢 Branches
- 25+ branch locations
- Interactive map integration
- Branch details and contact info
- Working hours and services
- Directions and calling functionality

### ℹ️ About & Contact
- Company story and mission
- Team information
- Contact forms and information
- Social media integration

### 🛡️ Warranty
- Comprehensive warranty policies
- Service-specific warranty terms
- Warranty claim process
- Maintenance booking

### 💼 Business Sector
- Franchise opportunities
- Partnership programs
- Investment information
- Business development contacts

## Technical Features

- **Modern UI/UX**: Material Design 3 with custom theming
- **Responsive Design**: Optimized for all screen sizes
- **State Management**: Provider pattern for state management
- **Navigation**: Bottom navigation with drawer menu
- **Image Handling**: Cached network images with placeholders
- **Form Validation**: Comprehensive form validation
- **Error Handling**: User-friendly error messages
- **Loading States**: Shimmer effects and loading indicators
- **Real Car Data**: Integration with [API Ninjas Cars API](https://api-ninjas.com/api/cars)
- **Dynamic Images**: Car images generated based on make and model
- **Car Selection**: Real car makes and models from API
- **Car Specifications**: Complete car details including MPG, engine info, transmission
- **Interactive Car Gallery**: Browse cars by category (Popular, Luxury, Sports)
- **Car Details Modal**: Full-screen car information with specifications

## Dependencies

- `flutter`: SDK
- `go_router`: Navigation
- `provider`: State management
- `cached_network_image`: Image caching
- `carousel_slider`: Image carousels
- `flutter_staggered_grid_view`: Masonry layout
- `intl`: Internationalization
- `url_launcher`: External links
- `geolocator`: Location services
- `google_maps_flutter`: Maps integration

## Getting Started

1. **Prerequisites**
   - Flutter SDK (3.8.1 or higher)
   - Dart SDK
   - Android Studio / VS Code
   - iOS development tools (for iOS)
   - API Ninjas account for car data

2. **API Setup**
   - Sign up for a free account at [API Ninjas](https://api-ninjas.com/)
   - Get your API key from the dashboard
   - Replace `YOUR_API_KEY_HERE` in `lib/constants/app_strings.dart` with your actual API key:
   ```dart
   static const String apiNinjasKey = 'YOUR_ACTUAL_API_KEY';
   ```

3. **Installation**
   ```bash
   git clone <repository-url>
   cd nanofusion
   flutter pub get
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── constants/
│   ├── app_colors.dart      # Color definitions
│   ├── app_strings.dart     # String constants
│   └── app_theme.dart       # Theme configuration
├── models/
│   ├── service_model.dart   # Service data model
│   └── branch_model.dart    # Branch data model
├── screens/
│   ├── home_screen.dart     # Home screen
│   ├── services_screen.dart # Services listing
│   ├── service_detail_screen.dart # Service details
│   ├── gallery_screen.dart  # Photo/video gallery
│   ├── booking_screen.dart  # Booking form
│   ├── branches_screen.dart # Branch locations
│   ├── branch_detail_screen.dart # Branch details
│   ├── about_screen.dart    # About us
│   ├── contact_screen.dart  # Contact information
│   ├── warranty_screen.dart # Warranty information
│   └── business_screen.dart # Business opportunities
├── services/
│   └── data_service.dart    # Mock data service
├── widgets/
│   ├── service_card.dart    # Service card widget
│   └── feature_card.dart    # Feature card widget
└── main.dart                # App entry point
```

## Customization

### Colors
Edit `lib/constants/app_colors.dart` to customize the app's color scheme.

### Strings
Modify `lib/constants/app_strings.dart` to update text content and add translations.

### Theme
Update `lib/constants/app_theme.dart` to customize the app's visual theme.

### Data
Replace mock data in `lib/services/data_service.dart` with real API calls.

## Screenshots

The app includes:
- Modern, clean interface
- Intuitive navigation
- Professional car care service presentation
- Easy booking process
- Comprehensive branch information
- Detailed service descriptions

## Future Enhancements

- [ ] Real API integration
- [ ] Push notifications
- [ ] User authentication
- [ ] Payment integration
- [ ] Arabic language support
- [ ] Dark mode
- [ ] Offline support
- [ ] Advanced filtering and search

## License

This project is created for educational and demonstration purposes.

## Contact

For questions or support, please contact the development team.

---

**NanoFusion** - Professional Car Care Solutions