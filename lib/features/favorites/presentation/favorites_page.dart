import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../tasks/domain/task.dart';
import '../../tasks/presentation/task_controller.dart';
import '../../tasks/presentation/task_editor.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});
  @override Widget build(BuildContext context) {
    final controller = context.watch<TaskController>();
    final items = controller.favorites;
    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: items.isEmpty
          ? const Center(child: Text('Você ainda não favoritou nenhuma tarefa.'))
          : ListView.separated(
              padding: const EdgeInsets.all(16), itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (_, i) => _TaskTile(task: items[i]),
            ),
    );
  }
}

class _TaskTile extends StatelessWidget {
  const _TaskTile({required this.task});
  final Task task;
  @override Widget build(BuildContext context) {
    final controller = context.read<TaskController>();
    return Card(child: ListTile(
      leading: IconButton(icon: const Icon(Icons.star, color: Colors.amber), onPressed: () => controller.toggleFavorite(task)),
      title: Text(task.title, style: TextStyle(decoration: task.isCompleted ? TextDecoration.lineThrough : null)),
      subtitle: Text('${task.category} • ${task.dueDate.day}/${task.dueDate.month}'),
      trailing: IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () => showTaskEditor(context, task: task)),
    ));
  }
}
