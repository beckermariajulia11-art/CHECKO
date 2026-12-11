import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../app/common/widgets/section_header.dart';
import '../../tasks/presentation/task_controller.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String _name = 'Usuário';
  final _controller = TextEditingController();

  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _name = prefs.getString('checko_name') ?? 'Usuário');
  }
  Future<void> _editName() async {
    _controller.text = _name == 'Usuário' ? '' : _name;
    final value = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Seu nome'),
        content: TextField(controller: _controller, autofocus: true, textCapitalization: TextCapitalization.words, decoration: const InputDecoration(labelText: 'Nome')),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')), FilledButton(onPressed: () => Navigator.pop(context, _controller.text.trim()), child: const Text('Salvar'))],
      ),
    );
    if (value == null || value.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('checko_name', value);
    if (mounted) setState(() => _name = value);
  }

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<TaskController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          CircleAvatar(radius: 42, child: Text(_name.substring(0, 1).toUpperCase(), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold))),
          const SizedBox(height: 12),
          Center(child: Text(_name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold))),
          const SizedBox(height: 24),
          Card(child: ListTile(leading: const Icon(Icons.edit_outlined), title: const Text('Editar nome'), onTap: _editName)),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Seu progresso'),
          const SizedBox(height: 8),
          Card(child: Padding(padding: const EdgeInsets.all(20), child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            _Stat(label: 'Tarefas', value: '${tasks.tasks.length}'),
            _Stat(label: 'Concluídas', value: '${tasks.completedCount}'),
            _Stat(label: 'Favoritas', value: '${tasks.favorites.length}'),
          ]))),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});
  final String label; final String value;
  @override Widget build(BuildContext context) => Column(children: [Text(value, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text(label)]);
}
