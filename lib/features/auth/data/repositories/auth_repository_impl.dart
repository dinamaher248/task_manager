import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

/// NOTE: connectivity is no longer pre-checked with `internet_connection_checker`
/// before each request — that package pings fixed lookup hosts (Google/Cloudflare
/// DNS) and gives unreliable false negatives on several Android emulators even
/// when the device genuinely has internet access. Instead we let Dio attempt
/// the real request and rely on [DioConsumer] to translate any actual
/// connection/timeout failure into a [NetworkException]/[TimeoutException],
/// which is mapped to the right [Failure] below. This is both more accurate
/// and removes one more moving part that could fail independently of the
/// actual API call.
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final user = await remoteDataSource.login(email: email, password: password);
      await localDataSource.cacheUser(user);
      return Right(user);
    } on AppException catch (e) {
      return Left(_mapException(e));
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failure, UserEntity>> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final user = await remoteDataSource.register(
        fullName: fullName,
        email: email,
        password: password,
      );
      await localDataSource.cacheUser(user);
      return Right(user);
    } on AppException catch (e) {
      return Left(_mapException(e));
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }

  @override
  Future<UserEntity?> getCachedUser() => localDataSource.getCachedUser();

  @override
  Future<void> logout() => localDataSource.clear();

  Failure _mapException(AppException e) {
    if (e is ValidationException) {
      return ValidationFailure(message: e.message, errors: e.errors);
    }
    if (e is UnauthorizedException) return UnauthorizedFailure(message: e.message);
    if (e is NotFoundException) return NotFoundFailure(message: e.message);
    if (e is TimeoutException) return TimeoutFailure(message: e.message);
    if (e is NetworkException) return NetworkFailure(message: e.message);
    return ServerFailure(message: e.message, code: e.statusCode);
  }
}
