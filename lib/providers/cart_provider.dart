import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/food_item.dart';
import '../models/restaurant.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];
  Restaurant? _selectedRestaurant;

  List<CartItem> get items => _items;
  Restaurant? get selectedRestaurant => _selectedRestaurant;
  int get itemCount => _items.length;
  bool get isEmpty => _items.isEmpty;
  bool get isNotEmpty => _items.isNotEmpty;

  // Calculate subtotal (sum of all items)
  double get subtotal {
    return _items.fold(0, (sum, item) => sum + item.totalPrice);
  }

  // Calculate tax (18% GST)
  double get tax {
    return subtotal * 0.18;
  }

  // Get delivery fee from restaurant
  double get deliveryFee {
    return _selectedRestaurant?.deliveryFee ?? 0.0;
  }

  // Calculate total amount
  double get totalAmount {
    return subtotal + tax + deliveryFee;
  }

  // Get total items quantity
  int get totalItemsQuantity {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  // Set selected restaurant
  void setRestaurant(Restaurant restaurant) {
    // If switching to a different restaurant, clear the cart
    if (_selectedRestaurant != null && _selectedRestaurant!.id != restaurant.id) {
      clearCart();
    }
    _selectedRestaurant = restaurant;
    notifyListeners();
  }

  // Add item to cart
  void addToCart(FoodItem foodItem, {String? specialInstructions}) {
    // Check if item already exists in cart
    final existingIndex = _items.indexWhere(
      (item) => item.foodItem.id == foodItem.id,
    );

    if (existingIndex >= 0) {
      // If exists, increase quantity
      _items[existingIndex].quantity++;
    } else {
      // If not exists, add new item
      _items.add(CartItem(
        foodItem: foodItem,
        quantity: 1,
        specialInstructions: specialInstructions,
      ));
    }

    notifyListeners();
  }

  // Remove item from cart
  void removeFromCart(String foodItemId) {
    _items.removeWhere((item) => item.foodItem.id == foodItemId);
    
    // If cart is empty, clear restaurant selection
    if (_items.isEmpty) {
      _selectedRestaurant = null;
    }
    
    notifyListeners();
  }

  // Increase quantity
  void increaseQuantity(String foodItemId) {
    final index = _items.indexWhere(
      (item) => item.foodItem.id == foodItemId,
    );

    if (index >= 0) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  // Decrease quantity
  void decreaseQuantity(String foodItemId) {
    final index = _items.indexWhere(
      (item) => item.foodItem.id == foodItemId,
    );

    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        // If quantity becomes 0, remove from cart
        removeFromCart(foodItemId);
      }
      notifyListeners();
    }
  }

  // Update special instructions
  void updateSpecialInstructions(String foodItemId, String instructions) {
    final index = _items.indexWhere(
      (item) => item.foodItem.id == foodItemId,
    );

    if (index >= 0) {
      _items[index] = _items[index].copyWith(
        specialInstructions: instructions,
      );
      notifyListeners();
    }
  }

  // Get quantity of a specific item
  int getItemQuantity(String foodItemId) {
    final item = _items.firstWhere(
      (item) => item.foodItem.id == foodItemId,
      orElse: () => CartItem(
        foodItem: FoodItem(
          id: '',
          name: '',
          description: '',
          price: 0,
          image: '',
          category: '',
          isVeg: true,
          rating: 0,
          preparationTime: 0,
          restaurantId: '',
        ),
        quantity: 0,
      ),
    );
    return item.quantity;
  }

  // Check if item exists in cart
  bool isInCart(String foodItemId) {
    return _items.any((item) => item.foodItem.id == foodItemId);
  }

  // Clear cart
  void clearCart() {
    _items.clear();
    _selectedRestaurant = null;
    notifyListeners();
  }

  // Get cart summary text
  String getCartSummary() {
    if (isEmpty) return 'Cart is empty';
    return '$itemCount item${itemCount > 1 ? 's' : ''} • ₹${totalAmount.toStringAsFixed(2)}';
  }
}
