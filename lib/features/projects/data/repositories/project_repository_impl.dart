import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/repositories/project_repository.dart';
import '../datasources/project_remote_datasource.dart';

/// See the note in `auth_repository_impl.dart` — connectivity is no longer
/// pre-checked with `internet_connection_checker`; Dio's own connection/
/// timeout errors (mapped to [AppException] in [DioConsumer]) are relied on
/// instead, since the pre-check gave false negatives on some emulators.
class ProjectRepositoryImpl implements ProjectRepository {
  final ProjectRemoteDataSource remoteDataSource;

  ProjectRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ProjectEntity>>> getProjects() async {
    try {
      final projects = await remoteDataSource.getProjects();
      return Right(projects);
    } on AppException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.statusCode));
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }
}
