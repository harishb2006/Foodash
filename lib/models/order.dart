import 'cart_item.dart';
import 'restaurant.dart';

enum OrderStatus {
  pending,
  confirmed,
  preparing,
  outForDelivery,
  delivered,
  cancelled,
}

class Order {
  final String id;
  final String userId;
  final Restaurant restaurant;
  final List<CartItem> items;
  final double subtotal;
  final double deliveryFee;
  final double tax;
  final double discount;
  final double totalAmount;
  final OrderStatus status;
  final String deliveryAddress;
  final double deliveryLatitude;
  final double deliveryLongitude;
  final String? paymentId;
  final String paymentMethod;
  final DateTime createdAt;
  final DateTime? estimatedDeliveryTime;
  final String? driverName;
  final String? driverPhone;
  final double? driverLatitude;
  final double? driverLongitude;

  Order({
    required this.id,
    required this.userId,
    required this.restaurant,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.tax,
    required this.discount,
    required this.totalAmount,
    required this.status,
    required this.deliveryAddress,
    required this.deliveryLatitude,
    required this.deliveryLongitude,
    this.paymentId,
    required this.paymentMethod,
    DateTime? createdAt,
    this.estimatedDeliveryTime,
    this.driverName,
    this.driverPhone,
    this.driverLatitude,
    this.driverLongitude,
  }) : createdAt = createdAt ?? DateTime.now();

  // From JSON
  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      restaurant: Restaurant.fromJson(json['restaurant']),
      items: (json['items'] as List)
          .map((item) => CartItem.fromJson(item))
          .toList(),
      subtotal: json['subtotal'] != null ? double.parse(json['subtotal'].toString()) : 0.0,
      deliveryFee: json['deliveryFee'] != null ? double.parse(json['deliveryFee'].toString()) : 0.0,
      tax: json['tax'] != null ? double.parse(json['tax'].toString()) : 0.0,
      discount: json['discount'] != null ? double.parse(json['discount'].toString()) : 0.0,
      totalAmount: json['totalAmount'] != null ? double.parse(json['totalAmount'].toString()) : 0.0,
      status: OrderStatus.values.firstWhere(
        (e) => e.toString() == 'OrderStatus.${json['status']}',
        orElse: () => OrderStatus.pending,
      ),
      deliveryAddress: json['deliveryAddress'] ?? '',
      deliveryLatitude: json['deliveryLatitude'] != null 
          ? double.parse(json['deliveryLatitude'].toString()) : 0.0,
      deliveryLongitude: json['deliveryLongitude'] != null 
          ? double.parse(json['deliveryLongitude'].toString()) : 0.0,
      paymentId: json['paymentId'],
      paymentMethod: json['paymentMethod'] ?? 'COD',
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
      estimatedDeliveryTime: json['estimatedDeliveryTime'] != null
          ? DateTime.parse(json['estimatedDeliveryTime'])
          : null,
      driverName: json['driverName'],
      driverPhone: json['driverPhone'],
      driverLatitude: json['driverLatitude'] != null 
          ? double.parse(json['driverLatitude'].toString()) : null,
      driverLongitude: json['driverLongitude'] != null 
          ? double.parse(json['driverLongitude'].toString()) : null,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'restaurant': restaurant.toJson(),
      'items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'deliveryFee': deliveryFee,
      'tax': tax,
      'discount': discount,
      'totalAmount': totalAmount,
      'status': status.toString().split('.').last,
      'deliveryAddress': deliveryAddress,
      'deliveryLatitude': deliveryLatitude,
      'deliveryLongitude': deliveryLongitude,
      'paymentId': paymentId,
      'paymentMethod': paymentMethod,
      'createdAt': createdAt.toIso8601String(),
      'estimatedDeliveryTime': estimatedDeliveryTime?.toIso8601String(),
      'driverName': driverName,
      'driverPhone': driverPhone,
      'driverLatitude': driverLatitude,
      'driverLongitude': driverLongitude,
    };
  }

  // Copy with
  Order copyWith({
    String? id,
    String? userId,
    Restaurant? restaurant,
    List<CartItem>? items,
    double? subtotal,
    double? deliveryFee,
    double? tax,
    double? discount,
    double? totalAmount,
    OrderStatus? status,
    String? deliveryAddress,
    double? deliveryLatitude,
    double? deliveryLongitude,
    String? paymentId,
    String? paymentMethod,
    DateTime? createdAt,
    DateTime? estimatedDeliveryTime,
    String? driverName,
    String? driverPhone,
    double? driverLatitude,
    double? driverLongitude,
  }) {
    return Order(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      restaurant: restaurant ?? this.restaurant,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      tax: tax ?? this.tax,
      discount: discount ?? this.discount,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      deliveryLatitude: deliveryLatitude ?? this.deliveryLatitude,
      deliveryLongitude: deliveryLongitude ?? this.deliveryLongitude,
      paymentId: paymentId ?? this.paymentId,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      createdAt: createdAt ?? this.createdAt,
      estimatedDeliveryTime: estimatedDeliveryTime ?? this.estimatedDeliveryTime,
      driverName: driverName ?? this.driverName,
      driverPhone: driverPhone ?? this.driverPhone,
      driverLatitude: driverLatitude ?? this.driverLatitude,
      driverLongitude: driverLongitude ?? this.driverLongitude,
    );
  }
}
