import 'package:flutter/material.dart';
import 'package:vet_vision/dashboard.dart';
import 'package:vet_vision/main.dart';
import 'package:vet_vision/register_screen.dart';

/// -----------------------------------------------------------------------
/// APP ROUTES
/// -----------------------------------------------------------------------
/// Route NAMES are defined as string constants here, and every screen's
/// widget is mapped to its name in `routes`. This file is imported by
/// main.dart (to register the routes) AND by any screen that needs to
/// navigate (e.g. the sidebar uses AppRoutes.inventory).
class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';

  // Admin portal (sidebar order)
  static const String adminDashboard = '/admin/dashboard';
  static const String salesAnalytics = '/admin/sales-analytics';
  static const String inventory = '/admin/inventory';
  static const String forecasting = '/admin/forecasting';
  static const String reports = '/admin/reports';
  static const String patients = '/admin/patients';
  static const String userManagement = '/admin/user-management';
  static const String systemSettings = '/admin/system-settings';

  // Other roles
  static const String staffDashboard = '/staff-dashboard';
  static const String customerDashboard = '/customer-dashboard';

  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginScreen(),
    register: (context) => const RegisterScreen(),

    adminDashboard: (context) => const AdminDashboard(),
  };
}