import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:flutter/material.dart';
import '../utils/constants.dart';

class PaymentService {
  static final PaymentService _instance = PaymentService._internal();
  factory PaymentService() => _instance;
  PaymentService._internal();

  late Razorpay _razorpay;
  Function(PaymentSuccessResponse)? _onSuccess;
  Function(PaymentFailureResponse)? _onFailure;

  // Initialize Razorpay
  void initialize() {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  // Open Razorpay checkout
  Future<void> openCheckout({
    required double amount,
    required String orderId,
    required String name,
    required String email,
    required String phone,
    String? description,
    required Function(PaymentSuccessResponse) onSuccess,
    required Function(PaymentFailureResponse) onFailure,
  }) async {
    _onSuccess = onSuccess;
    _onFailure = onFailure;

    var options = {
      'key': AppConstants.razorpayKeyId,
      'amount': (amount * 100).toInt(), // Amount in paise
      'name': AppConstants.appName,
      'order_id': orderId,
      'description': description ?? 'Food Order Payment',
      'timeout': 300, // 5 minutes
      'prefill': {
        'contact': phone,
        'email': email,
      },
      'theme': {
        'color': '#FF6B35',
      },
      'external': {
        'wallets': ['paytm', 'phonepe', 'gpay']
      }
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Error: $e');
      throw Exception('Failed to open payment: $e');
    }
  }

  // Handle payment success
  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    debugPrint('Payment Success: ${response.paymentId}');
    _onSuccess?.call(response);
  }

  // Handle payment error
  void _handlePaymentError(PaymentFailureResponse response) {
    debugPrint('Payment Error: ${response.code} - ${response.message}');
    _onFailure?.call(response);
  }

  // Handle external wallet
  void _handleExternalWallet(ExternalWalletResponse response) {
    debugPrint('External Wallet: ${response.walletName}');
  }

  // Dispose
  void dispose() {
    _razorpay.clear();
  }

  // Verify payment (backend integration required)
  Future<bool> verifyPayment({
    required String paymentId,
    required String orderId,
    required String signature,
  }) async {
    try {
      // TODO: Implement backend verification
      // Send paymentId, orderId, and signature to your backend
      // Backend should verify using Razorpay secret key
      
      await Future.delayed(const Duration(seconds: 1));
      return true; // Assume success for now
    } catch (e) {
      throw Exception('Payment verification failed: $e');
    }
  }

  // Create order ID (should be done from backend)
  Future<String> createOrderId(double amount) async {
    try {
      // TODO: Call your backend to create Razorpay order
      // Backend should use Razorpay Orders API
      
      await Future.delayed(const Duration(milliseconds: 500));
      return 'order_${DateTime.now().millisecondsSinceEpoch}';
    } catch (e) {
      throw Exception('Failed to create order: $e');
    }
  }
}
