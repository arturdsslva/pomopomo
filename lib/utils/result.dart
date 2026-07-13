sealed class Result<T> {
  const Result();

  factory Result.ok(T value) => Ok(value);
  factory Result.err(Exception err) => Err(err);
}

final class Ok<T> extends Result<T> {
  final T value;

  const Ok(this.value);

  @override
  String toString() => 'Result<$T>.ok($value)';
}

final class Err<T> extends Result<T> {
  final Exception err;

  const Err(this.err);

  @override
  String toString() => 'Result<$T>.err($err)';
}

extension ResultCast<T> on Result<T> {
  Ok<T> get asOk => this as Ok<T>;
  Err get asErr => this as Err<T>;
}
