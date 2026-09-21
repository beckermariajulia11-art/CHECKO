import 'package:flutter/material.dart';

void main() {
  runApp(const CheckoApp());
}

class CheckoApp extends StatelessWidget {
  const CheckoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CHECKO',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const CheckoHomePage(),
    );
  }
}

class CheckoHomePage extends StatefulWidget {
  const CheckoHomePage({super.key});

  @override
  State<CheckoHomePage> createState() => _CheckoHomePageState();
}

class _CheckoHomePageState extends State<CheckoHomePage> {
  final TextEditingController tarefaController = TextEditingController();

  final List<String> tarefas = [];
  final List<bool> tarefasConcluidas = [];

  void adicionarTarefa() {
    if (tarefaController.text.trim().isEmpty) {
      return;
    }

    setState(() {
      tarefas.add(tarefaController.text.trim());
      tarefasConcluidas.add(false);
    });

    tarefaController.clear();
  }

  void concluirTarefa(int index) {
    setState(() {
      tarefasConcluidas[index] = !tarefasConcluidas[index];
    });
  }

  void excluirTarefa(int index) {
    setState(() {
      tarefas.removeAt(index);
      tarefasConcluidas.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CHECKO',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Minhas tarefas',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 8),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${tarefas.length} tarefa(s)',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 16,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: tarefaController,
                    decoration: const InputDecoration(
                      hintText: 'Digite uma tarefa...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => adicionarTarefa(),
                  ),
                ),

                const SizedBox(width: 10),

                FloatingActionButton(
                  onPressed: adicionarTarefa,
                  child: const Icon(Icons.add),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: tarefas.isEmpty
                  ? const Center(
                      child: Text(
                        'Nenhuma tarefa cadastrada.',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: tarefas.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            leading: Checkbox(
                              value: tarefasConcluidas[index],
                              onChanged: (_) {
                                concluirTarefa(index);
                              },
                            ),

                            title: Text(
                              tarefas[index],
                              style: TextStyle(
                                decoration:
                                    tarefasConcluidas[index]
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                              ),
                            ),

                            trailing: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () {
                                excluirTarefa(index);
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}