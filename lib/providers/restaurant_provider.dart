import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import '../models/food_item.dart';
import '../services/api_service.dart';

class RestaurantProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Restaurant> _restaurants = [];
  List<Restaurant> _filteredRestaurants = [];
  List<FoodItem> _menuItems = [];
  Restaurant? _selectedRestaurant;
  
  bool _isLoading = false;
  bool _isLoadingMenu = false;
  String? _error;
  String _searchQuery = '';
  List<String> _favoriteRestaurantIds = [];

  // Getters
  List<Restaurant> get restaurants => _filteredRestaurants.isEmpty && _searchQuery.isEmpty
      ? _restaurants
      : _filteredRestaurants;
  List<FoodItem> get menuItems => _menuItems;
  Restaurant? get selectedRestaurant => _selectedRestaurant;
  bool get isLoading => _isLoading;
  bool get isLoadingMenu => _isLoadingMenu;
  String? get error => _error;
  String get searchQuery => _searchQuery;
  List<Restaurant> get favoriteRestaurants =>
      _restaurants.where((r) => r.isFavorite).toList();

  // Fetch all restaurants
  Future<void> fetchRestaurants() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _restaurants = await _apiService.fetchRestaurants();
      
      // Update favorite status from local storage
      for (var restaurant in _restaurants) {
        if (_favoriteRestaurantIds.contains(restaurant.id)) {
          final index = _restaurants.indexOf(restaurant);
          _restaurants[index] = restaurant.copyWith(isFavorite: true);
        }
      }
      
      _filteredRestaurants = _restaurants;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fetch restaurant by ID
  Future<void> fetchRestaurantById(String id) async {
    try {
      _selectedRestaurant = await _apiService.fetchRestaurantById(id);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Fetch menu items for a restaurant
  Future<void> fetchMenuItems(String restaurantId) async {
    _isLoadingMenu = true;
    _error = null;
    notifyListeners();

    try {
      _menuItems = await _apiService.fetchMenuItems(restaurantId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoadingMenu = false;
      notifyListeners();
    }
  }

  // Search restaurants
  Future<void> searchRestaurants(String query) async {
    _searchQuery = query;

    if (query.isEmpty) {
      _filteredRestaurants = _restaurants;
    } else {
      try {
        _filteredRestaurants = await _apiService.searchRestaurants(query);
      } catch (e) {
        _error = e.toString();
      }
    }

    notifyListeners();
  }

  // Clear search
  void clearSearch() {
    _searchQuery = '';
    _filteredRestaurants = _restaurants;
    notifyListeners();
  }

  // Set selected restaurant
  void setSelectedRestaurant(Restaurant restaurant) {
    _selectedRestaurant = restaurant;
    notifyListeners();
  }

  // Toggle favorite
  void toggleFavorite(String restaurantId) {
    final index = _restaurants.indexWhere((r) => r.id == restaurantId);
    
    if (index >= 0) {
      final restaurant = _restaurants[index];
      final newFavoriteStatus = !restaurant.isFavorite;
      
      _restaurants[index] = restaurant.copyWith(isFavorite: newFavoriteStatus);
      
      if (newFavoriteStatus) {
        _favoriteRestaurantIds.add(restaurantId);
      } else {
        _favoriteRestaurantIds.remove(restaurantId);
      }
      
      // Update filtered list if search is active
      if (_searchQuery.isNotEmpty) {
        final filteredIndex = _filteredRestaurants.indexWhere((r) => r.id == restaurantId);
        if (filteredIndex >= 0) {
          _filteredRestaurants[filteredIndex] = _restaurants[index];
        }
      }
      
      notifyListeners();
      
      // TODO: Save to local storage
    }
  }

  // Check if restaurant is favorite
  bool isFavorite(String restaurantId) {
    return _favoriteRestaurantIds.contains(restaurantId);
  }

  // Filter by cuisine
  void filterByCuisine(String cuisine) {
    if (cuisine.isEmpty || cuisine == 'All') {
      _filteredRestaurants = _restaurants;
    } else {
      _filteredRestaurants = _restaurants
          .where((r) => r.cuisineTypes.contains(cuisine))
          .toList();
    }
    notifyListeners();
  }

  // Sort restaurants
  void sortRestaurants(String sortBy) {
    switch (sortBy) {
      case 'rating':
        _filteredRestaurants.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'deliveryTime':
        _filteredRestaurants.sort((a, b) => a.deliveryTime.compareTo(b.deliveryTime));
        break;
      case 'deliveryFee':
        _filteredRestaurants.sort((a, b) => a.deliveryFee.compareTo(b.deliveryFee));
        break;
      default:
        _filteredRestaurants = List.from(_restaurants);
    }
    notifyListeners();
  }

  // Get menu items by category
  Map<String, List<FoodItem>> getMenuItemsByCategory() {
    final Map<String, List<FoodItem>> categorizedItems = {};
    
    for (var item in _menuItems) {
      if (!categorizedItems.containsKey(item.category)) {
        categorizedItems[item.category] = [];
      }
      categorizedItems[item.category]!.add(item);
    }
    
    return categorizedItems;
  }

  // Refresh restaurants
  Future<void> refreshRestaurants() async {
    await fetchRestaurants();
  }
}
