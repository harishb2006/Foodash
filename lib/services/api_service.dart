import '../models/restaurant.dart';
import '../models/food_item.dart';
import '../models/order.dart';
import '../utils/constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final String baseUrl = AppConstants.baseUrl;

  // Fetch all restaurants
  Future<List<Restaurant>> fetchRestaurants() async {
    try {
      // TODO: Replace with actual API call
      // final response = await http.get(Uri.parse('$baseUrl/restaurants'));
      // if (response.statusCode == 200) {
      //   final List data = json.decode(response.body);
      //   return data.map((json) => Restaurant.fromJson(json)).toList();
      // }
      
      // Dummy data for now
      await Future.delayed(const Duration(seconds: 1));
      return _getDummyRestaurants();
    } catch (e) {
      throw Exception('Failed to fetch restaurants: $e');
    }
  }

  // Fetch restaurant by ID
  Future<Restaurant> fetchRestaurantById(String id) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      return _getDummyRestaurants().firstWhere((r) => r.id == id);
    } catch (e) {
      throw Exception('Failed to fetch restaurant: $e');
    }
  }

  // Fetch menu items for a restaurant
  Future<List<FoodItem>> fetchMenuItems(String restaurantId) async {
    try {
      // TODO: Replace with actual API call
      // final response = await http.get(Uri.parse('$baseUrl/restaurants/$restaurantId/menu'));
      
      await Future.delayed(const Duration(milliseconds: 800));
      return _getDummyMenuItems(restaurantId);
    } catch (e) {
      throw Exception('Failed to fetch menu items: $e');
    }
  }

  // Search restaurants
  Future<List<Restaurant>> searchRestaurants(String query) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final allRestaurants = _getDummyRestaurants();
      return allRestaurants
          .where((r) =>
              r.name.toLowerCase().contains(query.toLowerCase()) ||
              r.cuisine.toLowerCase().contains(query.toLowerCase()))
          .toList();
    } catch (e) {
      throw Exception('Failed to search restaurants: $e');
    }
  }

  // Place order
  Future<Order> placeOrder(Order order) async {
    try {
      // TODO: Replace with actual API call
      // final response = await http.post(
      //   Uri.parse('$baseUrl/orders'),
      //   headers: {'Content-Type': 'application/json'},
      //   body: json.encode(order.toJson()),
      // );
      
      await Future.delayed(const Duration(seconds: 1));
      return order;
    } catch (e) {
      throw Exception('Failed to place order: $e');
    }
  }

  // Fetch user orders
  Future<List<Order>> fetchUserOrders(String userId) async {
    try {
      await Future.delayed(const Duration(milliseconds: 800));
      return []; // Return empty list for now
    } catch (e) {
      throw Exception('Failed to fetch orders: $e');
    }
  }

  // DUMMY DATA GENERATORS

  List<Restaurant> _getDummyRestaurants() {
    return [
      Restaurant(
        id: '1',
        name: 'Burger Palace',
        imageUrl: 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=400',
        bannerImage: 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=800',
        cuisine: 'Burgers, Fast Food',
        cuisineTypes: ['American', 'Burgers', 'Fast Food'],
        rating: 4.5,
        deliveryTime: 25,
        address: '123 Main St, Downtown',
        latitude: 37.7749,
        longitude: -122.4194,
        isOpen: true,
        openingTime: '10:00 AM',
        closingTime: '11:00 PM',
        deliveryFee: 20.0,
        minOrderAmount: 100.0,
        offers: ['50% off on first order', 'Free delivery on orders above ₹299'],
        totalReviews: 1250,
      ),
      Restaurant(
        id: '2',
        name: 'Spice Hub',
        imageUrl: 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=400',
        bannerImage: 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=800',
        cuisine: 'Indian, North Indian',
        cuisineTypes: ['Indian', 'North Indian', 'Mughlai'],
        rating: 4.3,
        deliveryTime: 40,
        address: '456 Oak Avenue, City Center',
        latitude: 37.7849,
        longitude: -122.4094,
        isOpen: true,
        openingTime: '11:00 AM',
        closingTime: '10:30 PM',
        deliveryFee: 25.0,
        minOrderAmount: 150.0,
        offers: ['20% off on orders above ₹499'],
        totalReviews: 890,
      ),
      Restaurant(
        id: '3',
        name: 'Pizza Corner',
        imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=400',
        bannerImage: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=800',
        cuisine: 'Italian, Pizza',
        cuisineTypes: ['Italian', 'Pizza', 'Pasta'],
        rating: 4.6,
        deliveryTime: 30,
        address: '789 Pizza Lane, Suburb',
        latitude: 37.7649,
        longitude: -122.4294,
        isOpen: true,
        openingTime: '12:00 PM',
        closingTime: '12:00 AM',
        deliveryFee: 30.0,
        minOrderAmount: 200.0,
        offers: ['Buy 1 Get 1 on Large Pizzas'],
        totalReviews: 2100,
      ),
      Restaurant(
        id: '4',
        name: 'Sushi World',
        imageUrl: 'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=400',
        bannerImage: 'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=800',
        cuisine: 'Japanese, Sushi',
        cuisineTypes: ['Japanese', 'Sushi', 'Asian'],
        rating: 4.7,
        deliveryTime: 35,
        address: '321 Sushi Street, Uptown',
        latitude: 37.7949,
        longitude: -122.3994,
        isOpen: true,
        openingTime: '11:30 AM',
        closingTime: '10:00 PM',
        deliveryFee: 35.0,
        minOrderAmount: 250.0,
        totalReviews: 750,
      ),
      Restaurant(
        id: '5',
        name: 'Taco Fiesta',
        imageUrl: 'https://images.unsplash.com/photo-1565299507177-b0ac66763828?w=400',
        bannerImage: 'https://images.unsplash.com/photo-1565299507177-b0ac66763828?w=800',
        cuisine: 'Mexican, Tacos',
        cuisineTypes: ['Mexican', 'Tacos', 'Burritos'],
        rating: 4.4,
        deliveryTime: 28,
        address: '555 Taco Avenue, West Side',
        latitude: 37.7549,
        longitude: -122.4394,
        isOpen: true,
        openingTime: '10:30 AM',
        closingTime: '11:30 PM',
        deliveryFee: 22.0,
        minOrderAmount: 120.0,
        offers: ['Free nachos on orders above ₹399'],
        totalReviews: 650,
      ),
    ];
  }

  List<FoodItem> _getDummyMenuItems(String restaurantId) {
    final Map<String, List<FoodItem>> menusByRestaurant = {
      '1': [
        // Burger Palace Menu
        FoodItem(
          id: 'b1',
          name: 'Classic Burger',
          description: 'Juicy beef patty with lettuce, tomato, and special sauce',
          price: 149.0,
          image: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400',
          category: 'Burgers',
          isVeg: false,
          rating: 4.5,
          preparationTime: 15,
          restaurantId: restaurantId,
        ),
        FoodItem(
          id: 'b2',
          name: 'Veggie Delight Burger',
          description: 'Crispy vegetable patty with fresh veggies',
          price: 129.0,
          image: 'https://images.unsplash.com/photo-1520072959219-c595dc870360?w=400',
          category: 'Burgers',
          isVeg: true,
          rating: 4.3,
          preparationTime: 12,
          restaurantId: restaurantId,
        ),
        FoodItem(
          id: 'b3',
          name: 'Cheese Fries',
          description: 'Crispy fries topped with melted cheese',
          price: 99.0,
          image: 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=400',
          category: 'Sides',
          isVeg: true,
          rating: 4.4,
          preparationTime: 8,
          restaurantId: restaurantId,
        ),
      ],
      '2': [
        // Spice Hub Menu
        FoodItem(
          id: 's1',
          name: 'Butter Chicken',
          description: 'Creamy tomato-based curry with tender chicken',
          price: 299.0,
          image: 'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?w=400',
          category: 'Main Course',
          isVeg: false,
          rating: 4.7,
          preparationTime: 25,
          restaurantId: restaurantId,
        ),
        FoodItem(
          id: 's2',
          name: 'Paneer Tikka Masala',
          description: 'Grilled paneer in rich tomato gravy',
          price: 249.0,
          image: 'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?w=400',
          category: 'Main Course',
          isVeg: true,
          rating: 4.6,
          preparationTime: 22,
          restaurantId: restaurantId,
        ),
        FoodItem(
          id: 's3',
          name: 'Garlic Naan',
          description: 'Soft bread with garlic and butter',
          price: 49.0,
          image: 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=400',
          category: 'Breads',
          isVeg: true,
          rating: 4.5,
          preparationTime: 10,
          restaurantId: restaurantId,
        ),
      ],
      '3': [
        // Pizza Corner Menu
        FoodItem(
          id: 'p1',
          name: 'Margherita Pizza',
          description: 'Classic pizza with tomato sauce, mozzarella, and basil',
          price: 299.0,
          image: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=400',
          category: 'Pizza',
          isVeg: true,
          rating: 4.6,
          preparationTime: 20,
          restaurantId: restaurantId,
        ),
        FoodItem(
          id: 'p2',
          name: 'Pepperoni Pizza',
          description: 'Loaded with pepperoni and cheese',
          price: 399.0,
          image: 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=400',
          category: 'Pizza',
          isVeg: false,
          rating: 4.7,
          preparationTime: 22,
          restaurantId: restaurantId,
        ),
      ],
    };

    return menusByRestaurant[restaurantId] ?? [];
  }
}
