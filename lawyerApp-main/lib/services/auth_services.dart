import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String?> clientSignUp({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String age,
    required String country,
  }) async {
    try {
      // 1. Create user in Firebase Auth
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // 2. Create client document in Firestore
      await _firestore.collection('clients').doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'name': name,
        'email': email,
        'phone': phone,
        'age': age,
        'country': country,
        'accountType': 'client',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'profileImage': '',
        'activeCases': 0,
        'totalCases': 0,
        'phoneVerified': false,
      });

      return null; // Success
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  // Client Sign In
  Future<String?> clientSignIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // Get current client data
  Future<Map<String, dynamic>?> getCurrentClientData() async {
    if (_auth.currentUser == null) return null;

    DocumentSnapshot doc = await _firestore
        .collection('clients')
        .doc(_auth.currentUser!.uid)
        .get();

    if (doc.exists) {
      return doc.data() as Map<String, dynamic>;
    }
    return null;
  }

  // Get current user data (works for both lawyer and client)
  Future<Map<String, dynamic>?> getCurrentUserData() async {
    if (_auth.currentUser == null) return null;

    final uid = _auth.currentUser!.uid;

    // Check if user is a lawyer
    final lawyerDoc = await _firestore.collection('lawyers').doc(uid).get();
    if (lawyerDoc.exists) {
      final data = lawyerDoc.data() as Map<String, dynamic>;
      return {...data, 'userType': 'lawyer'};
    }

    // Check if user is a client
    final clientDoc = await _firestore.collection('clients').doc(uid).get();
    if (clientDoc.exists) {
      final data = clientDoc.data() as Map<String, dynamic>;
      return {...data, 'userType': 'client'};
    }

    return null;
  }

  // Sign Out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Reset Password
  Future<String?> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // Lawyer Sign Up
  Future<String?> lawyerSignUp({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String barCouncilNumber,
    required String specialization,
    required String yearsOfPractice,
    String? lawFirm,
  }) async {
    try {
      // 1. Create user in Firebase Auth
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // 2. Create lawyer document in Firestore
      await _firestore.collection('lawyers').doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'name': name,
        'email': email,
        'phone': phone,
        'barCouncilNumber': barCouncilNumber,
        'specialization': specialization,
        'yearsOfPractice': yearsOfPractice,
        'lawFirm': lawFirm ?? '',
        'accountType': 'lawyer',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'profileImage': '',
        'activeCases': 0,
        'totalCases': 0,
        'rating': 0.0,
        'reviews': 0,
        // Removed isVerified field
      });

      return null; // Success
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  // Lawyer Sign In
  Future<String?> lawyerSignIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // Get current lawyer data
  Future<Map<String, dynamic>?> getCurrentLawyerData() async {
    if (_auth.currentUser == null) return null;

    DocumentSnapshot doc = await _firestore
        .collection('lawyers')
        .doc(_auth.currentUser!.uid)
        .get();

    if (doc.exists) {
      return doc.data() as Map<String, dynamic>;
    }
    return null;
  }

  // Sign Out

}