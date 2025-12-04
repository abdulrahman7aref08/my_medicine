// lib/src/core/errors/failures.dart

import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure(String message) : super(message);
}

class CacheFailure extends Failure {
  const CacheFailure(String message) : super(message);
}

// 👈 الإضافات الضرورية
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure(String message) : super(message);
}

class NoConnectionFailure extends Failure {
  const NoConnectionFailure(String message) : super(message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(String message) : super(message);
}


