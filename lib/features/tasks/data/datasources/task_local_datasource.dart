import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/task_entity.dart';
import '../models/task_model.dart';

/// JSONPlaceholder doesn't persist writes, so "mark as done" and "add task"
/// are kept locally on-device (SharedPreferences) and layered on top of the
/// remote data in [TaskRepositoryImpl]. This also doubles as simple offline
/// caching for those actions across app restarts.
abstract class TaskLocalDataSource {
  Future<Map<int, TaskStatus>> getStatusOverrides();
  Future<void> setStatusOverride(int taskId, TaskStatus status);
  Future<List<TaskModel>> getLocalTasks(int projectId);
  Future<void> addLocalTask(TaskModel task);
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  static const _overridesKey = 'task_status_overrides';
  static const _localTasksKey = 'local_tasks';

  final SharedPreferences prefs;
  TaskLocalDataSourceImpl({required this.prefs});

  @override
  Future<Map<int, TaskStatus>> getStatusOverrides() async {
    final raw = prefs.getString(_overridesKey);
    if (raw == null) return {};
    final map = jsonDecode(raw) as Map<String, dynamic>;
    return map.map((key, value) => MapEntry(int.parse(key), TaskStatus.values[value as int]));
  }

  @override
  Future<void> setStatusOverride(int taskId, TaskStatus status) async {
    final current = await getStatusOverrides();
    current[taskId] = status;
    final encoded = jsonEncode(current.map((key, value) => MapEntry(key.toString(), value.index)));
    await prefs.setString(_overridesKey, encoded);
  }

  @override
  Future<List<TaskModel>> getLocalTasks(int projectId) async {
    final raw = prefs.getString(_localTasksKey);
    if (raw == null) return [];
    final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    return list
        .map((json) => TaskModel.fromCacheJson(json))
        .where((task) => task.projectId == projectId)
        .toList();
  }

  @override
  Future<void> addLocalTask(TaskModel task) async {
    final raw = prefs.getString(_localTasksKey);
    final list = raw == null
        ? <Map<String, dynamic>>[]
        : (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    list.add(task.toCacheJson());
    await prefs.setString(_localTasksKey, jsonEncode(list));
  }
}
