import 'package:flutter/material.dart';

/// -----------------------------------------------------------------------
/// GLOBAL CONSTANTS
/// This file has NO imports from other app files, which is intentional.
/// It sits at the "bottom" of the dependency chain so that ANY other file
/// (models, services, screens) can import it without creating a circular
/// import (a file importing another file that eventually imports it back).
/// -----------------------------------------------------------------------

/// Firestore collection names.
/// Using constants instead of typing 'users', 'sales', etc. everywhere
/// prevents typos like 'branchs' vs 'branches' from breaking queries.
class FirestoreCollections {
  static const String users = 'users';
  static const String branches = 'branches';
  static const String inventory = 'inventory';
  static const String sales = 'sales';
  static const String services = 'services';
  static const String products = 'products';
  static const String pets = 'pets';
  static const String medicalRecords = 'medicalRecords';
  static const String notification = 'notification';
}

/// Role-Based Access Control (RBAC) role strings.
/// These MUST exactly match the "role" field value stored in Firestore's
/// 'users' collection, since AuthProvider compares against these.
class UserRoles {
  static const String admin = 'Administrator';
  static const String staff = 'Staff';
  static const String customer = 'Customer';
}

/// Palette matched directly to the VET Vision admin portal mockups:
/// green sidebar-active/primary-button color, light gray app background,
/// white cards, red for low-stock/danger states, amber for "moderate".
class AppColors {
  static const Color primary = Color(0xFF1E7A46); // sidebar active / buttons
  static const Color primaryLight = Color(0xFFE7F5EC); // pill/badge backgrounds
  static const Color secondary = Color(0xFF1565C0);
  static const Color danger = Color(0xFFC62828);
  static const Color dangerLight = Color(0xFFFCE8E8);
  static const Color warning = Color(0xFFB9770E);
  static const Color warningLight = Color(0xFFFDF3E3);
  static const Color background = Color(0xFFF5F7FA); // page background
  static const Color sidebarBg = Color(0xFFFFFFFF);
  static const Color cardBorder = Color(0xFFE5E9EF);
  static const Color textPrimary = Color(0xFF1A1D1F);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color link = Color(0xFF1D6FBD);
}