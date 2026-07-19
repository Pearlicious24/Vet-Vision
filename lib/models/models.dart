import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String userId;
  final String branchId;
  final String firstName;
  final String lastName;
  final String username;
  final String gender;
  final String email;
  final String contactNumber;
  final String role; // Administrator | Staff | Customer
  final String status; // active | inactive
  final DateTime? createdAt;
  // Extra fields captured by the admin registration form mockup.
  // Optional because the original data dictionary didn't require them
  // for Staff-created accounts, only for self-registration flows.
  final DateTime? dateOfBirth;
  final String? homeAddress;

  UserModel({
    required this.userId,
    required this.branchId,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.gender,
    required this.email,
    required this.contactNumber,
    required this.role,
    required this.status,
    this.createdAt,
    this.dateOfBirth,
    this.homeAddress,
  });

  /// Builds a UserModel from a Firestore DocumentSnapshot.
  factory UserModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      userId: doc.id,
      branchId: data['branchId'] ?? '',
      firstName: data['firstName'] ?? '',
      lastName: data['lastName'] ?? '',
      username: data['username'] ?? '',
      gender: data['gender'] ?? '',
      email: data['email'] ?? '',
      contactNumber: data['contactNumber']?.toString() ?? '',
      role: data['role'] ?? '',
      status: data['status'] ?? 'active',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
      dateOfBirth: (data['dateOfBirth'] as Timestamp?)?.toDate(),
      homeAddress: data['homeAddress'],
    );
  }

  /// Converts this object into a Map that Firestore can store.
  /// Note: userId is NOT included because it is the document ID, not a field.
  Map<String, dynamic> toMap() {
    return {
      'branchId': branchId,
      'firstName': firstName,
      'lastName': lastName,
      'username': username,
      'gender': gender,
      'email': email,
      'contactNumber': contactNumber,
      'role': role,
      'status': status,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
      if (dateOfBirth != null) 'dateOfBirth': Timestamp.fromDate(dateOfBirth!),
      if (homeAddress != null) 'homeAddress': homeAddress,
    };
  }
}