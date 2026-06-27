import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

class GetProjectsUseCase {
  final ProjectRepository repository;
  GetProjectsUseCase(this.repository);

  Future<Either<Failure, List<ProjectEntity>>> call() => repository.getProjects();
}
