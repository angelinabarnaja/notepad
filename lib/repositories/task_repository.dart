import 'package:hive/hive.dart';
import '../models/task.dart';

class TaskRepository {
  late Box<Task> _taskBox;

  Future<void> init() async {
    Hive.registerAdapter(TaskAdapter());
    _taskBox = await Hive.openBox<Task>('tasks');
  }

  List<Task> getTasks() {
    return _taskBox.values.toList();
  }

  Future<List<Task>> getAllTasks() async {
    return _taskBox.values.toList();
  }

  Future<void> addTask(Task task) async {
    await _taskBox.put(task.id, task);
  }

  Future<void> updateTask(Task task) async {
    await task.save();
  }

  Future<void> deleteTask(String id) async {
    await _taskBox.delete(id);
  }

  Future<void> toggleTaskCompletion(String id) async {
    final task = _taskBox.get(id);
    if (task != null) {
      task.isCompleted = !task.isCompleted;
      await task.save();
    }
  }

  Future<void> clearAllTasks() async {
    await _taskBox.clear();
  }
}
