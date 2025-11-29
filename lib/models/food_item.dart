class FoodItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String image;
  final String category;
  final bool isVeg;
  final double rating;
  final int preparationTime; // in minutes
  final bool isAvailable;
  final String restaurantId;
  final List<String>? allergens;
  final Map<String, dynamic>? nutritionInfo;

  FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
    required this.isVeg,
    required this.rating,
    required this.preparationTime,
    required this.restaurantId,
    this.isAvailable = true,
    this.allergens,
    this.nutritionInfo,
  });

  // From JSON
  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] != null ? double.parse(json['price'].toString()) : 0.0,
      image: json['image'] ?? '',
      category: json['category'] ?? 'Others',
      isVeg: json['isVeg'] ?? true,
      rating: json['rating'] != null ? double.parse(json['rating'].toString()) : 0.0,
      preparationTime: json['preparationTime'] ?? 20,
      restaurantId: json['restaurantId'] ?? '',
      isAvailable: json['isAvailable'] ?? true,
      allergens: json['allergens'] != null ? List<String>.from(json['allergens']) : null,
      nutritionInfo: json['nutritionInfo'],
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'image': image,
      'category': category,
      'isVeg': isVeg,
      'rating': rating,
      'preparationTime': preparationTime,
      'restaurantId': restaurantId,
      'isAvailable': isAvailable,
      'allergens': allergens,
      'nutritionInfo': nutritionInfo,
    };
  }

  // Copy with
  FoodItem copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? image,
    String? category,
    bool? isVeg,
    double? rating,
    int? preparationTime,
    String? restaurantId,
    bool? isAvailable,
    List<String>? allergens,
    Map<String, dynamic>? nutritionInfo,
  }) {
    return FoodItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      image: image ?? this.image,
      category: category ?? this.category,
      isVeg: isVeg ?? this.isVeg,
      rating: rating ?? this.rating,
      preparationTime: preparationTime ?? this.preparationTime,
      restaurantId: restaurantId ?? this.restaurantId,
      isAvailable: isAvailable ?? this.isAvailable,
      allergens: allergens ?? this.allergens,
      nutritionInfo: nutritionInfo ?? this.nutritionInfo,
    );
  }
}
