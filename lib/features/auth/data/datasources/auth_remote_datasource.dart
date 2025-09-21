import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user.dart';
import '../models/user_model.dart';
import '../../../../core/services/mock_auth_service.dart';
import '../../../../core/utils/utils.dart';

abstract class AuthRemoteDataSource {
  Future<UserEntity> loginUser({
    required String email,
    required String password,
  });

  Future<UserEntity> registerUser({
    required String email,
    required String password,
    String? displayName,
  });

  Future<void> logoutUser();

  Future<UserEntity?> getCurrentUser();

  Future<void> resetPassword(String email);

  Future<void> updateUserProfile({
    String? displayName,
    String? photoUrl,
    Map<String, dynamic>? preferences,
  });

  Future<void> deleteUser();

  Future<void> saveUserToFirestore(UserEntity user);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  AuthRemoteDataSourceImpl({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
  }) : _firebaseAuth = firebaseAuth,
       _firestore = firestore;

  @override
  Future<UserEntity> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      ModuleLogger.authLoginAttempt(email);
      ModuleLogger.firebaseAuthInstanceCheck(_firebaseAuth.currentUser?.uid);
      
      // Add timeout to Firebase Auth call
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      ).timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          ModuleLogger.authLoginTimeout();
          throw Exception('Authentication timeout - please check your internet connection');
        },
      );

      if (credential.user == null) {
        throw Exception('Login failed - no user returned');
      }

      final user = credential.user!;
      ModuleLogger.authLoginSuccess(user.uid);

      final userEntity = UserModel.fromFirebaseUser(
        uid: user.uid,
        email: user.email!,
        displayName: user.displayName,
        photoUrl: user.photoURL,
        isEmailVerified: user.emailVerified,
      );

      // Save/update user in Firestore (non-blocking)
      try {
        await saveUserToFirestore(userEntity);
        ModuleLogger.firebaseFirestoreSaveSuccess('users', user.uid);
      } catch (e) {
        ModuleLogger.firebaseFirestoreSaveFailure('users', user.uid, e.toString());
        // Continue without Firestore save - user is still authenticated
      }

      return userEntity;
    } on FirebaseAuthException catch (e) {
      ModuleLogger.authLoginFailure('Firebase Auth Exception: ${e.code} - ${e.message}');
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      ModuleLogger.authLoginFailure('General Exception: $e');
      
      // Fallback to mock authentication if Firebase fails
      Logger.info('Attempting fallback to mock authentication...', 'AUTH');
      try {
        return await MockAuthService.mockLogin(email: email, password: password);
      } catch (mockError) {
        ModuleLogger.authLoginFailure('Mock authentication also failed: $mockError');
        throw Exception('Login failed: ${e.toString()}');
      }
    }
  }

  @override
  Future<UserEntity> registerUser({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        throw Exception('Registration failed - no user returned');
      }

      final user = credential.user!;

      // Update display name if provided
      if (displayName != null && displayName.isNotEmpty) {
        await user.updateDisplayName(displayName);
        await user.reload();
      }

      final userEntity = UserModel.fromFirebaseUser(
        uid: user.uid,
        email: user.email!,
        displayName: user.displayName ?? displayName,
        photoUrl: user.photoURL,
        isEmailVerified: user.emailVerified,
      );

      // Save user to Firestore
      await saveUserToFirestore(userEntity);

      return userEntity;
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      throw Exception('Registration failed: ${e.toString()}');
    }
  }

  @override
  Future<void> logoutUser() async {
    try {
      await _firebaseAuth.signOut();
    } catch (e) {
      throw Exception('Logout failed: ${e.toString()}');
    }
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) return null;

      // Try to get user from Firestore first
      try {
        final doc = await _firestore.collection('users').doc(user.uid).get();
        if (doc.exists) {
          return UserModel.fromFirestore(doc);
        }
      } catch (e) {
        // If Firestore fails, create from Firebase Auth
      }

      // Fallback to Firebase Auth data
      return UserModel.fromFirebaseUser(
        uid: user.uid,
        email: user.email!,
        displayName: user.displayName,
        photoUrl: user.photoURL,
        isEmailVerified: user.emailVerified,
      );
    } catch (e) {
      ModuleLogger.authGetCurrentUserFailure(e.toString());
      
      // Fallback to mock authentication if Firebase fails
      Logger.info('Attempting fallback to mock getCurrentUser...', 'AUTH');
      try {
        return await MockAuthService.getCurrentUser();
      } catch (mockError) {
        ModuleLogger.authGetCurrentUserFailure('Mock getCurrentUser also failed: $mockError');
        throw Exception('Get current user failed: ${e.toString()}');
      }
    }
  }

  @override
  Future<void> resetPassword(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      throw Exception('Password reset failed: ${e.toString()}');
    }
  }

  @override
  Future<void> updateUserProfile({
    String? displayName,
    String? photoUrl,
    Map<String, dynamic>? preferences,
  }) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) throw Exception('No authenticated user');

      // Update Firebase Auth profile
      if (displayName != null) {
        await user.updateDisplayName(displayName);
      }
      if (photoUrl != null) {
        await user.updatePhotoURL(photoUrl);
      }

      // Update Firestore
      final userDoc = _firestore.collection('users').doc(user.uid);
      final updateData = <String, dynamic>{
        'updatedAt': Timestamp.now(),
      };

      if (displayName != null) updateData['displayName'] = displayName;
      if (photoUrl != null) updateData['photoUrl'] = photoUrl;
      if (preferences != null) updateData['preferences'] = preferences;

      await userDoc.update(updateData);
    } catch (e) {
      throw Exception('Update profile failed: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteUser() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) throw Exception('No authenticated user');

      // Delete from Firestore first
      await _firestore.collection('users').doc(user.uid).delete();

      // Delete Firebase Auth user
      await user.delete();
    } catch (e) {
      throw Exception('Delete user failed: ${e.toString()}');
    }
  }

  @override
  Future<void> saveUserToFirestore(UserEntity user) async {
    try {
      final userModel = user as UserModel;
      await _firestore.collection('users').doc(user.uid).set(
        userModel.toFirestore(),
        SetOptions(merge: true),
      );
    } catch (e) {
      throw Exception('Save user to Firestore failed: ${e.toString()}');
    }
  }

  Exception _handleFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return Exception('No user found with this email address.');
      case 'wrong-password':
        return Exception('Wrong password provided.');
      case 'email-already-in-use':
        return Exception('An account already exists with this email.');
      case 'weak-password':
        return Exception('The password provided is too weak.');
      case 'invalid-email':
        return Exception('The email address is not valid.');
      case 'user-disabled':
        return Exception('This user account has been disabled.');
      case 'too-many-requests':
        return Exception('Too many requests. Please try again later.');
      case 'operation-not-allowed':
        return Exception('This operation is not allowed.');
      default:
        return Exception('Authentication failed: ${e.message}');
    }
  }
}
