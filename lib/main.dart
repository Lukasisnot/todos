import 'package:flutter/material.dart';

void main() {
  runApp(const WildTodoApp());
}

class WildTodoApp extends StatelessWidget {
  const WildTodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wild To-Do List',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Wild neon theme base
        brightness: Brightness.dark,
        primaryColor: Colors.purpleAccent,
        scaffoldBackgroundColor: Colors.black,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            fontFamily: 'ComicSansMS', // Fun font - customize with Google Fonts for production
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      home: const WildTodoHome(),
    );
  }
}

class WildTodoHome extends StatefulWidget {
  const WildTodoHome({super.key});

  @override
  State<WildTodoHome> createState() => _WildTodoHomeState();
}

class _WildTodoHomeState extends State<WildTodoHome>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  List<Task> _tasks = [];

  // For pulsating glow animation on the add button
  late AnimationController _animationController;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _animationController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat(reverse: true);
    _glowAnimation =
        Tween<double>(begin: 5, end: 20).animate(_animationController);
  }

  @override
  void dispose() {
    _controller.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _addTask() {
    if (_controller.text.isEmpty) return;

    setState(() {
      _tasks.insert(0, Task(title: _controller.text));
    });

    _controller.clear();
  }

  void _toggleTaskDone(int index) {
    setState(() {
      _tasks[index].isDone = !_tasks[index].isDone;
    });
  }

  void _removeTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final neonPink = Colors.pinkAccent.shade200;
    final neonBlue = Colors.cyanAccent.shade200;
    final neonGreen = Colors.lightGreenAccent.shade400;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent.shade700,
        title: const Text(
          '🌈 WILD TO-DO LIST 🌈',
          style: TextStyle(
            fontFamily: 'ComicSansMS',
            fontWeight: FontWeight.bold,
            fontSize: 26,
            shadows: [
              Shadow(
                blurRadius: 15,
                color: Colors.pinkAccent,
                offset: Offset(0, 0),
              ),
            ],
          ),
        ),
        centerTitle: true,
        elevation: 10,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFff4e50), // Red-ish
              Color(0xFFf9d423), // Yellow-ish
              Color(0xFF24fe41), // Green-ish
              Color(0xFF00d2ff), // Blue-ish
              Color(0xFF9f00ff), // Purple-ish
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 10),
                itemCount: _tasks.length,
                itemBuilder: (context, index) {
                  final task = _tasks[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 6),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      decoration: BoxDecoration(
                        color: task.isDone
                            ? neonGreen.withOpacity(0.6)
                            : Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: task.isDone
                                ? neonGreen.withOpacity(0.7)
                                : neonPink.withOpacity(0.7),
                            blurRadius: 15,
                            spreadRadius: 1,
                            offset: const Offset(0, 0),
                          ),
                        ],
                      ),
                      child: ListTile(
                        leading: IconButton(
                          icon: Icon(
                            Icons.delete_forever_rounded,
                            color: neonPink,
                            size: 30,
                            shadows: [
                              Shadow(
                                color: neonPink.withOpacity(0.7),
                                blurRadius: 10,
                              )
                            ],
                          ),
                          onPressed: () => _removeTask(index),
                        ),
                        title: GestureDetector(
                          onTap: () => _toggleTaskDone(index),
                          child: Text(
                            task.title,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              fontFamily: 'ComicSansMS',
                              color: task.isDone
                                  ? neonGreen.withOpacity(0.9)
                                  : Colors.white,
                              decoration: task.isDone
                                  ? TextDecoration.lineThrough
                                  : null,
                              shadows: [
                                Shadow(
                                  color: task.isDone
                                      ? neonGreen.withOpacity(0.9)
                                      : neonBlue,
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                          ),
                        ),
                        trailing: Transform.scale(
                          scale: 1.7,
                          child: Checkbox(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6)),
                            activeColor: neonPink,
                            checkColor: Colors.black,
                            value: task.isDone,
                            onChanged: (_) => _toggleTaskDone(index),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'ComicSansMS',
                      ),
                      cursorColor: neonPink,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.black.withOpacity(0.6),
                        hintText: 'Add your wild task...',
                        hintStyle: TextStyle(
                          color: neonPink.withOpacity(0.7),
                          fontWeight: FontWeight.bold,
                          fontFamily: 'ComicSansMS',
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide:
                              BorderSide(color: neonPink.withOpacity(0.8)),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 14),
                      ),
                      onSubmitted: (_) => _addTask(),
                    ),
                  ),
                  const SizedBox(width: 16),
                  AnimatedBuilder(
                    animation: _glowAnimation,
                    builder: (context, child) {
                      return Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: neonPink.withOpacity(0.8),
                              blurRadius: _glowAnimation.value,
                              spreadRadius: _glowAnimation.value / 2,
                            )
                          ],
                        ),
                        child: FloatingActionButton(
                          backgroundColor: neonPink,
                          onPressed: _addTask,
                          child: const Icon(
                            Icons.add,
                            color: Colors.black,
                            size: 32,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Task {
  String title;
  bool isDone;

  Task({required this.title, this.isDone = false});
}