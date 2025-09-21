import '../../features/auth/domain/entities/user.dart';
import '../../features/auth/data/models/user_model.dart';
import '../utils/utils.dart';

class MockAuthService {
  static const String _mockUserId = 'mock_user_123';
  static const String _mockEmail = 'test@example.com';
  static const String _mockDisplayName = 'Test User';
  
  static Future<UserEntity> mockLogin({
    required String email,
    required String password,
  }) async {
    ModuleLogger.authLoginAttempt('Mock: $email');
    
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Simple validation
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password are required');
    }
    
    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters');
    }
    
    // Create mock user
    final now = DateTime.now();
    final mockUser = UserModel(
      uid: _mockUserId,
      email: email,
      displayName: _mockDisplayName,
      photoUrl: '',
      createdAt: now,
      updatedAt: now,
      isEmailVerified: true,
    );
    
    ModuleLogger.authLoginSuccess('Mock: $_mockUserId');
    return mockUser;
  }
  
  static Future<UserEntity?> getCurrentUser() async {
    ModuleLogger.authGetCurrentUserAttempt();
    
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Return mock user if "logged in"
    final now = DateTime.now();
    final user = UserModel(
      uid: _mockUserId,
      email: _mockEmail,
      displayName: _mockDisplayName,
      photoUrl: '',
      createdAt: now,
      updatedAt: now,
      isEmailVerified: true,
    );
    
    ModuleLogger.authGetCurrentUserSuccess(_mockUserId);
    return user;
  }
  
  static Future<void> mockLogout() async {
    ModuleLogger.authLogoutAttempt();
    await Future.delayed(const Duration(milliseconds: 500));
    ModuleLogger.authLogoutSuccess();
  }
  
  static Future<UserEntity> mockRegister({
    required String email,
    required String password,
    String? displayName,
  }) async {
    ModuleLogger.authRegisterAttempt('Mock: $email');
    
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Simple validation
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password are required');
    }
    
    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters');
    }
    
    // Create mock user
    final now = DateTime.now();
    final mockUser = UserModel(
      uid: _mockUserId,
      email: email,
      displayName: displayName ?? _mockDisplayName,
      photoUrl: '',
      createdAt: now,
      updatedAt: now,
      isEmailVerified: false,
    );
    
    ModuleLogger.authRegisterSuccess('Mock: $_mockUserId');
    return mockUser;
  }
}
