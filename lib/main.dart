import 'package:flutter/material.dart';

void main() {
  runApp(const TaskFlowApp());
}

class TaskFlowApp extends StatelessWidget {
  const TaskFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TaskFlow',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();

  final List<String> tarefas = [];

  final List<bool> concluidas = [];

  void adicionarTarefa() {
    if (controller.text.trim().isEmpty) {
      return;
    }

    setState(() {
      tarefas.add(controller.text.trim());
      concluidas.add(false);
    });

    controller.clear();
  }

  void removerTarefa(int index) {
    setState(() {
      tarefas.removeAt(index);
      concluidas.removeAt(index);
    });
  }

  void alterarStatus(int index) {
    setState(() {
      concluidas[index] = !concluidas[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    int quantidadeConcluidas =
        concluidas.where((tarefa) => tarefa == true).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TaskFlow',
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

            // Título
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

            // Contador
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '$quantidadeConcluidas de ${tarefas.length} concluídas',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 16,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Campo de texto
            Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'Digite uma nova tarefa...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    onSubmitted: (_) {
                      adicionarTarefa();
                    },
                  ),
                ),

                const SizedBox(width: 10),

                // Botão adicionar
                FloatingActionButton(
                  onPressed: adicionarTarefa,
                  child: const Icon(Icons.add),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Lista
            Expanded(
              child: tarefas.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.task_alt,
                            size: 80,
                            color: Colors.grey,
                          ),

                          SizedBox(height: 15),

                          Text(
                            'Nenhuma tarefa ainda!',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            'Adicione uma tarefa acima.',
                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )

                  : ListView.builder(
                      itemCount: tarefas.length,

                      itemBuilder: (context, index) {
                        return Card(
                          margin: const EdgeInsets.only(
                            bottom: 10,
                          ),

                          child: ListTile(
                            leading: Checkbox(
                              value: concluidas[index],

                              onChanged: (_) {
                                alterarStatus(index);
                              },
                            ),

                            title: Text(
                              tarefas[index],

                              style: TextStyle(
                                decoration: concluidas[index]
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,

                                color: concluidas[index]
                                    ? Colors.grey
                                    : null,
                              ),
                            ),

                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                              ),

                              onPressed: () {
                                removerTarefa(index);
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