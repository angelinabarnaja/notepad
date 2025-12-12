import 'package:flutter_bloc/flutter_bloc.dart';
import 'task_state.dart';
import '../repositories/task_repository.dart';
import '../models/task.dart';

class TaskCubit extends Cubit<TaskState> {
  final TaskRepository repository;

  TaskCubit(this.repository) : super(const TaskInitial()) {
    loadTasks();
  }

  void loadTasks() async {
    try {
      final tasks = await repository.getAllTasks();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  void addTask(String title) async {
    final task = Task(
      id: DateTime.now().toString(),
      title: title,
      description: '',
    );
    await repository.addTask(task);
    loadTasks();
  }

  void toggleTask(String taskId) async {
    final task = state.tasks.firstWhere((t) => t.id == taskId);
    final updatedTask = task.copyWith(isCompleted: !task.isCompleted);
    await repository.updateTask(updatedTask);
    loadTasks();
  }

  void deleteTask(String taskId) async {
    await repository.deleteTask(taskId);
    loadTasks();
  }

  void clearAllTasks() async {
    await repository.clearAllTasks();
    loadTasks();
  }
}
