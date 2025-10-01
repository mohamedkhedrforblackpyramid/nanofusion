class BranchModel {
  final String id;
  final String name;
  final String address;
  final String city;
  final String phone;
  final String email;
  final double latitude;
  final double longitude;
  final List<String> workingHours;
  final List<String> services;
  final String imageUrl;
  final bool isMain;
  final double rating;
  final int reviewCount;

  BranchModel({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.phone,
    required this.email,
    required this.latitude,
    required this.longitude,
    required this.workingHours,
    required this.services,
    required this.imageUrl,
    this.isMain = false,
    this.rating = 0.0,
    this.reviewCount = 0,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
      workingHours: List<String>.from(json['workingHours'] ?? []),
      services: List<String>.from(json['services'] ?? []),
      imageUrl: json['imageUrl'] ?? '',
      isMain: json['isMain'] ?? false,
      rating: (json['rating'] ?? 0.0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'city': city,
      'phone': phone,
      'email': email,
      'latitude': latitude,
      'longitude': longitude,
      'workingHours': workingHours,
      'services': services,
      'imageUrl': imageUrl,
      'isMain': isMain,
      'rating': rating,
      'reviewCount': reviewCount,
    };
  }

  BranchModel copyWith({
    String? id,
    String? name,
    String? address,
    String? city,
    String? phone,
    String? email,
    double? latitude,
    double? longitude,
    List<String>? workingHours,
    List<String>? services,
    String? imageUrl,
    bool? isMain,
    double? rating,
    int? reviewCount,
  }) {
    return BranchModel(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      city: city ?? this.city,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      workingHours: workingHours ?? this.workingHours,
      services: services ?? this.services,
      imageUrl: imageUrl ?? this.imageUrl,
      isMain: isMain ?? this.isMain,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }
}

