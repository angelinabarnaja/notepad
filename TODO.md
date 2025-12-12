# TODO: Fix Errors in Notepad Flutter App

- [x] Add hive dependency to pubspec.yaml
- [x] Add @override annotations to tasks getters in task_state.dart subclasses
- [x] Run flutter analyze to check for remaining errors
- [x] Fix errors in lib/adapters/task.adapter.dart: The named parameter 'description' is required (TaskAdapter is generated in task.g.dart, no manual adapter needed)
- [x] Fix errors in lib/repositories/task_repository.dart: fromJson and toJson methods not defined for Task (methods not required for Hive serialization)
- [x] Fix errors in lib/screens/home_screen.dart: TaskState not a type, null safety issues (corrected file name from home_creen.dart)
- [x] Fix errors in lib/repositories/task_repository.dart: TaskAdapter conflict (resolved, no conflicts present)
