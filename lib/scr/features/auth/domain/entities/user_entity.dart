// lib/src/features/auth/domain/entities/user_entity.dart

import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String userId;
  final String email;
  final String fullName;
  final String? authToken; // الرمز المستخدم لتوثيق الجلسة (من ERPNext)

  const UserEntity({
    required this.userId,
    required this.email,
    required this.fullName,
    this.authToken,
  });

  @override
  List<Object?> get props => [userId, email, fullName, authToken];
}
