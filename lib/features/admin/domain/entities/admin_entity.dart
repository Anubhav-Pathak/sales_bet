import 'package:equatable/equatable.dart';

class AdminEntity extends Equatable {
  final String id;
  final String email;
  final String displayName;
  final String role;
  final List<String> permissions;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;

  const AdminEntity({
    required this.id,
    required this.email,
    required this.displayName,
    required this.role,
    required this.permissions,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
  });

  @override
  List<Object?> get props => [
        id,
        email,
        displayName,
        role,
        permissions,
        createdAt,
        updatedAt,
        isActive,
      ];

  AdminEntity copyWith({
    String? id,
    String? email,
    String? displayName,
    String? role,
    List<String>? permissions,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  }) {
    return AdminEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      permissions: permissions ?? this.permissions,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
    );
  }
}
