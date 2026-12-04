import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/auth_provider.dart';
import '../providers/task_provider.dart';
import '../widgets/task_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final auth = context.read<AuthProvider>();
    context.read<TaskProvider>().listen(auth.user!.uid, auth.isAdmin);
  }

  Future<void> _addDialog() async {
    final title = TextEditingController();
    final desc = TextEditingController();
    final uid = context.read<AuthProvider>().user!.uid;
    final tasks = context.read<TaskProvider>();
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tugas Baru'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
              controller: title,
              decoration: const InputDecoration(labelText: 'Judul')),
          TextField(
              controller: desc,
              decoration: const InputDecoration(labelText: 'Deskripsi')),
        ]),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () {
              if (title.text.trim().isEmpty) return;
              tasks.add(Task(
                  title: title.text.trim(),
                  description: desc.text.trim(),
                  ownerId: uid));
              Navigator.pop(ctx);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final tp = context.watch<TaskProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(auth.isAdmin ? 'Semua Tugas (Admin)' : 'Tugas Saya'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              tp.stop();
              auth.logout();
            },
          ),
        ],
      ),
      body: tp.tasks.isEmpty
          ? const Center(child: Text('Belum ada tugas'))
          : ListView.builder(
              itemCount: tp.tasks.length,
              itemBuilder: (_, i) {
                final t = tp.tasks[i];
                return TaskTile(
                  task: t,
                  onToggle: () => tp.toggle(t),
                  onDelete: () => tp.remove(t),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
          onPressed: _addDialog, child: const Icon(Icons.add)),
    );
  }
}