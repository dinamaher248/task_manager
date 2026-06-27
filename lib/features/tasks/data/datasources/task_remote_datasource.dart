import '../../../../core/api/api_consumer.dart';
import '../../../../core/constants/server_strings.dart';
import '../models/task_model.dart';

abstract class TaskRemoteDataSource {
  Future<List<TaskModel>> getTasks(int projectId);
}

/// Pulls from JSONPlaceholder `/posts/{id}/comments` and maps each comment
/// into a SOL task.
class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  final ApiConsumer api;
  TaskRemoteDataSourceImpl({required this.api});

  @override
  Future<List<TaskModel>> getTasks(int projectId) async {
    final response = await api.get(ServerStrings.tasksForProject(projectId));
    final data = (response as List).cast<Map<String, dynamic>>();
    return data.map((json) => TaskModel.fromJson(json)).toList();
  }
}
