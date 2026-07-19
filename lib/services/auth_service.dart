import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/models.dart'; // <-- barrel import: pulls in UserModel
import '../utils/constants.dart';

/// -----------------------------------------------------------------------
/// AUTH SERVICE
/// -----------------------------------------------------------------------
/// This class is the ONLY place in the whole app that talks directly to
/// FirebaseAuth. Screens never call FirebaseAuth.instance themselves —
/// they call methods on this class instead. This is called the
/// "service layer" pattern:
///
///   UI (screens) --> Provider (state) --> Service (Firebase calls)
///
/// Why bother? Because if Firebase's API changes, or you swap
/// FirebaseAuth for a different auth system later, you only edit THIS
/// file — not every screen in the app.
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Currently signed-in Firebase user (null if signed out).
  User? get currentFirebaseUser => _auth.currentUser;

  /// Fires every time the sign-in state changes (used by AuthProvider
  /// to automatically redirect between login screen and dashboards).
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// LOGIN
  /// Step 1: Verify email/password with Firebase Authentication.
  /// Step 2: Fetch the matching 'users' document to know the person's role.
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final uid = credential.user!.uid;
    final doc = await _firestore
        .collection(FirestoreCollections.users)
        .doc(uid)
        .get();

    if (!doc.exists) {
      throw Exception(
          'No profile found for this account. Contact an administrator.');
    }

    final user = UserModel.fromDocument(doc);

    if (user.status != 'active') {
      await _auth.signOut();
      throw Exception('This account has been deactivated.');
    }

    return user;
  }

  /// REGISTER (used by the Customer self-registration portal, and by
  /// Staff/Admin to create new Staff/Customer accounts).
  Future<UserModel> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String username,
    required String gender,
    required String contactNumber,
    required String branchId,
    String role = UserRoles.customer,
    DateTime? dateOfBirth,
    String? homeAddress,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final newUser = UserModel(
      userId: credential.user!.uid,
      branchId: branchId,
      firstName: firstName,
      lastName: lastName,
      username: username,
      gender: gender,
      email: email,
      contactNumber: contactNumber,
      role: role,
      status: 'active',
      dateOfBirth: dateOfBirth,
      homeAddress: homeAddress,
    );

    // Write the matching Firestore profile document using the SAME id
    // as the Firebase Auth uid. This 1-to-1 id match is what lets
    // signIn() find the right document above.
    await _firestore
        .collection(FirestoreCollections.users)
        .doc(newUser.userId)
        .set(newUser.toMap());

    return newUser;
  }

  Future<void> signOut() => _auth.signOut();

  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email);
}