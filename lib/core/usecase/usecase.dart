import 'package:dartz/dartz.dart';

import '../errors/failure.dart';

/// Base UseCase class (kept for reference / future use-cases that take a
/// single bundled parameter object). Most use-cases in this app expose
/// their own typed `call(...)` signature instead, since named parameters
/// read more clearly at the call site than a generic Params object.
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

class NoParams {
  const NoParams();
}
