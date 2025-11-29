class Restaurant {
  final String id;
  final String name;
  final String imageUrl;
  final String bannerImage;
  final String cuisine;
  final List<String> cuisineTypes;
  final double rating;
  final int deliveryTime;
  final String address;
  final double latitude;
  final double longitude;
  final bool isOpen;
  final String openingTime;
  final String closingTime;
  final double deliveryFee;
  final double minOrderAmount;
  final List<String>? offers;
  final bool isFavorite;
  final int totalReviews;

  Restaurant({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.bannerImage,
    required this.cuisine,
    required this.cuisineTypes,
    required this.rating,
    required this.deliveryTime,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.openingTime,
    required this.closingTime,
    required this.deliveryFee,
    this.isOpen = true,
    this.minOrderAmount = 0,
    this.offers,
    this.isFavorite = false,
    this.totalReviews = 0,
  });

  // From JSON
  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      bannerImage: json['bannerImage'] ?? json['imageUrl'] ?? '',
      cuisine: json['cuisine'] ?? '',
      cuisineTypes: json['cuisineTypes'] != null 
          ? List<String>.from(json['cuisineTypes']) 
          : [json['cuisine'] ?? 'Multi-Cuisine'],
      rating: json['rating'] != null ? double.parse(json['rating'].toString()) : 0.0,
      deliveryTime: json['deliveryTime'] ?? 30,
      address: json['address'] ?? '',
      latitude: json['latitude'] != null ? double.parse(json['latitude'].toString()) : 0.0,
      longitude: json['longitude'] != null ? double.parse(json['longitude'].toString()) : 0.0,
      isOpen: json['isOpen'] ?? true,
      openingTime: json['openingTime'] ?? '10:00 AM',
      closingTime: json['closingTime'] ?? '10:00 PM',
      deliveryFee: json['deliveryFee'] != null ? double.parse(json['deliveryFee'].toString()) : 20.0,
      minOrderAmount: json['minOrderAmount'] != null ? double.parse(json['minOrderAmount'].toString()) : 0.0,
      offers: json['offers'] != null ? List<String>.from(json['offers']) : null,
      isFavorite: json['isFavorite'] ?? false,
      totalReviews: json['totalReviews'] ?? 0,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'bannerImage': bannerImage,
      'cuisine': cuisine,
      'cuisineTypes': cuisineTypes,
      'rating': rating,
      'deliveryTime': deliveryTime,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'isOpen': isOpen,
      'openingTime': openingTime,
      'closingTime': closingTime,
      'deliveryFee': deliveryFee,
      'minOrderAmount': minOrderAmount,
      'offers': offers,
      'isFavorite': isFavorite,
      'totalReviews': totalReviews,
    };
  }

  // Copy with
  Restaurant copyWith({
    String? id,
    String? name,
    String? imageUrl,
    String? bannerImage,
    String? cuisine,
    List<String>? cuisineTypes,
    double? rating,
    int? deliveryTime,
    String? address,
    double? latitude,
    double? longitude,
    bool? isOpen,
    String? openingTime,
    String? closingTime,
    double? deliveryFee,
    double? minOrderAmount,
    List<String>? offers,
    bool? isFavorite,
    int? totalReviews,
  }) {
    return Restaurant(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      bannerImage: bannerImage ?? this.bannerImage,
      cuisine: cuisine ?? this.cuisine,
      cuisineTypes: cuisineTypes ?? this.cuisineTypes,
      rating: rating ?? this.rating,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isOpen: isOpen ?? this.isOpen,
      openingTime: openingTime ?? this.openingTime,
      closingTime: closingTime ?? this.closingTime,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      minOrderAmount: minOrderAmount ?? this.minOrderAmount,
      offers: offers ?? this.offers,
      isFavorite: isFavorite ?? this.isFavorite,
      totalReviews: totalReviews ?? this.totalReviews,
    );
  }
}
