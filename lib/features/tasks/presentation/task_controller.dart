import 'package:flutter/foundation.dart';
import '../data/task_repository.dart';
import '../domain/task.dart';

class TaskController extends ChangeNotifier {
  TaskController(this._repository);
  final TaskRepository _repository;

  final List<Task> _tasks = [];
  bool isLoading = true;

  List<Task> get tasks => List.unmodifiable(_tasks);
  List<Task> get favorites => _tasks.where((t) => t.isFavorite).toList();
  int get completedCount => _tasks.where((t) => t.isCompleted).length;

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    _tasks
      ..clear()
      ..addAll(await _repository.load());
    isLoading = false;
    notifyListeners();
  }

  Future<void> add(Task task) async {
    _tasks.add(task);
    await _persist();
  }

  Future<void> update(Task task) async {
    final index = _tasks.indexWhere((item) => item.id == task.id);
    if (index >= 0) {
      _tasks[index] = task;
      await _persist();
    }
  }

  Future<void> delete(Task task) async {
    _tasks.removeWhere((item) => item.id == task.id);
    await _persist();
  }

  Future<void> toggleCompleted(Task task) async {
    task.isCompleted = !task.isCompleted;
    await _persist();
  }

  Future<void> toggleFavorite(Task task) async {
    task.isFavorite = !task.isFavorite;
    await _persist();
  }

  Future<void> _persist() async {
    await _repository.save(_tasks);
    notifyListeners();
  }
}
