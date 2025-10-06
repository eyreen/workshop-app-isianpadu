// ============================================================
// TODOS SCREEN - MAIN APP SCREEN WITH CRUD FUNCTIONALITY
// ============================================================
// This is the main screen where users manage their todos
//
// FEATURES:
// 1. Display all todos in a list
// 2. Add new todos
// 3. Mark todos as complete/incomplete
// 4. Edit todo text
// 5. Delete todos
// 6. Show statistics
// 7. Logout
//
// WHAT YOU'LL LEARN:
// - StreamBuilder (real-time updates from database)
// - ListView.builder (efficiently display long lists)
// - Dialogs (popup windows for input)
// - Dismissible (swipe to delete)
// - App state management
//
// ============================================================

import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/database_service.dart';
import '../models/todo_model.dart';
import 'login_screen.dart';

class TodosScreen extends StatefulWidget {
  const TodosScreen({super.key});

  @override
  State<TodosScreen> createState() => _TodosScreenState();
}

class _TodosScreenState extends State<TodosScreen> {
  // ============================================================
  // STATE VARIABLES
  // ============================================================

  // Controller for the "Add Todo" text field
  final _todoController = TextEditingController();

  // Which filter is active? (all, active, completed)
  // This determines which todos to display
  String _filter = 'all'; // Options: 'all', 'active', 'completed'

  @override
  void dispose() {
    _todoController.dispose();
    super.dispose();
  }

  // ============================================================
  // ADD TODO - CREATE NEW TODO ITEM
  // ============================================================
  // Shows a dialog where user can type a new todo
  // Then saves it to the database
  Future<void> _showAddTodoDialog() async {
    // Clear any previous text
    _todoController.clear();

    // Show popup dialog
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Todo'),
        content: TextField(
          controller: _todoController,
          decoration: const InputDecoration(
            hintText: 'What do you need to do?',
            border: OutlineInputBorder(),
          ),
          autofocus: true, // Automatically open keyboard
          textCapitalization: TextCapitalization.sentences, // Capitalize first letter
          // When user presses Enter/Done on keyboard
          onSubmitted: (value) {
            if (value.trim().isNotEmpty) {
              Navigator.pop(context, value.trim());
            }
          },
        ),
        actions: [
          // Cancel button
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          // Add button
          ElevatedButton(
            onPressed: () {
              final text = _todoController.text.trim();
              if (text.isNotEmpty) {
                Navigator.pop(context, text);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );

    // If user entered text and pressed Add
    if (result != null && result.isNotEmpty) {
      try {
        // Save to database
        await DatabaseService.createTodo(result);

        // Show success message
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Todo added!'),
              duration: Duration(seconds: 2),
            ),
          );
        }
      } catch (e) {
        // Show error message
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  // ============================================================
  // EDIT TODO - UPDATE EXISTING TODO TEXT
  // ============================================================
  Future<void> _showEditTodoDialog(TodoModel todo) async {
    // Pre-fill with current todo text
    _todoController.text = todo.title;

    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Todo'),
        content: TextField(
          controller: _todoController,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
          ),
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          onSubmitted: (value) {
            if (value.trim().isNotEmpty) {
              Navigator.pop(context, value.trim());
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final text = _todoController.text.trim();
              if (text.isNotEmpty) {
                Navigator.pop(context, text);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (result != null && result.isNotEmpty && result != todo.title) {
      try {
        await DatabaseService.updateTodoTitle(
          id: todo.id,
          newTitle: result,
        );

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Todo updated!')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  // ============================================================
  // TOGGLE COMPLETE - MARK TODO AS DONE/NOT DONE
  // ============================================================
  Future<void> _toggleTodoComplete(TodoModel todo) async {
    try {
      await DatabaseService.toggleTodoComplete(
        id: todo.id,
        isComplete: !todo.isComplete,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // ============================================================
  // DELETE TODO - REMOVE TODO FROM DATABASE
  // ============================================================
  Future<void> _deleteTodo(TodoModel todo) async {
    try {
      await DatabaseService.deleteTodo(todo.id);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Todo deleted'),
            action: SnackBarAction(
              label: 'Undo',
              onPressed: () {
                // TODO: Implement undo functionality
                // Would need to save deleted todo temporarily
              },
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // ============================================================
  // DELETE COMPLETED - REMOVE ALL COMPLETED TODOS
  // ============================================================
  Future<void> _deleteCompletedTodos() async {
    // Show confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Completed Todos'),
        content: const Text(
          'Are you sure you want to delete all completed todos? This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await DatabaseService.deleteCompletedTodos();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Completed todos deleted')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  // ============================================================
  // LOGOUT - SIGN OUT AND RETURN TO LOGIN SCREEN
  // ============================================================
  Future<void> _handleLogout() async {
    // Show confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await AuthService.signOut();

        if (mounted) {
          // Go back to login screen
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LoginScreen()),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error logging out: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  // ============================================================
  // FILTER TODOS - SHOW ALL/ACTIVE/COMPLETED
  // ============================================================
  List<TodoModel> _filterTodos(List<TodoModel> todos) {
    switch (_filter) {
      case 'active':
        return todos.where((todo) => !todo.isComplete).toList();
      case 'completed':
        return todos.where((todo) => todo.isComplete).toList();
      case 'all':
      default:
        return todos;
    }
  }

  // ============================================================
  // BUILD UI
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ============================================================
      // APP BAR
      // ============================================================
      appBar: AppBar(
        title: const Text('My Todos'),
        centerTitle: true,
        actions: [
          // Logout button
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: _handleLogout,
          ),
        ],
      ),

      // ============================================================
      // BODY - STREAMBUILDER FOR REAL-TIME UPDATES
      // ============================================================
      // StreamBuilder listens to a stream and rebuilds when data changes
      // Perfect for real-time database updates!
      body: StreamBuilder<List<Map<String, dynamic>>>(
        // Subscribe to todos stream from database
        stream: DatabaseService.todosStream(),

        builder: (context, snapshot) {
          // ============================================================
          // LOADING STATE
          // ============================================================
          // While waiting for first data, show loading spinner
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // ============================================================
          // ERROR STATE
          // ============================================================
          // If something went wrong, show error message
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    'Error: ${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // Rebuild to retry
                      setState(() {});
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          // ============================================================
          // CONVERT DATA TO MODELS
          // ============================================================
          final todosData = snapshot.data ?? [];
          final allTodos = todosData
              .map((json) => TodoModel.fromJson(json))
              .toList();

          // Apply filter
          final filteredTodos = _filterTodos(allTodos);

          // Calculate statistics
          final totalCount = allTodos.length;
          final activeCount = allTodos.where((t) => !t.isComplete).length;
          final completedCount = allTodos.where((t) => t.isComplete).length;

          // ============================================================
          // EMPTY STATE
          // ============================================================
          // If no todos, show friendly message
          if (totalCount == 0) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 100,
                    color: Colors.grey.shade300,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No todos yet!',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap the + button to add your first todo',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            );
          }

          // ============================================================
          // TODOS LIST
          // ============================================================
          return Column(
            children: [
              // ============================================================
              // FILTER CHIPS
              // ============================================================
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    // All filter
                    FilterChip(
                      label: Text('All ($totalCount)'),
                      selected: _filter == 'all',
                      onSelected: (selected) {
                        setState(() => _filter = 'all');
                      },
                    ),
                    const SizedBox(width: 8),

                    // Active filter
                    FilterChip(
                      label: Text('Active ($activeCount)'),
                      selected: _filter == 'active',
                      onSelected: (selected) {
                        setState(() => _filter = 'active');
                      },
                    ),
                    const SizedBox(width: 8),

                    // Completed filter
                    FilterChip(
                      label: Text('Done ($completedCount)'),
                      selected: _filter == 'completed',
                      onSelected: (selected) {
                        setState(() => _filter = 'completed');
                      },
                    ),

                    const Spacer(),

                    // Clear completed button
                    if (completedCount > 0)
                      IconButton(
                        icon: const Icon(Icons.delete_sweep),
                        tooltip: 'Clear completed',
                        onPressed: _deleteCompletedTodos,
                      ),
                  ],
                ),
              ),

              const Divider(height: 1),

              // ============================================================
              // LISTVIEW - DISPLAY TODOS
              // ============================================================
              // Expanded makes ListView take remaining space
              Expanded(
                child: filteredTodos.isEmpty
                    ? Center(
                        child: Text(
                          _filter == 'active'
                              ? 'No active todos'
                              : 'No completed todos',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      )
                    : ListView.builder(
                        // How many items?
                        itemCount: filteredTodos.length,

                        // Build each item
                        itemBuilder: (context, index) {
                          final todo = filteredTodos[index];

                          return _TodoListItem(
                            todo: todo,
                            onToggle: () => _toggleTodoComplete(todo),
                            onEdit: () => _showEditTodoDialog(todo),
                            onDelete: () => _deleteTodo(todo),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),

      // ============================================================
      // FLOATING ACTION BUTTON - ADD TODO
      // ============================================================
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTodoDialog,
        tooltip: 'Add Todo',
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ============================================================
// TODO LIST ITEM WIDGET - INDIVIDUAL TODO IN LIST
// ============================================================
// Extracted to separate widget for better organization and performance
// Each todo is wrapped in Dismissible for swipe-to-delete
class _TodoListItem extends StatelessWidget {
  final TodoModel todo;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _TodoListItem({
    required this.todo,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      // ============================================================
      // DISMISSIBLE - SWIPE TO DELETE
      // ============================================================
      // Unique key for this todo (required by Dismissible)
      key: Key(todo.id.toString()),

      // Only allow swipe from right to left
      direction: DismissDirection.endToStart,

      // What to show behind the item when swiping
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        child: const Icon(
          Icons.delete,
          color: Colors.white,
        ),
      ),

      // Confirmation before deleting
      confirmDismiss: (direction) async {
        return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete Todo'),
            content: Text('Delete "${todo.title}"?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                child: const Text('Delete'),
              ),
            ],
          ),
        );
      },

      // Called when item is dismissed
      onDismissed: (direction) => onDelete(),

      child: ListTile(
        // ============================================================
        // CHECKBOX - TOGGLE COMPLETION
        // ============================================================
        leading: Checkbox(
          value: todo.isComplete,
          onChanged: (value) => onToggle(),
        ),

        // ============================================================
        // TITLE - TODO TEXT
        // ============================================================
        title: Text(
          todo.title,
          style: TextStyle(
            // Strike through if completed
            decoration: todo.isComplete
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            // Gray out if completed
            color: todo.isComplete
                ? Colors.grey
                : null,
          ),
        ),

        // ============================================================
        // SUBTITLE - CREATION TIME
        // ============================================================
        subtitle: Text(
          _formatDate(todo.createdAt),
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),

        // ============================================================
        // EDIT BUTTON
        // ============================================================
        trailing: IconButton(
          icon: const Icon(Icons.edit_outlined),
          onPressed: onEdit,
        ),

        // Tap to toggle completion
        onTap: onToggle,
      ),
    );
  }

  // ============================================================
  // FORMAT DATE - HUMAN-READABLE TIME
  // ============================================================
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        if (difference.inMinutes == 0) {
          return 'Just now';
        }
        return '${difference.inMinutes}m ago';
      }
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${date.month}/${date.day}/${date.year}';
    }
  }
}

// ============================================================
// COMPLETE FLOW DIAGRAM
// ============================================================
//
// 1. User logs in → Navigates to TodosScreen
//
// 2. StreamBuilder starts listening to DatabaseService.todosStream()
//    └─> Automatically updates UI when todos change!
//
// 3. User presses + button
//    └─> Shows dialog
//    └─> User types todo text
//    └─> Calls DatabaseService.createTodo()
//    └─> Stream emits new data
//    └─> UI rebuilds with new todo
//
// 4. User taps checkbox or todo item
//    └─> Calls DatabaseService.toggleTodoComplete()
//    └─> Stream emits updated data
//    └─> UI rebuilds with updated todo
//
// 5. User taps edit icon
//    └─> Shows dialog with current text
//    └─> User edits text
//    └─> Calls DatabaseService.updateTodoTitle()
//    └─> Stream emits updated data
//    └─> UI rebuilds
//
// 6. User swipes todo left
//    └─> Shows delete confirmation
//    └─> If confirmed, calls DatabaseService.deleteTodo()
//    └─> Stream emits updated data
//    └─> UI rebuilds without deleted todo
//
// ============================================================
