import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart'; // Removed to fix path_provider issues
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../models/car_model.dart';
import '../services/api_service.dart';

class CarGalleryScreen extends StatefulWidget {
  const CarGalleryScreen({super.key});

  @override
  State<CarGalleryScreen> createState() => _CarGalleryScreenState();
}

class _CarGalleryScreenState extends State<CarGalleryScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  int _selectedIndex = 0;
  
  List<CarModel> _popularCars = [];
  List<CarModel> _luxuryCars = [];
  List<CarModel> _sportsCars = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedIndex = _tabController.index;
      });
    });
    _loadCars();
  }

  Future<void> _loadCars() async {
    // Create static car data with high-quality images
    final popularCars = _createStaticCars('popular');
    final luxuryCars = _createStaticCars('luxury');
    final sportsCars = _createStaticCars('sports');
    
    setState(() {
      _popularCars = popularCars;
      _luxuryCars = luxuryCars;
      _sportsCars = sportsCars;
      _isLoading = false;
    });
  }

  List<CarModel> _createStaticCars(String category) {
    final List<Map<String, dynamic>> carData = [];
    
    if (category == 'popular') {
      carData.addAll([
        {'make': 'Toyota', 'model': 'Camry', 'year': 2023, 'class': 'midsize car', 'fuel_type': 'gas', 'combination_mpg': 28, 'cylinders': 4, 'displacement': 2.5, 'drive': 'fwd', 'transmission': 'a'},
        {'make': 'Honda', 'model': 'Civic', 'year': 2023, 'class': 'compact car', 'fuel_type': 'gas', 'combination_mpg': 32, 'cylinders': 4, 'displacement': 2.0, 'drive': 'fwd', 'transmission': 'a'},
        {'make': 'BMW', 'model': '3 Series', 'year': 2023, 'class': 'midsize car', 'fuel_type': 'gas', 'combination_mpg': 26, 'cylinders': 4, 'displacement': 2.0, 'drive': 'rwd', 'transmission': 'a'},
        {'make': 'Mercedes', 'model': 'C-Class', 'year': 2023, 'class': 'midsize car', 'fuel_type': 'gas', 'combination_mpg': 25, 'cylinders': 4, 'displacement': 2.0, 'drive': 'rwd', 'transmission': 'a'},
        {'make': 'Audi', 'model': 'A4', 'year': 2023, 'class': 'midsize car', 'fuel_type': 'gas', 'combination_mpg': 27, 'cylinders': 4, 'displacement': 2.0, 'drive': 'awd', 'transmission': 'a'},
      ]);
    } else if (category == 'luxury') {
      carData.addAll([
        {'make': 'Ferrari', 'model': '488 GTB', 'year': 2023, 'class': 'sports car', 'fuel_type': 'gas', 'combination_mpg': 15, 'cylinders': 8, 'displacement': 3.9, 'drive': 'rwd', 'transmission': 'a'},
        {'make': 'Lamborghini', 'model': 'Huracan', 'year': 2023, 'class': 'sports car', 'fuel_type': 'gas', 'combination_mpg': 14, 'cylinders': 10, 'displacement': 5.2, 'drive': 'awd', 'transmission': 'a'},
        {'make': 'McLaren', 'model': '720S', 'year': 2023, 'class': 'sports car', 'fuel_type': 'gas', 'combination_mpg': 16, 'cylinders': 8, 'displacement': 4.0, 'drive': 'rwd', 'transmission': 'a'},
        {'make': 'Porsche', 'model': '911', 'year': 2023, 'class': 'sports car', 'fuel_type': 'gas', 'combination_mpg': 20, 'cylinders': 6, 'displacement': 3.0, 'drive': 'rwd', 'transmission': 'a'},
        {'make': 'Bentley', 'model': 'Continental', 'year': 2023, 'class': 'luxury car', 'fuel_type': 'gas', 'combination_mpg': 18, 'cylinders': 12, 'displacement': 6.0, 'drive': 'awd', 'transmission': 'a'},
      ]);
    } else if (category == 'sports') {
      carData.addAll([
        {'make': 'Porsche', 'model': '911 GT3', 'year': 2023, 'class': 'sports car', 'fuel_type': 'gas', 'combination_mpg': 18, 'cylinders': 6, 'displacement': 4.0, 'drive': 'rwd', 'transmission': 'm'},
        {'make': 'Chevrolet', 'model': 'Corvette', 'year': 2023, 'class': 'sports car', 'fuel_type': 'gas', 'combination_mpg': 19, 'cylinders': 8, 'displacement': 6.2, 'drive': 'rwd', 'transmission': 'a'},
        {'make': 'Nissan', 'model': 'GT-R', 'year': 2023, 'class': 'sports car', 'fuel_type': 'gas', 'combination_mpg': 17, 'cylinders': 6, 'displacement': 3.8, 'drive': 'awd', 'transmission': 'a'},
        {'make': 'BMW', 'model': 'M4', 'year': 2023, 'class': 'sports car', 'fuel_type': 'gas', 'combination_mpg': 20, 'cylinders': 6, 'displacement': 3.0, 'drive': 'rwd', 'transmission': 'a'},
        {'make': 'Mercedes', 'model': 'AMG GT', 'year': 2023, 'class': 'sports car', 'fuel_type': 'gas', 'combination_mpg': 19, 'cylinders': 8, 'displacement': 4.0, 'drive': 'rwd', 'transmission': 'a'},
      ]);
    }
    
    return carData.map((data) => CarModel.fromJson(data)).toList();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Car Gallery'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.white,
          labelColor: AppColors.white,
          unselectedLabelColor: AppColors.white.withOpacity(0.7),
          tabs: const [
            Tab(text: 'Popular'),
            Tab(text: 'Luxury'),
            Tab(text: 'Sports'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildCarGrid(_popularCars),
          _buildCarGrid(_luxuryCars),
          _buildCarGrid(_sportsCars),
        ],
      ),
    );
  }

  Widget _buildCarGrid(List<CarModel> cars) {
    if (_isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text(
                'Loading cars...',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (cars.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.directions_car,
                size: 64,
                color: AppColors.grey400,
              ),
              SizedBox(height: 16),
              Text(
                'No cars available',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: MasonryGridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        itemCount: cars.length,
        itemBuilder: (context, index) {
          return _buildCarCard(cars[index], index);
        },
      ),
    );
  }

  Widget _buildCarCard(CarModel car, int index) {
    final imageUrl = ApiService.generateCarImageUrl(car.make ?? '', car.model ?? '');
    
    return GestureDetector(
      onTap: () => _showCarDetails(car, imageUrl, index),
      child: Hero(
        tag: 'car_$index',
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.1),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(
              color: AppColors.grey200,
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: Stack(
                  children: [
                    Image.network(
                      imageUrl,
                      width: double.infinity,
                      height: 120,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          height: 120,
                          color: AppColors.grey200,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 120,
                        color: AppColors.grey200,
                        child: const Icon(Icons.directions_car, size: 40),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            AppColors.primary.withOpacity(0.3),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.secondary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${car.year ?? ''}',
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      car.displayName,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      car.carClass ?? '',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.local_gas_station,
                          size: 12,
                          color: AppColors.accent,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            car.fuelEfficiency,
                            style: const TextStyle(
                              fontSize: 10,
                              color: AppColors.textTertiary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.settings,
                          size: 12,
                          color: AppColors.accent,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            car.engineInfo,
                            style: const TextStyle(
                              fontSize: 10,
                              color: AppColors.textTertiary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCarDetails(CarModel car, String imageUrl, int index) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Stack(
          children: [
            Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.9,
                height: MediaQuery.of(context).size.height * 0.8,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Hero(
                      tag: 'car_$index',
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                        child: Image.network(
                          imageUrl,
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) => const Center(
                            child: Icon(Icons.error),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car.displayName,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              car.yearMakeModel,
                              style: const TextStyle(
                                fontSize: 16,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 20),
                            _buildDetailRow('Class', car.carClass ?? 'N/A'),
                            _buildDetailRow('Fuel Type', car.fuelType?.toUpperCase() ?? 'N/A'),
                            _buildDetailRow('Drive Type', car.driveType),
                            _buildDetailRow('Transmission', car.transmissionType),
                            _buildDetailRow('Engine', car.engineInfo),
                            _buildDetailRow('City MPG', car.cityMpg?.toString() ?? 'N/A'),
                            _buildDetailRow('Highway MPG', car.highwayMpg?.toString() ?? 'N/A'),
                            _buildDetailRow('Combined MPG', car.combinationMpg?.toString() ?? 'N/A'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: IconButton(
                icon: const Icon(
                  Icons.close,
                  color: AppColors.white,
                  size: 32,
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
