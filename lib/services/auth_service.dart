// import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  // final firebase_auth.FirebaseAuth _auth = firebase_auth.FirebaseAuth.instance;
  User? _currentUser;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  // Initialize auth state
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');
    if (userId != null) {
      // Load user data from local storage or API
      _currentUser = User(
        id: userId,
        name: prefs.getString('userName') ?? '',
        email: prefs.getString('userEmail') ?? '',
        phone: prefs.getString('userPhone'),
        address: prefs.getString('userAddress'),
      );
    }
  }

  // Sign up with email and password
  Future<User> signUpWithEmail({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    try {
      // Simulate Firebase Authentication
      await Future.delayed(const Duration(seconds: 1));
      
      // Create user object with generated ID
      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        phone: phone,
      );

      // Save to local storage
      await _saveUserToLocalStorage(user);
      _currentUser = user;

      return user;
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }

  // Sign in with email and password
  Future<User> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      // Simulate Firebase Authentication
      await Future.delayed(const Duration(seconds: 1));
      
      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: email.split('@')[0].toUpperCase(),
        email: email,
      );

      await _saveUserToLocalStorage(user);
      _currentUser = user;

      return user;
    } catch (e) {
      throw Exception('Sign in failed: $e');
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      // await _auth.signOut();
      await _clearUserFromLocalStorage();
      _currentUser = null;
    } catch (e) {
      throw Exception('Sign out failed: $e');
    }
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    try {
      // await _auth.sendPasswordResetEmail(email: email);
      await Future.delayed(const Duration(milliseconds: 500));
    } catch (e) {
      throw Exception('Password reset failed: $e');
    }
  }

  // Update user profile
  Future<User> updateProfile({
    String? name,
    String? phone,
    String? address,
    double? latitude,
    double? longitude,
  }) async {
    if (_currentUser == null) {
      throw Exception('No user logged in');
    }

    final updatedUser = _currentUser!.copyWith(
      name: name ?? _currentUser!.name,
      phone: phone ?? _currentUser!.phone,
      address: address ?? _currentUser!.address,
      latitude: latitude ?? _currentUser!.latitude,
      longitude: longitude ?? _currentUser!.longitude,
    );

    await _saveUserToLocalStorage(updatedUser);
    _currentUser = updatedUser;

    return updatedUser;
  }

  // Save user to local storage
  Future<void> _saveUserToLocalStorage(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userId', user.id);
    await prefs.setString('userName', user.name);
    await prefs.setString('userEmail', user.email);
    if (user.phone != null) {
      await prefs.setString('userPhone', user.phone!);
    }
    if (user.address != null) {
      await prefs.setString('userAddress', user.address!);
    }
  }

  // Clear user from local storage
  Future<void> _clearUserFromLocalStorage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userId');
    await prefs.remove('userName');
    await prefs.remove('userEmail');
    await prefs.remove('userPhone');
    await prefs.remove('userAddress');
  }

  // Handle Firebase Auth exceptions (Disabled - Firebase not configured)
  // String _handleAuthException(firebase_auth.FirebaseAuthException e) {
  //   switch (e.code) {
  //     case 'weak-password':
  //       return 'The password is too weak';
  //     case 'email-already-in-use':
  //       return 'An account already exists for this email';
  //     default:
  //       return 'Authentication failed: ${e.message}';
  //   }
  // }
}
