import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/task_provider.dart';
import '../services/auth_service.dart';
import 'add_edit_task_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<TaskProvider>().loadTasks());
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = context.watch<TaskProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tugas Saya'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthService().logout();
              if (mounted) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              }
            },
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 600;
          if (taskProvider.tasks.isEmpty) {
            return const Center(child: Text('Belum ada tugas. Tambah dulu yuk!'));
          }
          if (isWide) {
            return GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 3,
              ),
              itemCount: taskProvider.tasks.length,
              itemBuilder: (ctx, i) => _buildTaskCard(context, taskProvider, i),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: taskProvider.tasks.length,
            itemBuilder: (ctx, i) => _buildTaskCard(context, taskProvider, i),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            PageRouteBuilder(
              transitionDuration: const Duration(milliseconds: 300),
              pageBuilder: (_, anim, __) => const AddEditTaskScreen(),
              transitionsBuilder: (_, anim, __, child) => SlideTransition(
                position: Tween(begin: const Offset(0, 1), end: Offset.zero).animate(anim),
                child: child,
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, TaskProvider provider, int i) {
    final task = provider.tasks[i];
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        title: Text(task.title, style: TextStyle(
          decoration: task.isDone ? TextDecoration.lineThrough : null,
        )),
        subtitle: Text(
          '${task.description}\nDeadline: ${DateFormat('dd MMM yyyy, HH:mm').format(task.deadline)}',
        ),
        isThreeLine: true,
        leading: Checkbox(
          value: task.isDone,
          onChanged: (v) {
            task.isDone = v ?? false;
            provider.updateTask(task);
          },
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.indigo),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => AddEditTaskScreen(task: task)),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => provider.deleteTask(task.id!),
            ),
          ],
        ),
      ),
    );
  }
}