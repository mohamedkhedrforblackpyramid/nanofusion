class ServiceModel {
  final String id;
  final String name;
  final String description;
  final String details;
  final String imageUrl;
  final List<String> features;
  final double price;
  final String duration;
  final String category;
  final bool isPopular;
  final double rating;
  final int reviewCount;

  ServiceModel({
    required this.id,
    required this.name,
    required this.description,
    required this.details,
    required this.imageUrl,
    required this.features,
    required this.price,
    required this.duration,
    required this.category,
    this.isPopular = false,
    this.rating = 0.0,
    this.reviewCount = 0,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      details: json['details'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      features: List<String>.from(json['features'] ?? []),
      price: (json['price'] ?? 0.0).toDouble(),
      duration: json['duration'] ?? '',
      category: json['category'] ?? '',
      isPopular: json['isPopular'] ?? false,
      rating: (json['rating'] ?? 0.0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'details': details,
      'imageUrl': imageUrl,
      'features': features,
      'price': price,
      'duration': duration,
      'category': category,
      'isPopular': isPopular,
      'rating': rating,
      'reviewCount': reviewCount,
    };
  }

  ServiceModel copyWith({
    String? id,
    String? name,
    String? description,
    String? details,
    String? imageUrl,
    List<String>? features,
    double? price,
    String? duration,
    String? category,
    bool? isPopular,
    double? rating,
    int? reviewCount,
  }) {
    return ServiceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      details: details ?? this.details,
      imageUrl: imageUrl ?? this.imageUrl,
      features: features ?? this.features,
      price: price ?? this.price,
      duration: duration ?? this.duration,
      category: category ?? this.category,
      isPopular: isPopular ?? this.isPopular,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }
}

