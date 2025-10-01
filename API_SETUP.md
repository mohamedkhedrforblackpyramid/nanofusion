# API Setup Guide - NanoFusion App

This guide explains how to set up the API Ninjas Cars API integration for the NanoFusion app.

## 🔑 Getting Your API Key

1. **Visit API Ninjas**
   - Go to [https://api-ninjas.com/](https://api-ninjas.com/)
   - Click "Sign Up" to create a free account
   - Verify your email address

2. **Get Your API Key**
   - Log in to your dashboard
   - Navigate to "API Keys" section
   - Copy your API key

3. **Update the App**
   - Open `lib/constants/app_strings.dart`
   - Replace `YOUR_API_KEY_HERE` with your actual API key:
   ```dart
   static const String apiNinjasKey = 'your_actual_api_key_here';
   ```

## 🚗 API Features

The app uses the [API Ninjas Cars API](https://api-ninjas.com/api/cars) to provide:

### Car Data
- **Make & Model**: Real car manufacturers and models
- **Specifications**: Engine details, fuel efficiency, transmission
- **Year Information**: Model years and production data
- **Performance Data**: MPG ratings, engine displacement, cylinders

### Available Endpoints

#### 1. Get Cars
```dart
// Get cars by make
final cars = await ApiService.getCars(make: 'toyota', limit: 10);

// Get cars by year
final cars = await ApiService.getCars(year: 2020, limit: 5);

// Get cars by fuel type
final cars = await ApiService.getCars(fuelType: 'electric', limit: 10);
```

#### 2. Get Car Makes
```dart
// Get all car manufacturers
final makes = await ApiService.getCarMakes();

// Get makes by year
final makes = await ApiService.getCarMakes(year: 2020);
```

#### 3. Get Car Models
```dart
// Get models for a specific make
final models = await ApiService.getCarModels('toyota');

// Get models by year
final models = await ApiService.getCarModels('toyota', year: 2020);
```

## 📊 Sample API Response

The API returns detailed car information in this format:

```json
{
  "city_mpg": 18,
  "class": "midsize car",
  "combination_mpg": 21,
  "cylinders": 4,
  "displacement": 2.2,
  "drive": "fwd",
  "fuel_type": "gas",
  "highway_mpg": 26,
  "make": "toyota",
  "model": "camry",
  "transmission": "a",
  "year": 1993
}
```

## 🖼️ Image Generation

The app automatically generates car images using Unsplash API:

```dart
// Generate image URL for a car
final imageUrl = ApiService.generateCarImageUrl('toyota', 'camry');
// Returns: https://source.unsplash.com/500x300/?toyota%20camry%20car&auto=format&fit=crop&q=80
```

## 🎯 App Integration

### Car Gallery Screen
- **Popular Cars**: Displays cars from popular brands
- **Luxury Cars**: Shows luxury and exotic cars
- **Sports Cars**: Features sports and performance cars

### Booking Form
- **Car Make Selection**: Dropdown with real car manufacturers
- **Car Model Selection**: Dynamic models based on selected make
- **Real-time Loading**: Shows loading indicators while fetching data

### Image Display
- **Cached Images**: Images are cached for better performance
- **Fallback Images**: Static images if API fails
- **Loading States**: Placeholder images while loading

## 🔧 Error Handling

The app includes comprehensive error handling:

```dart
try {
  final cars = await ApiService.getCars(make: 'toyota');
  // Use car data
} catch (e) {
  // Fallback to static data
  print('Error loading cars: $e');
}
```

## 📱 Usage Examples

### 1. Loading Popular Cars
```dart
final dataService = DataService();
final carImages = await dataService.getCarImages();
```

### 2. Getting Car Makes for Booking
```dart
final carMakes = await dataService.getCarMakes();
```

### 3. Loading Car Models
```dart
final carModels = await dataService.getCarModels('BMW');
```

## 🚀 Performance Tips

1. **Caching**: Images are automatically cached
2. **Pagination**: Use limit and offset for large datasets
3. **Error Handling**: Always handle API failures gracefully
4. **Loading States**: Show loading indicators for better UX

## 🔒 Security

- **API Key**: Keep your API key secure
- **Rate Limiting**: API Ninjas has rate limits for free accounts
- **Error Handling**: Don't expose API errors to users

## 📞 Support

- **API Documentation**: [https://api-ninjas.com/api/cars](https://api-ninjas.com/api/cars)
- **API Support**: Contact API Ninjas support for API issues
- **App Issues**: Check the app's error handling and fallback mechanisms

## 🎉 Ready to Use!

Once you've set up your API key, the app will automatically:
- Load real car data from API Ninjas
- Generate appropriate car images
- Provide interactive car browsing
- Enable real car selection in booking forms

Enjoy exploring real car data in your NanoFusion app! 🚗✨


