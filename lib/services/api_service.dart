import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_strings.dart';
import '../models/car_model.dart';

class ApiService {
  static const String _baseUrl = AppStrings.apiNinjasBaseUrl;
  static const String _apiKey = AppStrings.apiNinjasKey;

  // Get car information by make and model
  static Future<List<CarModel>> getCars({
    String? make,
    String? model,
    String? fuelType,
    String? drive,
    int? cylinders,
    String? transmission,
    int? year,
    int? minCityMpg,
    int? maxCityMpg,
    int? minHwyMpg,
    int? maxHwyMpg,
    int? minCombMpg,
    int? maxCombMpg,
    int limit = 10,
    int offset = 0,
  }) async {
    try {
      final Map<String, String> queryParams = {};
      
      if (make != null) queryParams['make'] = make;
      if (model != null) queryParams['model'] = model;
      if (fuelType != null) queryParams['fuel_type'] = fuelType;
      if (drive != null) queryParams['drive'] = drive;
      if (cylinders != null) queryParams['cylinders'] = cylinders.toString();
      if (transmission != null) queryParams['transmission'] = transmission;
      if (year != null) queryParams['year'] = year.toString();
      if (minCityMpg != null) queryParams['min_city_mpg'] = minCityMpg.toString();
      if (maxCityMpg != null) queryParams['max_city_mpg'] = maxCityMpg.toString();
      if (minHwyMpg != null) queryParams['min_hwy_mpg'] = minHwyMpg.toString();
      if (maxHwyMpg != null) queryParams['max_hwy_mpg'] = maxHwyMpg.toString();
      if (minCombMpg != null) queryParams['min_comb_mpg'] = minCombMpg.toString();
      if (maxCombMpg != null) queryParams['max_comb_mpg'] = maxCombMpg.toString();
      queryParams['limit'] = limit.toString();
      queryParams['offset'] = offset.toString();

      final uri = Uri.parse('$_baseUrl/cars').replace(queryParameters: queryParams);
      
      final response = await http.get(
        uri,
        headers: {
          'X-Api-Key': _apiKey,
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => CarModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load cars: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching cars: $e');
    }
  }

  // Get all car makes
  static Future<List<String>> getCarMakes({int? year}) async {
    try {
      final Map<String, String> queryParams = {};
      if (year != null) queryParams['year'] = year.toString();

      final uri = Uri.parse('$_baseUrl/carmakes').replace(queryParameters: queryParams);
      
      final response = await http.get(
        uri,
        headers: {
          'X-Api-Key': _apiKey,
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.cast<String>();
      } else {
        throw Exception('Failed to load car makes: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching car makes: $e');
    }
  }

  // Get car models for a specific make
  static Future<List<String>> getCarModels(String make, {int? year}) async {
    try {
      final Map<String, String> queryParams = {'make': make};
      if (year != null) queryParams['year'] = year.toString();

      final uri = Uri.parse('$_baseUrl/carmodels').replace(queryParameters: queryParams);
      
      final response = await http.get(
        uri,
        headers: {
          'X-Api-Key': _apiKey,
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.cast<String>();
      } else {
        throw Exception('Failed to load car models: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching car models: $e');
    }
  }

  // Get popular car brands for gallery
  static Future<List<CarModel>> getPopularCars() async {
    try {
      // Get cars from popular brands
      final List<String> popularBrands = [
        'toyota', 'honda', 'bmw', 'mercedes', 'audi', 
        'lexus', 'porsche', 'ferrari', 'lamborghini', 'mclaren'
      ];
      
      List<CarModel> allCars = [];
      
      for (String brand in popularBrands) {
        try {
          final cars = await getCars(make: brand, limit: 3, year: 2020);
          allCars.addAll(cars);
        } catch (e) {
          // Continue with other brands if one fails
          continue;
        }
      }
      
      return allCars;
    } catch (e) {
      throw Exception('Error fetching popular cars: $e');
    }
  }

  // Generate car image URL based on make and model
  static String generateCarImageUrl(String make, String model, {int width = 500}) {
    // Using Unsplash API with car search
    final searchQuery = '$make $model car'.replaceAll(' ', '%20');
    return 'https://source.unsplash.com/${width}x${(width * 0.6).round()}/?$searchQuery&auto=format&fit=crop&q=80';
  }

  // Get fallback car images when API fails
  static List<String> getFallbackCarImages() {
    return [
      'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1544636331-e26879cd4d9b?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1560472354-b33ff0c44a43?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1549317336-206569e8475c?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1549924231-f129b911e442?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1544636331-e26879cd4d9b?w=500&auto=format&fit=crop&q=80',
    ];
  }

  // Get luxury cars for gallery
  static Future<List<CarModel>> getLuxuryCars() async {
    try {
      final List<String> luxuryBrands = [
        'ferrari', 'lamborghini', 'mclaren', 'porsche', 'bentley', 
        'rolls-royce', 'aston-martin', 'maserati', 'bugatti'
      ];
      
      List<CarModel> luxuryCars = [];
      
      for (String brand in luxuryBrands) {
        try {
          final cars = await getCars(make: brand, limit: 2, year: 2020);
          luxuryCars.addAll(cars);
        } catch (e) {
          continue;
        }
      }
      
      return luxuryCars;
    } catch (e) {
      throw Exception('Error fetching luxury cars: $e');
    }
  }

  // Get sports cars for gallery
  static Future<List<CarModel>> getSportsCars() async {
    try {
      final cars = await getCars(
        make: 'porsche',
        limit: 5,
        year: 2020,
      );
      return cars;
    } catch (e) {
      throw Exception('Error fetching sports cars: $e');
    }
  }
}
