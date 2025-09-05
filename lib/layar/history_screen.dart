import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todoProvider = Provider.of<TodoProvider>(context);

    // hanya tampilkan task yang sudah selesai
    final doneTasks = todoProvider.todos.where((t) => t.isDone).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Riwayat (Selesai)")),
      body: doneTasks.isEmpty
          ? const Center(child: Text("Belum ada tugas selesai"))
          : ListView.builder(
              itemCount: doneTasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    doneTasks[index].title,
                    style: const TextStyle(
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
