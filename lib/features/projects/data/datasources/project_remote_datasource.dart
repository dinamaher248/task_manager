import '../../../../core/api/api_consumer.dart';
import '../../../../core/constants/server_strings.dart';
import '../models/project_model.dart';

abstract class ProjectRemoteDataSource {
  Future<List<ProjectModel>> getProjects();
}

/// Pulls from JSONPlaceholder `/posts` and maps each post into a SOL project.
class ProjectRemoteDataSourceImpl implements ProjectRemoteDataSource {
  final ApiConsumer api;
  ProjectRemoteDataSourceImpl({required this.api});

  @override
  Future<List<ProjectModel>> getProjects() async {
    final response = await api.get(ServerStrings.projects, queryParameters: {'_limit': 12});
    final data = (response as List).cast<Map<String, dynamic>>();
    return data.map((json) => ProjectModel.fromJson(json)).toList();
  }
}
