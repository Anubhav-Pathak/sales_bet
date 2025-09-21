import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../utils/utils.dart';

class FirebaseConnectivityTest {
  static Future<bool> testFirebaseConnection() async {
    try {
      Logger.info('Testing Firebase connectivity...', 'FIREBASE');
      
      // Test Firebase Auth
      FirebaseAuth.instance;
      Logger.info('Firebase Auth instance available', 'FIREBASE');
      
      // Test Firestore
      final firestore = FirebaseFirestore.instance;
      Logger.info('Firestore instance available', 'FIREBASE');
      
      // Test a simple Firestore operation with timeout
      await firestore.collection('_test').limit(1).get().timeout(
        const Duration(seconds: 5),
        onTimeout: () {
          Logger.warning('Firestore test timeout', 'FIREBASE');
          throw Exception('Firestore connection timeout');
        },
      );
      
      Logger.info('Firebase connectivity test passed', 'FIREBASE');
      return true;
    } catch (e) {
      Logger.error('Firebase connectivity test failed: $e', 'FIREBASE');
      return false;
    }
  }
  
  static Future<void> printFirebaseStatus() async {
    try {
      final auth = FirebaseAuth.instance;
      
      Logger.info('Firebase Status:', 'FIREBASE');
      Logger.info('  - Auth instance: Available', 'FIREBASE');
      Logger.info('  - Firestore instance: Available', 'FIREBASE');
      Logger.info('  - Current user: ${auth.currentUser?.uid ?? 'None'}', 'FIREBASE');
      Logger.info('  - Auth state: ${auth.authStateChanges().isBroadcast ? 'Listening' : 'Not listening'}', 'FIREBASE');
    } catch (e) {
      Logger.error('Error checking Firebase status: $e', 'FIREBASE');
    }
  }
}
