// ============================================================
// LISTVIEW & DATA DISPLAY TUTORIAL - TASK MANAGER APP
// ============================================================
// This tutorial teaches you about:
// - ListView widget for scrollable lists
// - Working with Lists of data
// - Adding and removing items dynamically
// - ListTile for nice list item layouts
// - Dismissible for swipe-to-delete
// - Custom widgets for reusable components
// ============================================================

import 'package:flutter/material.dart';

// ============================================================
// TASK MODEL CLASS
// ============================================================
// This is a data class that represents a single task
// It's like a blueprint for what information each task contains

class Task {
  String title;           // Task description
  bool isCompleted;       // Is the task done?
  DateTime createdAt;     // When was it created?
  String id;              // Unique identifier

  // Constructor - creates a new Task object
  Task({
    required this.title,
    this.isCompleted = false,  // Default: not completed
    DateTime? createdAt,       // Optional, uses current time if not provided
  })  : createdAt = createdAt ?? DateTime.now(),
        id = DateTime.now().millisecondsSinceEpoch.toString();

  // Toggle completion status
  void toggleCompleted() {
    isCompleted = !isCompleted;
  }

  // Format the date for display
  String get formattedDate {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
                   'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[createdAt.month - 1]} ${createdAt.day}, ${createdAt.year}';
  }
}

// ============================================================
// MAIN LIST VIEW APP WIDGET
// ============================================================

class ListViewApp extends StatefulWidget {
  const ListViewApp({super.key});

  @override
  State<ListViewApp> createState() => _ListViewAppState();
}

// ============================================================
// STATE CLASS - Manages the list of tasks
// ============================================================

class _ListViewAppState extends State<ListViewApp> {

  // ============================================================
  // STATE VARIABLES
  // ============================================================

  // List to store all tasks
  // This is the data source for our ListView
  final List<Task> _tasks = [
    Task(title: 'Learn Flutter basics', isCompleted: true),
    Task(title: 'Build a todo app', isCompleted: false),
    Task(title: 'Master state management', isCompleted: false),
  ];

  // Controller for the text input field
  final TextEditingController _taskController = TextEditingController();

  // ============================================================
  // COMPUTED PROPERTIES (Getters)
  // ============================================================
  // These calculate values based on the current state

  /// Get count of completed tasks
  int get _completedCount => _tasks.where((task) => task.isCompleted).length;

  /// Get count of pending tasks
  int get _pendingCount => _tasks.where((task) => !task.isCompleted).length;

  /// Get total task count
  int get _totalCount => _tasks.length;

  // ============================================================
  // TASK MANAGEMENT METHODS
  // ============================================================

  /// Add a new task to the list
  void _addTask() {
    // Check if input is not empty
    if (_taskController.text.trim().isEmpty) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a task'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() {
      // Create new task and add to list
      _tasks.add(Task(title: _taskController.text.trim()));
      // Clear the input field
      _taskController.clear();
    });

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Task added successfully!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 1),
      ),
    );
  }

  /// Toggle task completion status
  void _toggleTask(int index) {
    setState(() {
      _tasks[index].toggleCompleted();
    });
  }

  /// Delete a task from the list
  void _deleteTask(int index) {
    // Store the task for undo functionality
    final deletedTask = _tasks[index];

    setState(() {
      _tasks.removeAt(index);
    });

    // Show snackbar with undo option
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Task "${deletedTask.title}" deleted'),
        backgroundColor: Colors.orange,
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'UNDO',
          textColor: Colors.white,
          onPressed: () {
            // Restore the deleted task
            setState(() {
              _tasks.insert(index, deletedTask);
            });
          },
        ),
      ),
    );
  }

  /// Clear all completed tasks
  void _clearCompleted() {
    if (_completedCount == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No completed tasks to clear'),
          backgroundColor: Colors.grey,
        ),
      );
      return;
    }

    setState(() {
      _tasks.removeWhere((task) => task.isCompleted);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Cleared $_completedCount completed task(s)'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  // ============================================================
  // DISPOSE - Clean up controller
  // ============================================================
  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  // ============================================================
  // BUILD METHOD - Creates the UI
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ListView Demo',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      home: Scaffold(
        // ============================================================
        // APP BAR
        // ============================================================
        appBar: AppBar(
          title: const Text('Task Manager'),
          centerTitle: true,
          backgroundColor: Colors.teal,
          actions: [
            // Clear completed button in app bar
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              tooltip: 'Clear completed tasks',
              onPressed: _clearCompleted,
            ),
          ],
        ),

        // ============================================================
        // BODY - Statistics + Task List
        // ============================================================
        body: Column(
          children: [
            // ============================================================
            // STATISTICS CARD
            // ============================================================
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.teal, Colors.tealAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Total tasks
                  _buildStatItem(
                    icon: Icons.list_alt,
                    label: 'Total',
                    count: _totalCount,
                  ),
                  // Pending tasks
                  _buildStatItem(
                    icon: Icons.pending_actions,
                    label: 'Pending',
                    count: _pendingCount,
                  ),
                  // Completed tasks
                  _buildStatItem(
                    icon: Icons.check_circle,
                    label: 'Done',
                    count: _completedCount,
                  ),
                ],
              ),
            ),

            // ============================================================
            // TASK INPUT FIELD
            // ============================================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  // Text input
                  Expanded(
                    child: TextField(
                      controller: _taskController,
                      decoration: const InputDecoration(
                        hintText: 'Enter a new task...',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.add_task),
                      ),
                      onSubmitted: (_) => _addTask(),  // Add on Enter key
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Add button
                  FloatingActionButton(
                    onPressed: _addTask,
                    mini: true,
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ============================================================
            // TASK LIST SECTION HEADER
            // ============================================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Your Tasks',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    '$_totalCount ${_totalCount == 1 ? 'task' : 'tasks'}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey,
                        ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // ============================================================
            // LISTVIEW - Scrollable list of tasks
            // ============================================================
            // Expanded makes ListView take remaining space
            Expanded(
              child: _tasks.isEmpty
                  ? _buildEmptyState()  // Show message when no tasks
                  : ListView.builder(
                      // itemCount: Number of items in the list
                      itemCount: _tasks.length,

                      // itemBuilder: Function that builds each list item
                      // Called once for each item (index 0, 1, 2, ...)
                      itemBuilder: (context, index) {
                        final task = _tasks[index];

                        // ============================================================
                        // DISMISSIBLE - Swipe to delete
                        // ============================================================
                        return Dismissible(
                          // Unique key for each item (required for Dismissible)
                          key: Key(task.id),

                          // Direction to swipe
                          direction: DismissDirection.endToStart,

                          // What to show behind the item when swiping
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),

                          // Called when item is dismissed
                          onDismissed: (direction) {
                            _deleteTask(index);
                          },

                          // The actual list item
                          child: TaskListItem(
                            task: task,
                            onToggle: () => _toggleTask(index),
                            onDelete: () => _deleteTask(index),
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

  // ============================================================
  // HELPER WIDGETS
  // ============================================================

  /// Build a statistic item widget
  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required int count,
  }) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 32),
        const SizedBox(height: 8),
        Text(
          '$count',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  /// Build empty state widget (shown when no tasks)
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.task_alt,
            size: 80,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            'No tasks yet!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey[400],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add a task to get started',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// CUSTOM REUSABLE WIDGET - Task List Item
// ============================================================
// Breaking this into a separate widget makes code cleaner
// and easier to maintain

class TaskListItem extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TaskListItem({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      elevation: 2,
      child: ListTile(
        // ============================================================
        // LEADING - Left side of list item (checkbox)
        // ============================================================
        leading: Checkbox(
          value: task.isCompleted,
          onChanged: (value) => onToggle(),
          activeColor: Colors.teal,
        ),

        // ============================================================
        // TITLE - Main content
        // ============================================================
        title: Text(
          task.title,
          style: TextStyle(
            fontSize: 16,
            // Cross out text if completed
            decoration: task.isCompleted
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            // Grey out text if completed
            color: task.isCompleted ? Colors.grey : Colors.black,
          ),
        ),

        // ============================================================
        // SUBTITLE - Secondary content below title
        // ============================================================
        subtitle: Text(
          task.formattedDate,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),

        // ============================================================
        // TRAILING - Right side of list item (delete button)
        // ============================================================
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          color: Colors.red,
          onPressed: onDelete,
        ),

        // ============================================================
        // ON TAP - What happens when item is tapped
        // ============================================================
        onTap: onToggle,  // Toggle completion on tap
      ),
    );
  }
}

// ============================================================
// KEY CONCEPTS SUMMARY
// ============================================================
//
// 1. LISTVIEW.BUILDER:
//    - Efficient for long lists (builds items on demand)
//    - itemCount: Number of items
//    - itemBuilder: Function that builds each item
//    - Automatically scrollable
//
// 2. DATA MODELS:
//    - Create classes to represent your data
//    - Use constructors for initialization
//    - Add methods for data manipulation
//    - Use getters for computed properties
//
// 3. LIST OPERATIONS:
//    - Add: list.add(item)
//    - Remove: list.removeAt(index)
//    - Filter: list.where((item) => condition)
//    - Find: list.firstWhere((item) => condition)
//    - Count: list.length
//
// 4. DISMISSIBLE WIDGET:
//    - Swipe to delete functionality
//    - Must have unique key
//    - direction: Which way to swipe
//    - background: Widget shown behind
//    - onDismissed: Callback when dismissed
//
// 5. LISTTILE:
//    - Pre-built widget for list items
//    - leading: Left widget (icon, checkbox, avatar)
//    - title: Main text
//    - subtitle: Secondary text below title
//    - trailing: Right widget (icon, button)
//    - onTap: Tap handler
//
// 6. EMPTY STATES:
//    - Show helpful message when no data
//    - Guide user on what to do next
//    - Use Icons and text for visual feedback
//
// 7. SNACKBAR ACTIONS:
//    - Add action buttons to snackbars
//    - Great for undo functionality
//    - action: SnackBarAction(label: 'UNDO', onPressed: ...)
//
// 8. CONDITIONAL RENDERING:
//    - Use ternary operator: condition ? widgetA : widgetB
//    - Show different UI based on state
//    - Example: list.isEmpty ? emptyWidget : listWidget
//
// ============================================================
// LISTVIEW TYPES
// ============================================================
//
// 1. ListView (basic):
//    - Use when you have few items
//    - All children built at once
//    ListView(children: [widget1, widget2, ...])
//
// 2. ListView.builder:
//    - Use for long lists
//    - Builds items on demand (efficient!)
//    ListView.builder(itemCount: n, itemBuilder: ...)
//
// 3. ListView.separated:
//    - Adds separators between items
//    - Like builder but with dividers
//    ListView.separated(separatorBuilder: ...)
//
// 4. ListView.custom:
//    - Advanced custom scroll behavior
//    - Full control over child creation
//
// ============================================================
// PRACTICE EXERCISES
// ============================================================
//
// BEGINNER:
// 1. Add a priority field to tasks (High, Medium, Low)
// 2. Change colors based on task priority
// 3. Add a counter showing tasks added today
//
// INTERMEDIATE:
// 4. Add a search bar to filter tasks
// 5. Sort tasks by date or alphabetically
// 6. Add categories/tags to tasks
//
// ADVANCED:
// 7. Save tasks to local storage (persist on app restart)
// 8. Add edit functionality for existing tasks
// 9. Implement drag-to-reorder tasks
// 10. Create a calendar view showing tasks by date
//
// ============================================================
