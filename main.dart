import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// STATELESS WIDGET: Aplikasi utama

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habit Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HabitTrackerPage(),
    );
  }
}

// MODEL DATA: Struktur habit
class Habit {
  String name;
  bool isDone;
  final String id;

  Habit({
    required this.id,
    required this.name,
    this.isDone = false,
  });
}

// STATEFUL WIDGET: Halaman utama
class HabitTrackerPage extends StatefulWidget {
  const HabitTrackerPage({super.key});

  @override
  State<HabitTrackerPage> createState() => _HabitTrackerPageState();
}

class _HabitTrackerPageState extends State<HabitTrackerPage> {
  // List habit (state)
  final List<Habit> _habits = [
    Habit(id: '1', name: 'Minum Air 8 Gelas'),
    Habit(id: '2', name: 'Belajar Flutter 1 Jam'),
    Habit(id: '3', name: 'Olahraga 30 Menit'),
    Habit(id: '4', name: 'Membaca Buku'),
  ];

  final TextEditingController _controller = TextEditingController();

  // TAMBAH HABIT BARU
  void _addHabit() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      _habits.add(Habit(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _controller.text.trim(),
      ));
      _controller.clear();
    });
    Navigator.pop(context);
  }

  // TANDAI SUDAH DILAKUKAN
  void _toggleHabit(String id) {
    setState(() {
      final habit = _habits.firstWhere((h) => h.id == id);
      habit.isDone = !habit.isDone;
    });
  }

  // HAPUS HABIT
  void _deleteHabit(String id) {
    setState(() {
      _habits.removeWhere((h) => h.id == id);
    });
  }

  // Dialog tambah habit
  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Habit Baru'),
        content: TextField(
          controller: _controller,
          decoration: const InputDecoration(
            hintText: 'Contoh: Belajar Flutter',
            border: OutlineInputBorder(),
          ),
          autofocus: true,
          onSubmitted: (_) => _addHabit(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: _addHabit,
            child: const Text('Tambah'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📝 Habit Tracker'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _habits.isEmpty
          ? const Center(
              child: Text(
                'Belum ada habit.\nTekan + untuk menambah!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: _habits.length,
              itemBuilder: (context, index) {
                final habit = _habits[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Checkbox(
                      value: habit.isDone,
                      onChanged: (_) => _toggleHabit(habit.id),
                    ),
                    title: Text(
                      habit.name,
                      style: TextStyle(
                        decoration: habit.isDone
                            ? TextDecoration.lineThrough
                            : null,
                        color: habit.isDone ? Colors.grey : Colors.black,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteHabit(habit.id),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}