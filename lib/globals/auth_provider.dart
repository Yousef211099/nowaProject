import 'package:flutter/material.dart';
import 'package:a/models/user_model.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:a/user_role.dart';
import 'package:provider/provider.dart';

@NowaGenerated()
class AuthProvider extends ChangeNotifier {
  AuthProvider();

  factory AuthProvider.of(BuildContext context) {
    return Provider.of<AuthProvider>(context, listen: false);
  }

  UserModel? _currentUser;

  bool _isLoading = false;

  String? _errorMessage;

  UserModel? get currentUser {
    return _currentUser;
  }

  bool get isLoading {
    return _isLoading;
  }

  String? get errorMessage {
    return _errorMessage;
  }

  bool get isAuthenticated {
    return _currentUser != null;
  }

  bool get isProvider {
    return _currentUser?.role == UserRole.provider ||
        _currentUser?.role == UserRole.both;
  }

  bool get isCustomer {
    return _currentUser?.role == UserRole.customer ||
        _currentUser?.role == UserRole.both;
  }

  /// Sign up new user
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
    required UserRole role,
    String? city,
    String? area,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await Future.delayed(const Duration(seconds: 1));
      _currentUser = UserModel(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        fullName: fullName,
        phoneNumber: phoneNumber,
        role: role,
        createdAt: DateTime.now(),
        city: city,
        area: area,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Sign in existing user
  Future<bool> signIn({required String email, required String password}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await Future.delayed(const Duration(seconds: 1));
      _currentUser = UserModel(
        id: 'user_1',
        email: email,
        fullName: 'Test User',
        phoneNumber: '+962789123456',
        role: UserRole.both,
        createdAt: DateTime.now(),
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Sign out current user
  Future<void> signOut() async {
    _isLoading = true;
    notifyListeners();
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      _currentUser = null;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Update user profile
  Future<bool> updateProfile({
    String? fullName,
    String? phoneNumber,
    String? bio,
    String? city,
    String? area,
    String? profileImageUrl,
  }) async {
    if (_currentUser == null) {
      return false;
    }
    _isLoading = true;
    notifyListeners();
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      _currentUser = _currentUser?.copyWith(
        fullName: fullName ?? _currentUser?.fullName,
        phoneNumber: phoneNumber ?? _currentUser?.phoneNumber,
        bio: bio ?? _currentUser?.bio,
        city: city ?? _currentUser?.city,
        area: area ?? _currentUser?.area,
        profileImageUrl: profileImageUrl ?? _currentUser?.profileImageUrl,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Check and restore auth session
  Future<void> checkAuthSession() async {
    _isLoading = true;
    notifyListeners();
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
