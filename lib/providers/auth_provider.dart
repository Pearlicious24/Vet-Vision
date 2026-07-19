import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/auth_service.dart';

/// -----------------------------------------------------------------------
/// AUTH PROVIDER
/// -----------------------------------------------------------------------
/// This is the "state management" layer the documentation refers to
/// (Provider package). It sits between the UI and AuthService:
///
///   LoginScreen  --calls-->  AuthProvider.login()
///   AuthProvider --calls-->  AuthService.signIn()
///   AuthService  --calls-->  FirebaseAuth + Firestore
///
/// AuthProvider extends ChangeNotifier. Calling notifyListeners() tells
/// every widget listening to this provider ("watching" it) to rebuild
/// automatically — this is how, for example, the whole app instantly
/// knows to show the Admin dashboard vs. the Customer portal the moment
/// login succeeds, without manually passing the user down through every
/// widget constructor.
class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _currentUser != null;

  /// Convenience getters the UI/routing layer uses to decide which
  /// dashboard to show — this IS the RBAC check at the app level.
  bool get isAdmin => _currentUser?.role == 'Administrator';
  bool get isStaff => _currentUser?.role == 'Staff';
  bool get isCustomer => _currentUser?.role == 'Customer';

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners(); // tell the UI to show a loading spinner

    try {
      final user = await _authService.signIn(email: email, password: password);
      _currentUser = user;
      _isLoading = false;
      notifyListeners(); // tell the UI login succeeded -> rebuild/navigate
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _isLoading = false;
      notifyListeners(); // tell the UI to show the error message
      return false;
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String username,
    required String gender,
    required String contactNumber,
    required String branchId,
    String role = 'Customer',
    DateTime? dateOfBirth,
    String? homeAddress,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = await _authService.register(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        username: username,
        gender: gender,
        contactNumber: contactNumber,
        branchId: branchId,
        role: role,
        dateOfBirth: dateOfBirth,
        homeAddress: homeAddress,
      );
      _currentUser = user;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Sends a password-reset email. Kept on the provider (not exposing
  /// AuthService directly to screens) so LoginScreen never touches
  /// Firebase-flavored code, only AuthProvider methods.
  Future<void> resetPassword(String email) => _authService.sendPasswordReset(email);

  Future<void> logout() async {
    await _authService.signOut();
    _currentUser = null;
    notifyListeners(); // tell the UI to bounce back to the login screen
  }
}