import 'package:equatable/equatable.dart';
import '../models/task.dart';

enum TaskStatus { initial, loading, loaded, error }

abstract class TaskState extends Equatable {
  const TaskState();

  TaskStatus get status;
  List<Task> get tasks;

  @override
  List<Object> get props => [status, tasks];
}

class TaskInitial extends TaskState {
  const TaskInitial();

  @override
  TaskStatus get status => TaskStatus.initial;

  @override
  List<Task> get tasks => [];
}

class TaskLoaded extends TaskState {
  @override
  final List<Task> tasks;

  const TaskLoaded(this.tasks);

  @override
  TaskStatus get status => TaskStatus.loaded;

  @override
  List<Object> get props => [status, tasks];
}

class TaskError extends TaskState {
  final String message;

  const TaskError(this.message);

  @override
  TaskStatus get status => TaskStatus.error;

  @override
  List<Task> get tasks => [];

  @override
  List<Object> get props => [status, tasks, message];
}
