import 'package:dartz/dartz.dart';
import '../error/failure.dart';

/// Base class for all Use Cases
/// [Type] = return type on success
/// [Params] = input parameters
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// Use this when a Use Case needs NO parameters
/// e.g. GetAllNotes doesn't need any input
class NoParams {
  const NoParams();
}