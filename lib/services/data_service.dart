import '../models/service_model.dart';
import '../models/branch_model.dart';
import '../models/car_model.dart';
import 'api_service.dart';

class DataService {
  static final DataService _instance = DataService._internal();
  factory DataService() => _instance;
  DataService._internal();

  // Mock data for services
  List<ServiceModel> getServices() {
    return [
      ServiceModel(
        id: '1',
        name: 'Thermal Tint',
        description: 'Take care of yourself and protect your car',
        details: 'Thermal insulating films isolate infrared and ultraviolet radiation by up to 99.9%.',
        imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=500&auto=format&fit=crop&q=80',
        features: [
          '99.9% UV Protection',
          'Heat Reduction',
          'Privacy Enhancement',
          '5-Year Warranty',
        ],
        price: 299.99,
        duration: '2-3 hours',
        category: 'Protection',
        isPopular: true,
        rating: 4.8,
        reviewCount: 156,
      ),
      ServiceModel(
        id: '2',
        name: 'Nano Ceramic',
        description: 'Keep your car shiny',
        details: 'Nanoceramic technology adds a strong shine to the car\'s body and keeps it from fading with a warranty of up to 5 years',
        imageUrl: 'https://images.unsplash.com/photo-1544636331-e26879cd4d9b?w=500&auto=format&fit=crop&q=80',
        features: [
          '5-Year Warranty',
          'Self-Cleaning Properties',
          'Enhanced Shine',
          'Protection from Fading',
        ],
        price: 499.99,
        duration: '4-5 hours',
        category: 'Coating',
        isPopular: true,
        rating: 4.9,
        reviewCount: 203,
      ),
      ServiceModel(
        id: '3',
        name: 'Paint Protection Film (PPF)',
        description: 'Protect your car from scratches and external influences',
        details: 'Paint protection films from NanoFusion are characterized by self-healing technology and are resistant to yellowing and heat. We rely on hidden electronic cutting using international standards.',
        imageUrl: 'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=500&auto=format&fit=crop&q=80',
        features: [
          'Self-Healing Technology',
          'Scratch Protection',
          'Heat Resistant',
          'Hidden Electronic Cutting',
        ],
        price: 799.99,
        duration: '6-8 hours',
        category: 'Protection',
        isPopular: false,
        rating: 4.7,
        reviewCount: 89,
      ),
      ServiceModel(
        id: '4',
        name: 'Polishing',
        description: 'Give your car a decent shine',
        details: 'The interior parts are cleaned and renewed with water vapor, scratches and external impurities are removed, and the car\'s shine is restored using exclusive NanoFusion materials.',
        imageUrl: 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=500&auto=format&fit=crop&q=80',
        features: [
          'Water Vapor Cleaning',
          'Scratch Removal',
          'Shine Restoration',
          'Interior & Exterior',
        ],
        price: 199.99,
        duration: '2-3 hours',
        category: 'Maintenance',
        isPopular: false,
        rating: 4.6,
        reviewCount: 134,
      ),
    ];
  }

  // Mock data for branches
  List<BranchModel> getBranches() {
    return [
      BranchModel(
        id: '1',
        name: 'Riyadh Main Branch',
        address: 'King Fahd Road, Riyadh 12345',
        city: 'Riyadh',
        phone: '+966 11 123 4567',
        email: 'riyadh@nanofusion.com',
        latitude: 24.7136,
        longitude: 46.6753,
        workingHours: [
          'Saturday - Thursday: 8:00 AM - 10:00 PM',
          'Friday: 2:00 PM - 10:00 PM',
        ],
        services: ['Thermal Tint', 'Nano Ceramic', 'PPF', 'Polishing'],
        imageUrl: 'https://images.unsplash.com/photo-1560472354-b33ff0c44a43?w=500&auto=format&fit=crop&q=80',
        isMain: true,
        rating: 4.8,
        reviewCount: 234,
      ),
      BranchModel(
        id: '2',
        name: 'Jeddah Branch',
        address: 'Prince Sultan Road, Jeddah 21432',
        city: 'Jeddah',
        phone: '+966 12 345 6789',
        email: 'jeddah@nanofusion.com',
        latitude: 21.4858,
        longitude: 39.1925,
        workingHours: [
          'Saturday - Thursday: 8:00 AM - 10:00 PM',
          'Friday: 2:00 PM - 10:00 PM',
        ],
        services: ['Thermal Tint', 'Nano Ceramic', 'Polishing'],
        imageUrl: 'https://images.unsplash.com/photo-1560472354-b33ff0c44a43?w=500&auto=format&fit=crop&q=80',
        isMain: false,
        rating: 4.7,
        reviewCount: 156,
      ),
      BranchModel(
        id: '3',
        name: 'Dammam Branch',
        address: 'King Abdulaziz Road, Dammam 31421',
        city: 'Dammam',
        phone: '+966 13 456 7890',
        email: 'dammam@nanofusion.com',
        latitude: 26.4207,
        longitude: 50.0888,
        workingHours: [
          'Saturday - Thursday: 8:00 AM - 10:00 PM',
          'Friday: 2:00 PM - 10:00 PM',
        ],
        services: ['Thermal Tint', 'Nano Ceramic', 'PPF', 'Polishing'],
        imageUrl: 'https://images.unsplash.com/photo-1560472354-b33ff0c44a43?w=500&auto=format&fit=crop&q=80',
        isMain: false,
        rating: 4.6,
        reviewCount: 98,
      ),
    ];
  }

  // Get popular services
  List<ServiceModel> getPopularServices() {
    return getServices().where((service) => service.isPopular).toList();
  }

  // Get services by category
  List<ServiceModel> getServicesByCategory(String category) {
    return getServices().where((service) => service.category == category).toList();
  }

  // Get service by ID
  ServiceModel? getServiceById(String id) {
    try {
      return getServices().firstWhere((service) => service.id == id);
    } catch (e) {
      return null;
    }
  }

  // Get branch by ID
  BranchModel? getBranchById(String id) {
    try {
      return getBranches().firstWhere((branch) => branch.id == id);
    } catch (e) {
      return null;
    }
  }

  // Get main branch
  BranchModel? getMainBranch() {
    try {
      return getBranches().firstWhere((branch) => branch.isMain);
    } catch (e) {
      return null;
    }
  }

  // Get car images - Static high-quality images
  Future<List<String>> getCarImages() async {
    // Return static car images immediately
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
      'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=500&auto=format&fit=crop&q=80',
    ];
  }

  // Get luxury car images - Static high-quality luxury car images
  Future<List<String>> getLuxuryCarImages() async {
    // Return static luxury car images immediately
    return [
      'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1544636331-e26879cd4d9b?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1560472354-b33ff0c44a43?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1549317336-206569e8475c?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1549924231-f129b911e442?w=500&auto=format&fit=crop&q=80',
    ];
  }

  // Get sports car images - Static high-quality sports car images
  Future<List<String>> getSportsCarImages() async {
    // Return static sports car images immediately
    return [
      'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1544636331-e26879cd4d9b?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1560472354-b33ff0c44a43?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1549317336-206569e8475c?w=500&auto=format&fit=crop&q=80',
      'https://images.unsplash.com/photo-1549924231-f129b911e442?w=500&auto=format&fit=crop&q=80',
    ];
  }

  // Get car makes for booking form - Static list
  Future<List<String>> getCarMakes() async {
    // Return static car makes immediately
    return [
      'Toyota', 'Honda', 'BMW', 'Mercedes-Benz', 'Audi', 
      'Lexus', 'Porsche', 'Ferrari', 'Lamborghini', 'McLaren',
      'Bentley', 'Rolls-Royce', 'Aston Martin', 'Maserati',
      'Chevrolet', 'Ford', 'Nissan', 'Mazda', 'Subaru', 
      'Volkswagen', 'Hyundai', 'Kia', 'Acura', 'Infiniti',
      'Cadillac', 'Lincoln', 'Jaguar', 'Land Rover', 'Bugatti'
    ];
  }

  // Get car models for a specific make - Static list
  Future<List<String>> getCarModels(String make) async {
    // Return static car models immediately
    return _getStaticModels(make);
  }

  List<String> _getStaticModels(String make) {
    switch (make.toLowerCase()) {
      case 'toyota':
        return ['Camry', 'Corolla', 'RAV4', 'Highlander', 'Prius', 'Avalon', 'Sienna', 'Tacoma', 'Tundra'];
      case 'honda':
        return ['Civic', 'Accord', 'CR-V', 'Pilot', 'Fit', 'HR-V', 'Passport', 'Ridgeline', 'Insight'];
      case 'bmw':
        return ['3 Series', '5 Series', 'X3', 'X5', 'i8', 'X1', 'X7', 'Z4', 'i3'];
      case 'mercedes-benz':
        return ['C-Class', 'E-Class', 'S-Class', 'GLC', 'GLE', 'A-Class', 'GLS', 'AMG GT', 'CLA'];
      case 'audi':
        return ['A4', 'A6', 'Q5', 'Q7', 'R8', 'A3', 'A8', 'Q3', 'TT'];
      case 'lexus':
        return ['ES', 'IS', 'RX', 'GX', 'LX', 'LS', 'GS', 'NX', 'LC'];
      case 'porsche':
        return ['911', 'Cayenne', 'Macan', 'Panamera', 'Taycan', 'Boxster', 'Cayman', '718'];
      case 'ferrari':
        return ['488 GTB', 'F8 Tributo', 'SF90 Stradale', 'Roma', 'Portofino', '812 Superfast'];
      case 'lamborghini':
        return ['Huracan', 'Aventador', 'Urus', 'Gallardo', 'Murcielago'];
      case 'mclaren':
        return ['720S', '570S', '600LT', 'GT', 'Senna', 'P1'];
      case 'bentley':
        return ['Continental', 'Flying Spur', 'Bentayga', 'Mulsanne'];
      case 'rolls-royce':
        return ['Phantom', 'Ghost', 'Wraith', 'Dawn', 'Cullinan'];
      case 'aston martin':
        return ['DB11', 'Vantage', 'DBS', 'Rapide', 'DBX'];
      case 'maserati':
        return ['Ghibli', 'Quattroporte', 'Levante', 'GranTurismo', 'MC20'];
      case 'chevrolet':
        return ['Camaro', 'Corvette', 'Silverado', 'Equinox', 'Tahoe', 'Suburban', 'Malibu'];
      case 'ford':
        return ['Mustang', 'F-150', 'Explorer', 'Escape', 'Edge', 'Expedition', 'Focus'];
      case 'nissan':
        return ['GT-R', '370Z', 'Altima', 'Sentra', 'Rogue', 'Pathfinder', 'Armada'];
      case 'mazda':
        return ['MX-5 Miata', 'CX-5', 'CX-9', 'Mazda3', 'Mazda6', 'CX-30'];
      case 'subaru':
        return ['WRX', 'BRZ', 'Outback', 'Forester', 'Legacy', 'Ascent', 'Crosstrek'];
      case 'volkswagen':
        return ['Golf', 'Jetta', 'Passat', 'Tiguan', 'Atlas', 'Arteon', 'ID.4'];
      case 'hyundai':
        return ['Elantra', 'Sonata', 'Tucson', 'Santa Fe', 'Palisade', 'Veloster', 'Genesis'];
      case 'kia':
        return ['Forte', 'Optima', 'Sorento', 'Telluride', 'Stinger', 'Soul', 'Sportage'];
      case 'acura':
        return ['TLX', 'ILX', 'RDX', 'MDX', 'NSX', 'RLX'];
      case 'infiniti':
        return ['Q50', 'Q60', 'QX50', 'QX60', 'QX80', 'G37'];
      case 'cadillac':
        return ['CT4', 'CT5', 'CT6', 'XT4', 'XT5', 'XT6', 'Escalade'];
      case 'lincoln':
        return ['Continental', 'MKZ', 'Corsair', 'Nautilus', 'Aviator', 'Navigator'];
      case 'jaguar':
        return ['F-PACE', 'E-PACE', 'I-PACE', 'XF', 'XE', 'F-TYPE'];
      case 'land rover':
        return ['Range Rover', 'Range Rover Sport', 'Discovery', 'Defender', 'Evoque', 'Velar'];
      case 'bugatti':
        return ['Chiron', 'Veyron', 'Divo', 'Centodieci'];
      default:
        return ['Model 1', 'Model 2', 'Model 3', 'Model 4', 'Model 5'];
    }
  }
}
