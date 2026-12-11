import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../tasks/domain/task.dart';
import '../../tasks/presentation/task_controller.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});
  @override Widget build(BuildContext context) {
    final controller = context.watch<TaskController>();
    final categories = ['Trabalho','Estudos','Pessoal','Saúde'];
    return Scaffold(
      appBar: AppBar(title: const Text('Explorar')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Text('Categorias', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Wrap(spacing: 10, runSpacing: 10, children: categories.map((category) {
          final count = controller.tasks.where((t) => t.category == category).length;
          return ActionChip(avatar: const Icon(Icons.folder_outlined, size: 18), label: Text('$category ($count)'), onPressed: () => _showCategory(context, category));
        }).toList()),
        const SizedBox(height: 28),
        Text('Prioridades', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        for (final priority in Priority.values) Card(child: ListTile(leading: Icon(Icons.circle, color: priority.color, size: 14), title: Text(priority.label), trailing: Text('${controller.tasks.where((t) => t.priority == priority).length}'))),
      ]),
    );
  }
  void _showCategory(BuildContext context, String category) {
    final tasks = context.read<TaskController>().tasks.where((t) => t.category == category).toList();
    showModalBottomSheet<void>(context: context, builder: (_) => ListView(padding: const EdgeInsets.all(20), children: [Text(category, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)), const SizedBox(height: 12), if (tasks.isEmpty) const Text('Nenhuma tarefa nessa categoria.') else ...tasks.map((task) => ListTile(leading: Icon(Icons.circle, color: task.priority.color, size: 12), title: Text(task.title), subtitle: Text(task.isCompleted ? 'Concluída' : 'Pendente')))]));
  }
}
