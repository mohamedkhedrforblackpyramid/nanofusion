class CarModel {
  final int? cityMpg;
  final String? carClass;
  final int? combinationMpg;
  final int? cylinders;
  final double? displacement;
  final String? drive;
  final String? fuelType;
  final int? highwayMpg;
  final String? make;
  final String? model;
  final String? transmission;
  final int? year;

  CarModel({
    this.cityMpg,
    this.carClass,
    this.combinationMpg,
    this.cylinders,
    this.displacement,
    this.drive,
    this.fuelType,
    this.highwayMpg,
    this.make,
    this.model,
    this.transmission,
    this.year,
  });

  factory CarModel.fromJson(Map<String, dynamic> json) {
    return CarModel(
      cityMpg: json['city_mpg'],
      carClass: json['class'],
      combinationMpg: json['combination_mpg'],
      cylinders: json['cylinders'],
      displacement: json['displacement']?.toDouble(),
      drive: json['drive'],
      fuelType: json['fuel_type'],
      highwayMpg: json['highway_mpg'],
      make: json['make'],
      model: json['model'],
      transmission: json['transmission'],
      year: json['year'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'city_mpg': cityMpg,
      'class': carClass,
      'combination_mpg': combinationMpg,
      'cylinders': cylinders,
      'displacement': displacement,
      'drive': drive,
      'fuel_type': fuelType,
      'highway_mpg': highwayMpg,
      'make': make,
      'model': model,
      'transmission': transmission,
      'year': year,
    };
  }

  String get displayName => '${make?.toUpperCase() ?? ''} ${model?.toUpperCase() ?? ''}';
  
  String get yearMakeModel => '${year ?? ''} ${make ?? ''} ${model ?? ''}';
  
  String get fuelEfficiency => '${combinationMpg ?? 0} MPG Combined';
  
  String get engineInfo => '${cylinders ?? 0} Cylinders, ${displacement?.toStringAsFixed(1) ?? '0.0'}L';
  
  String get driveType {
    switch (drive) {
      case 'fwd': return 'Front Wheel Drive';
      case 'rwd': return 'Rear Wheel Drive';
      case 'awd': return 'All Wheel Drive';
      case '4wd': return 'Four Wheel Drive';
      default: return drive ?? 'Unknown';
    }
  }
  
  String get transmissionType {
    switch (transmission) {
      case 'a': return 'Automatic';
      case 'm': return 'Manual';
      default: return transmission ?? 'Unknown';
    }
  }
}


