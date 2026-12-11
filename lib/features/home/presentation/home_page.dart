import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/common/widgets/section_header.dart';
import '../../tasks/domain/task.dart';
import '../../tasks/presentation/task_controller.dart';
import '../../tasks/presentation/task_editor.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  bool _showCalendar = false;
  DateTime _calendarMonth = DateTime.now();
  DateTime? _filterDate;
  String _search = '';

  String _greeting() { final h = DateTime.now().hour; if (h < 12) return 'Bom dia! ☀️'; if (h < 18) return 'Boa tarde! 🌤️'; return 'Boa noite! 🌙'; }

  @override Widget build(BuildContext context) {
    final controller = context.watch<TaskController>();
    if (controller.isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final filtered = controller.tasks.where((t) {
      final matchesSearch = _search.isEmpty || t.title.toLowerCase().contains(_search.toLowerCase()) || t.description.toLowerCase().contains(_search.toLowerCase());
      final matchesDate = _filterDate == null || (t.dueDate.year == _filterDate!.year && t.dueDate.month == _filterDate!.month && t.dueDate.day == _filterDate!.day);
      return matchesSearch && matchesDate;
    }).toList()..sort((a,b) => a.dueDate.compareTo(b.dueDate));

    return Scaffold(
      appBar: AppBar(title: const Text('Checko'), actions: [IconButton(onPressed: () => setState(() => _showCalendar = !_showCalendar), icon: Icon(_showCalendar ? Icons.calendar_month : Icons.calendar_today_outlined))]),
      body: RefreshIndicator(onRefresh: controller.load, child: ListView(padding: const EdgeInsets.fromLTRB(20, 8, 20, 100), children: [
        Text(_greeting(), style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text('${controller.completedCount}/${controller.tasks.length} tarefas concluídas'),
        const SizedBox(height: 20),
        TextField(onChanged: (value) => setState(() => _search = value), decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Buscar tarefas')),
        if (_showCalendar) ...[const SizedBox(height: 16), _Calendar(controller: controller, month: _calendarMonth, onMonthChanged: (m) => setState(() => _calendarMonth = m), onDateSelected: (d) => setState(() => _filterDate = d))],
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Painel de Controle',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Organize suas tarefas e acompanhe seus prazos.',
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              FloatingActionButton.small(
                onPressed: () => showTaskEditor(context),
                child: const Icon(Icons.add),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SectionHeader(title: _filterDate == null ? 'Minhas Tarefas' : 'Tarefas de ${_filterDate!.day}/${_filterDate!.month}', actionLabel: _filterDate != null ? 'Ver todas' : null, onAction: () => setState(() => _filterDate = null)),
        const SizedBox(height: 8),
        if (filtered.isEmpty) const Padding(padding: EdgeInsets.all(32), child: Center(child: Text('Nenhuma tarefa encontrada.')))
        else ...filtered.map((task) => _TaskCard(task: task)),
      ])),
      floatingActionButton: FloatingActionButton(onPressed: () => showTaskEditor(context), child: const Icon(Icons.add)),
    );
  }
}

class _TaskCard extends StatelessWidget {
  const _TaskCard({required this.task});
  final Task task;
  @override Widget build(BuildContext context) {
    final controller = context.read<TaskController>();
    final overdue = !task.isCompleted && task.dueDate.isBefore(DateTime.now());
    return Card(margin: const EdgeInsets.only(bottom: 12), child: ExpansionTile(
      leading: Checkbox(value: task.isCompleted, onChanged: (_) => controller.toggleCompleted(task)),
      title: Text(task.title, style: TextStyle(fontWeight: FontWeight.w600, decoration: task.isCompleted ? TextDecoration.lineThrough : null)),
      subtitle: Row(children: [Text(task.category), const SizedBox(width: 8), Icon(Icons.schedule, size: 14, color: overdue ? Colors.red : task.priority.color), const SizedBox(width: 4), Text('${task.dueDate.day}/${task.dueDate.month}', style: TextStyle(color: overdue ? Colors.red : null, fontWeight: overdue ? FontWeight.bold : null))]),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [IconButton(icon: Icon(task.isFavorite ? Icons.star : Icons.star_border, color: task.isFavorite ? Colors.amber : null), onPressed: () => controller.toggleFavorite(task)), IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () => showTaskEditor(context, task: task)), IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => controller.delete(task))]),
      children: [if (task.description.isNotEmpty) Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), child: Align(alignment: Alignment.centerLeft, child: Text(task.description)))],
    ));
  }
}

class _Calendar extends StatelessWidget {
  const _Calendar({required this.controller, required this.month, required this.onMonthChanged, required this.onDateSelected});
  final TaskController controller; final DateTime month; final ValueChanged<DateTime> onMonthChanged; final ValueChanged<DateTime> onDateSelected;
  @override Widget build(BuildContext context) {
    final first = DateTime(month.year, month.month, 1); final days = DateTime(month.year, month.month + 1, 0).day; final leading = first.weekday - 1;
    return Card(child: Padding(padding: const EdgeInsets.all(12), child: Column(children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [IconButton(onPressed: () => onMonthChanged(DateTime(month.year, month.month - 1, 1)), icon: const Icon(Icons.chevron_left)), Text('${month.month}/${month.year}', style: const TextStyle(fontWeight: FontWeight.bold)), IconButton(onPressed: () => onMonthChanged(DateTime(month.year, month.month + 1, 1)), icon: const Icon(Icons.chevron_right))]), GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7), itemCount: leading + days, itemBuilder: (_, index) { if (index < leading) return const SizedBox(); final day = index - leading + 1; final date = DateTime(month.year, month.month, day); final hasTask = controller.tasks.any((t) => t.dueDate.year == date.year && t.dueDate.month == date.month && t.dueDate.day == date.day && !t.isCompleted); return InkWell(onTap: () => onDateSelected(date), child: Center(child: Stack(alignment: Alignment.center, children: [Text('$day'), if (hasTask) Positioned(bottom: 5, child: Container(width: 5, height: 5, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary, shape: BoxShape.circle))) ]))); })])));
  }
}
