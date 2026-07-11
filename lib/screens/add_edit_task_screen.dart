import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';
import '../services/notification_service.dart';

class AddEditTaskScreen extends StatefulWidget {
  final Task? task;
  const AddEditTaskScreen({super.key, this.task});

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  late TextEditingController _titleCtrl;
  late TextEditingController _descCtrl;
  DateTime _deadline = DateTime.now().add(const Duration(hours: 2));

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.task?.title ?? '');
    _descCtrl = TextEditingController(text: widget.task?.description ?? '');
    if (widget.task != null) _deadline = widget.task!.deadline;
  }

  Future<void> _pickDeadline() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _deadline,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date == null) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_deadline),
    );
    if (time == null) return;
    setState(() {
      _deadline = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    });
  }

  void _save() async {
    final provider = context.read<TaskProvider>();
    if (widget.task == null) {
      final task = Task(title: _titleCtrl.text, description: _descCtrl.text, deadline: _deadline);
      await provider.addTask(task);
      await provider.loadTasks();
      final saved = provider.tasks.last;
      await NotificationService.scheduleDeadlineReminder(
        id: saved.id!,
        title: saved.title,
        deadline: saved.deadline,
      );
    } else {
      final updated = Task(
        id: widget.task!.id,
        title: _titleCtrl.text,
        description: _descCtrl.text,
        deadline: _deadline,
        isDone: widget.task!.isDone,
      );
      await provider.updateTask(updated);
      await NotificationService.scheduleDeadlineReminder(
        id: updated.id!,
        title: updated.title,
        deadline: updated.deadline,
      );
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.task == null ? 'Tambah Tugas' : 'Edit Tugas')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(labelText: 'Judul Tugas', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descCtrl,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Deskripsi', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            ListTile(
              tileColor: Colors.grey.shade200,
              title: Text('Deadline: ${_deadline.toString().substring(0, 16)}'),
              trailing: const Icon(Icons.calendar_today),
              onTap: _pickDeadline,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: _save, child: const Text('Simpan')),
            ),
          ],
        ),
      ),
    );
  }
}