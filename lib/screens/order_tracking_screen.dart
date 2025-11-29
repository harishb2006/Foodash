import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/order.dart';
import '../utils/constants.dart';
import 'order_success_screen.dart';

class OrderTrackingScreen extends StatefulWidget {
  final Order order;

  const OrderTrackingScreen({
    super.key,
    required this.order,
  });

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  GoogleMapController? _mapController;
  late Order _order;
  Timer? _simulationTimer;
  int _simulationStep = 0;
  final int _totalSteps = 20;

  // Simulated driver location
  late LatLng _driverLocation;
  late LatLng _deliveryLocation;

  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};

  @override
  void initState() {
    super.initState();
    _order = widget.order;
    
    // Set delivery location
    _deliveryLocation = LatLng(
      widget.order.deliveryLatitude,
      widget.order.deliveryLongitude,
    );

    // Set initial driver location (restaurant location)
    _driverLocation = LatLng(
      widget.order.restaurant.latitude,
      widget.order.restaurant.longitude,
    );

    _initializeMarkers();
    _startOrderSimulation();
  }

  @override
  void dispose() {
    _simulationTimer?.cancel();
    _mapController?.dispose();
    super.dispose();
  }

  void _initializeMarkers() {
    _markers.clear();

    // Delivery location marker
    _markers.add(
      Marker(
        markerId: const MarkerId('delivery'),
        position: _deliveryLocation,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        infoWindow: const InfoWindow(title: 'Delivery Location'),
      ),
    );

    // Driver location marker
    _markers.add(
      Marker(
        markerId: const MarkerId('driver'),
        position: _driverLocation,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
        infoWindow: const InfoWindow(title: 'Delivery Partner'),
      ),
    );

    // Add polyline
    _polylines.add(
      Polyline(
        polylineId: const PolylineId('route'),
        points: [_driverLocation, _deliveryLocation],
        color: AppColors.primary,
        width: 4,
      ),
    );

    setState(() {});
  }

  void _startOrderSimulation() {
    // Simulate order status updates
    _simulationTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      _simulationStep++;

      if (_simulationStep <= _totalSteps) {
        // Update driver location (move towards delivery location)
        final latStep = (_deliveryLocation.latitude - _order.restaurant.latitude) / _totalSteps;
        final lngStep = (_deliveryLocation.longitude - _order.restaurant.longitude) / _totalSteps;

        setState(() {
          _driverLocation = LatLng(
            _order.restaurant.latitude + (latStep * _simulationStep),
            _order.restaurant.longitude + (lngStep * _simulationStep),
          );
          _initializeMarkers();
        });

        // Update order status
        if (_simulationStep == 2) {
          setState(() {
            _order = _order.copyWith(status: OrderStatus.confirmed);
          });
        } else if (_simulationStep == 5) {
          setState(() {
            _order = _order.copyWith(status: OrderStatus.preparing);
          });
        } else if (_simulationStep == 10) {
          setState(() {
            _order = _order.copyWith(
              status: OrderStatus.outForDelivery,
              driverName: 'Rahul Kumar',
              driverPhone: '+91 9876543210',
            );
          });
        }

        // Move camera to driver
        _mapController?.animateCamera(
          CameraUpdate.newLatLng(_driverLocation),
        );
      } else {
        // Order delivered
        timer.cancel();
        setState(() {
          _order = _order.copyWith(status: OrderStatus.delivered);
        });

        // Navigate to success screen
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => OrderSuccessScreen(order: _order),
              ),
            );
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Track Order'),
        actions: [
          IconButton(
            icon: const Icon(Icons.phone),
            onPressed: _order.driverPhone != null
                ? () {
                    // TODO: Make phone call
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Calling ${_order.driverPhone}...'),
                      ),
                    );
                  }
                : null,
          ),
        ],
      ),
      body: Stack(
        children: [
          // Google Map
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _driverLocation,
              zoom: 14,
            ),
            markers: _markers,
            polylines: _polylines,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            zoomControlsEnabled: false,
            onMapCreated: (controller) {
              _mapController = controller;
            },
          ),

          // Order Status Card
          Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _getStatusIcon(),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _getStatusText(),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.dark,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _getStatusSubtext(),
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // Driver Info (if out for delivery)
                    if (_order.status == OrderStatus.outForDelivery &&
                        _order.driverName != null) ...[
                      const Divider(height: 24),
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: AppColors.primary.withOpacity(0.1),
                            child: const Icon(
                              Icons.delivery_dining,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _order.driverName!,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                const Text(
                                  'Delivery Partner',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.phone),
                            color: AppColors.primary,
                            onPressed: () {
                              // TODO: Make phone call
                            },
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),

          // Order Details Bottom Sheet
          DraggableScrollableSheet(
            initialChildSize: 0.35,
            minChildSize: 0.35,
            maxChildSize: 0.8,
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, -2),
                    ),
                  ],
                ),
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(16),
                  children: [
                    // Drag Handle
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.grey.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Restaurant Info
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            _order.restaurant.imageUrl,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 60,
                                height: 60,
                                color: AppColors.grey.withOpacity(0.3),
                                child: const Icon(Icons.restaurant, size: 30),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _order.restaurant.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Order #${_order.id.substring(0, 8).toUpperCase()}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),

                    // Order Items
                    const Text(
                      'Order Items',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ..._order.items.map((item) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  '${item.quantity}x ${item.foodItem.name}',
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ),
                              Text(
                                '₹${item.totalPrice.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        )),
                    const Divider(height: 24),

                    // Bill Details
                    _buildBillRow('Subtotal', _order.subtotal),
                    const SizedBox(height: 8),
                    _buildBillRow('Delivery Fee', _order.deliveryFee),
                    const SizedBox(height: 8),
                    _buildBillRow('Taxes & Charges', _order.tax),
                    const Divider(height: 16),
                    _buildBillRow('Total Paid', _order.totalAmount,
                        isTotal: true),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _getStatusIcon() {
    switch (_order.status) {
      case OrderStatus.pending:
      case OrderStatus.confirmed:
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.warning.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.receipt,
            color: AppColors.warning,
            size: 28,
          ),
        );
      case OrderStatus.preparing:
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.secondary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.restaurant,
            color: AppColors.secondary,
            size: 28,
          ),
        );
      case OrderStatus.outForDelivery:
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.delivery_dining,
            color: AppColors.primary,
            size: 28,
          ),
        );
      case OrderStatus.delivered:
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.success.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.check_circle,
            color: AppColors.success,
            size: 28,
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  String _getStatusText() {
    switch (_order.status) {
      case OrderStatus.pending:
        return 'Order Placed';
      case OrderStatus.confirmed:
        return 'Order Confirmed';
      case OrderStatus.preparing:
        return 'Preparing Your Food';
      case OrderStatus.outForDelivery:
        return 'Out for Delivery';
      case OrderStatus.delivered:
        return 'Delivered';
      default:
        return 'Unknown Status';
    }
  }

  String _getStatusSubtext() {
    switch (_order.status) {
      case OrderStatus.pending:
        return 'Waiting for restaurant confirmation';
      case OrderStatus.confirmed:
        return 'Your order has been confirmed';
      case OrderStatus.preparing:
        return 'Chef is preparing your delicious meal';
      case OrderStatus.outForDelivery:
        return 'Your order is on the way';
      case OrderStatus.delivered:
        return 'Enjoy your meal!';
      default:
        return '';
    }
  }

  Widget _buildBillRow(String label, double amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isTotal ? AppColors.dark : AppColors.grey,
          ),
        ),
        Text(
          '₹${amount.toStringAsFixed(0)}',
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
            color: isTotal ? AppColors.primary : AppColors.dark,
          ),
        ),
      ],
    );
  }
}
