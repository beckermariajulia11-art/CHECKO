import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../domain/task.dart';
import 'task_controller.dart';

Future<void> showTaskEditor(BuildContext context, {Task? task}) async {
  final controller = context.read<TaskController>();
  final title = TextEditingController(text: task?.title ?? '');
  final description = TextEditingController(text: task?.description ?? '');
  var category = task?.category ?? 'Trabalho';
  var priority = task?.priority ?? Priority.medium;
  var dueDate = task?.dueDate ?? DateTime.now();

  await showModalBottomSheet<void>(
    context: context, isScrollControlled: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (sheetContext) => StatefulBuilder(builder: (context, setState) {
      return Padding(
        padding: EdgeInsets.fromLTRB(20, 24, 20, MediaQuery.viewInsetsOf(context).bottom + 24),
        child: SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(task == null ? 'Nova tarefa' : 'Editar tarefa', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          TextField(controller: title, decoration: const InputDecoration(labelText: 'Título', prefixIcon: Icon(Icons.task_alt))),
          const SizedBox(height: 12),
          TextField(controller: description, maxLines: 3, decoration: const InputDecoration(labelText: 'Descrição (opcional)', prefixIcon: Icon(Icons.notes_outlined))),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: DropdownButtonFormField<String>(initialValue: category, decoration: const InputDecoration(labelText: 'Categoria'), items: ['Trabalho','Estudos','Pessoal','Saúde'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(), onChanged: (v) => setState(() => category = v ?? category))),
            const SizedBox(width: 12),
            Expanded(child: DropdownButtonFormField<Priority>(initialValue: priority, decoration: const InputDecoration(labelText: 'Prioridade'), items: Priority.values.map((v) => DropdownMenuItem(value: v, child: Text(v.label))).toList(), onChanged: (v) => setState(() => priority = v ?? priority))),
          ]),
          const SizedBox(height: 12),
          ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.calendar_today_outlined), title: const Text('Prazo'), subtitle: Text('${dueDate.day}/${dueDate.month}/${dueDate.year}'), onTap: () async { final picked = await showDatePicker(context: context, initialDate: dueDate, firstDate: DateTime(2020), lastDate: DateTime(2100)); if (picked != null) setState(() => dueDate = picked); }),
          const SizedBox(height: 12),
          FilledButton(onPressed: () async { if (title.text.trim().isEmpty) return; final updated = Task(id: task?.id ?? DateTime.now().microsecondsSinceEpoch.toString(), title: title.text.trim(), description: description.text.trim(), category: category, priority: priority, dueDate: dueDate, isCompleted: task?.isCompleted ?? false, isFavorite: task?.isFavorite ?? false); if (task == null) { await controller.add(updated); } else { await controller.update(updated); } if (sheetContext.mounted) Navigator.pop(sheetContext); }, child: Text(task == null ? 'Criar tarefa' : 'Salvar alterações')),
        ])),
      );
    }),
  );
}
