/// Base failure type for clean error handling across domain and data layers.
sealed class Failure {
  const Failure(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Failure representing a local storage or datasource error.
final class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// Failure representing invalid user input.
final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

/// Failure representing an unexpected application error.
final class UnexpectedFailure extends Failure {
  const UnexpectedFailure(super.message);
}
