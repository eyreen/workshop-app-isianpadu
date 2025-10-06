// ============================================================                                       
// DATABASE SERVICE - CRUD OPERATIONS FOR TODOS                                                       
// ============================================================                                       
// This file handles all database operations for your Todo app                                        
//                                                                                                    
// CRUD stands for:                                                                                   
// - CREATE: Add new todos                                                                            
// - READ: Get/fetch todos                                                                            
// - UPDATE: Modify existing todos                                                                    
// - DELETE: Remove todos                                                                             
//                                                                                                    
// Think of this as your app's data manager - it talks to the                                         
// Supabase database and manages all your todo data!                                                  
//                                                                                                    
// ============================================================                                       
                                                                                                      
import 'supabase_service.dart';                                                                       
                                                                                                      
// ============================================================                                       
// WHAT IS A DATABASE?                                                                                
// ============================================================                                       
// A database is like a digital filing cabinet that stores your data                                  
// in an organized way. Instead of saving everything in one messy pile,                               
// you organize it into TABLES (like different drawers in the cabinet).                               
//                                                                                                    
// Example Todo Table Structure:                                                                      
// ┌─────┬──────────┬─────────────────────┬──────────────┬─────────────┐                              
// │ id  │ user_id  │ title               │ is_complete  │ created_at  │                              
// ├─────┼──────────┼─────────────────────┼──────────────┼─────────────┤                              
// │ 1   │ abc-123  │ "Buy milk"          │ false        │ 2024-01-01  │                              
// │ 2   │ abc-123  │ "Walk the dog"      │ true         │ 2024-01-02  │                              
// │ 3   │ xyz-789  │ "Finish homework"   │ false        │ 2024-01-03  │                              
// └─────┴──────────┴─────────────────────┴──────────────┴─────────────┘                              
//                                                                                                    
// Each row is one todo item!                                                                         
// ============================================================                                       
                                                                                                      
class DatabaseService {                                                                               
  // ============================================================                                     
  // CREATE - ADD A NEW TODO                                                                          
  // ============================================================                                     
  // Creates a new todo item and saves it to the database                                             
  //                                                                                                  
  // HOW IT WORKS:                                                                                    
  // 1. Get the currently logged-in user's ID                                                         
  // 2. Create a new row in the 'todos' table                                                         
  // 3. Include: title, user_id, is_complete (default false)                                          
  // 4. Supabase auto-generates: id, created_at                                                       
  //                                                                                                  
  // PARAMETERS:                                                                                      
  // - title: The todo text (e.g., "Buy groceries")                                                   
  //                                                                                                  
  // RETURNS:                                                                                         
  // - Map<String, dynamic>: The newly created todo object                                            
  //                                                                                                  
  // THROWS:                                                                                          
  // - Error if user is not logged in                                                                 
  // - Error if database insert fails                                                                 
  //                                                                                                  
  // EXAMPLE USAGE:                                                                                   
  // final newTodo = await DatabaseService.createTodo('Learn Flutter');                               
  // print('Created todo with id: ${newTodo['id']}');                                                 
  // ============================================================                                     
                                                                                                      
  static Future<Map<String, dynamic>> createTodo(String title) async {                                
    try {                                                                                             
      // STEP 1: Get current user ID (who is creating this todo?)                                     
      final userId = SupabaseService.userId;                                                          
                                                                                                      
      // STEP 2: Check if user is logged in                                                           
      if (userId == null) {                                                                           
        throw Exception('User not logged in! Please sign in first.');                                 
      }                                                                                               
                                                                                                      
      // STEP 3: Insert new todo into database                                                        
      // .from('todos') = Select the 'todos' table                                                    
      // .insert() = Add a new row                                                                    
      // .select() = Return the inserted data                                                         
      // .single() = Return just one object (not a list)                                              
      final response = await SupabaseService.client                                                   
          .from('todos') // Which table?                                                              
          .insert({                                                                                   
            // What data to insert?                                                                   
            'title': title, // The todo text                                                          
            'user_id': userId, // Who owns this todo?                                                 
            'is_complete': false, // New todos start as incomplete                                    
            // Note: 'id' and 'created_at' are auto-generated by Supabase!                            
          })                                                                                          
          .select() // Get the data back after inserting                                              
          .single(); // Return just this one todo (not array)                                         
                                                                                                      
      print('✅ Todo created successfully: $title');                                                  
      return response;                                                                                
    } catch (e) {                                                                                     
      print('❌ Error creating todo: $e');                                                            
      rethrow; // Pass error to UI to show user                                                       
    }                                                                                                 
  }                                                                                                   
                                                                                                      
  // ============================================================                                     
  // READ - GET ALL TODOS FOR CURRENT USER                                                            
  // ============================================================                                     
  // Fetches all todo items that belong to the logged-in user                                         
  //                                                                                                  
  // HOW IT WORKS:                                                                                    
  // 1. Get current user's ID                                                                         
  // 2. Query database: "Give me all todos where user_id = current user"                              
  // 3. Sort by newest first (created_at descending)                                                  
  // 4. Return list of todos                                                                          
  //                                                                                                  
  // RETURNS:                                                                                         
  // - List<Map<String, dynamic>>: List of all user's todos                                           
  //   Each todo looks like: {id: 1, title: "...", is_complete: false, ...}                           
  //                                                                                                  
  // THROWS:                                                                                          
  // - Error if user is not logged in                                                                 
  // - Error if database query fails                                                                  
  //                                                                                                  
  // EXAMPLE USAGE:                                                                                   
  // final todos = await DatabaseService.getTodos();                                                  
  // for (var todo in todos) {                                                                        
  //   print('${todo['title']}: ${todo['is_complete'] ? '✓' : '○'}');                                │
  // }                                                                                                
  // ============================================================                                     
                                                                                                      
  static Future<List<Map<String, dynamic>>> getTodos() async {                                        
    try {                                                                                             
      // STEP 1: Get current user ID                                                                  
      final userId = SupabaseService.userId;                                                          
                                                                                                      
      // STEP 2: Check if user is logged in                                                           
      if (userId == null) {                                                                           
        throw Exception('User not logged in!');                                                       
      }                                                                                               
                                                                                                      
      // STEP 3: Query database for user's todos                                                      
      // .from('todos') = Use the 'todos' table                                                       
      // .select() = Get data (like SQL SELECT)                                                       
      // .eq('user_id', userId) = WHERE user_id equals current user                                   
      // .order() = Sort results by created_at, newest first                                          
      final response = await SupabaseService.client                                                   
          .from('todos') // Which table?                                                              
          .select() // Get all columns (id, title, is_complete, etc.)                                 
          .eq('user_id', userId) // Only this user's todos (security!)                                
          .order('created_at', ascending: false); // Newest first                                     
                                                                                                      
      print('✅ Fetched ${response.length} todos');                                                   
      return List<Map<String, dynamic>>.from(response);                                               
    } catch (e) {                                                                                     
      print('❌ Error fetching todos: $e');                                                           
      rethrow;                                                                                        
    }                                                                                                 
  }                                                                                                   
                                                                                                      
  // ============================================================                                     
  // READ - GET A SINGLE TODO BY ID                                                                   
  // ============================================================                                     
  // Fetches one specific todo by its ID                                                              
  //                                                                                                  
  // PARAMETERS:                                                                                      
  // - id: The todo's unique ID                                                                       
  //                                                                                                  
  // RETURNS:                                                                                         
  // - Map<String, dynamic>: The todo object                                                          
  //                                                                                                  
  // EXAMPLE USAGE:                                                                                   
  // final todo = await DatabaseService.getTodoById(5);                                               
  // print('Todo: ${todo['title']}');                                                                 
  // ============================================================                                     
                                                                                                      
  static Future<Map<String, dynamic>> getTodoById(int id) async {                                     
    try {                                                                                             
      // Query: Get todo WHERE id matches                                                             
      final response = await SupabaseService.client                                                   
          .from('todos')                                                                              
          .select()                                                                                   
          .eq('id', id) // Find todo with this ID                                                     
          .single(); // Return just this one todo                                                     
                                                                                                      
      return response;                                                                                
    } catch (e) {                                                                                     
      print('❌ Error fetching todo: $e');                                                            
      rethrow;                                                                                        
    }                                                                                                 
  }                                                                                                   
                                                                                                      
  // ============================================================                                     
  // UPDATE - TOGGLE TODO COMPLETION STATUS                                                           
  // ============================================================                                     
  // Marks a todo as complete or incomplete                                                           
  //                                                                                                  
  // HOW IT WORKS:                                                                                    
  // 1. Find the todo by its ID                                                                       
  // 2. Update the 'is_complete' field                                                                
  // 3. Return the updated todo                                                                       
  //                                                                                                  
  // PARAMETERS:                                                                                      
  // - id: Which todo to update                                                                       
  // - isComplete: true = mark as done, false = mark as not done                                      
  //                                                                                                  
  // RETURNS:                                                                                         
  // - Map<String, dynamic>: The updated todo                                                         
  //                                                                                                  
  // EXAMPLE USAGE:                                                                                   
  // // Mark todo #5 as complete                                                                      
  // await DatabaseService.toggleTodoComplete(5, true);                                               
  //                                                                                                  
  // // Mark todo #5 as incomplete                                                                    
  // await DatabaseService.toggleTodoComplete(5, false);                                              
  // ============================================================                                     
                                                                                                      
  static Future<Map<String, dynamic>> toggleTodoComplete({                                            
    required int id,                                                                                  
    required bool isComplete,                                                                         
  }) async {                                                                                          
    try {                                                                                             
      // STEP 1: Update the todo in database                                                          
      // .update() = Modify existing row                                                              
      // .eq() = WHERE id matches (find the right todo)                                               
      // .select() = Return updated data                                                              
      final response = await SupabaseService.client                                                   
          .from('todos')                                                                              
          .update({                                                                                   
            'is_complete': isComplete, // Set new completion status                                   
          })                                                                                          
          .eq('id', id) // Which todo to update?                                                      
          .select()                                                                                   
          .single();                                                                                  
                                                                                                      
      print('✅ Todo ${isComplete ? 'completed' : 'uncompleted'}');                                   
      return response;                                                                                
    } catch (e) {                                                                                     
      print('❌ Error updating todo: $e');                                                            
      rethrow;                                                                                        
    }                                                                                                 
  }                                                                                                   
                                                                                                      
  // ============================================================                                     
  // UPDATE - EDIT TODO TITLE                                                                         
  // ============================================================                                     
  // Changes the text of an existing todo                                                             
  //                                                                                                  
  // PARAMETERS:                                                                                      
  // - id: Which todo to edit                                                                         
  // - newTitle: The new text for the todo                                                            
  //                                                                                                  
  // RETURNS:                                                                                         
  // - Map<String, dynamic>: The updated todo                                                         
  //                                                                                                  
  // EXAMPLE USAGE:                                                                                   
  // await DatabaseService.updateTodoTitle(                                                           
  //   id: 5,                                                                                         
  //   newTitle: 'Buy organic milk',                                                                  
  // );                                                                                               
  // ============================================================                                     
                                                                                                      
  static Future<Map<String, dynamic>> updateTodoTitle({                                               
    required int id,                                                                                  
    required String newTitle,                                                                         
  }) async {                                                                                          
    try {                                                                                             
      final response = await SupabaseService.client                                                   
          .from('todos')                                                                              
          .update({                                                                                   
            'title': newTitle, // Change the todo text                                                
          })                                                                                          
          .eq('id', id)                                                                               
          .select()                                                                                   
          .single();                                                                                  
                                                                                                      
      print('✅ Todo title updated to: $newTitle');                                                   
      return response;                                                                                
    } catch (e) {                                                                                     
      print('❌ Error updating todo title: $e');                                                      
      rethrow;                                                                                        
    }                                                                                                 
  }                                                                                                   
                                                                                                      
  // ============================================================                                     
  // DELETE - REMOVE A TODO                                                                           
  // ============================================================                                     
  // Permanently deletes a todo from the database                                                     
  //                                                                                                  
  // HOW IT WORKS:                                                                                    
  // 1. Find the todo by its ID                                                                       
  // 2. Delete it from the database                                                                   
  // 3. It's gone forever! (unless you have backups)                                                  
  //                                                                                                  
  // PARAMETERS:                                                                                      
  // - id: Which todo to delete                                                                       
  //                                                                                                  
  // RETURNS:                                                                                         
  // - void (nothing)                                                                                 
  //                                                                                                  
  // WARNING: This action cannot be undone!                                                           
  // Consider adding a "trash" feature instead of permanent deletion                                  
  //                                                                                                  
  // EXAMPLE USAGE:                                                                                   
  // await DatabaseService.deleteTodo(5); // Delete todo #5                                           
  // ============================================================                                     
                                                                                                      
  static Future<void> deleteTodo(int id) async {                                                      
    try {                                                                                             
      // .delete() = Remove row from table                                                            
      // .eq() = WHERE id matches (which row to delete)                                               
      await SupabaseService.client                                                                    
          .from('todos')                                                                              
          .delete()                                                                                   
          .eq('id', id); // Delete todo with this ID                                                  
                                                                                                      
      print('✅ Todo deleted');                                                                       
    } catch (e) {                                                                                     
      print('❌ Error deleting todo: $e');                                                            
      rethrow;                                                                                        
    }                                                                                                 
  }                                                                                                   
                                                                                                      
  // ============================================================                                     
  // DELETE - REMOVE ALL COMPLETED TODOS                                                              
  // ============================================================                                     
  // Deletes all todos that are marked as complete                                                    
  // Useful for "Clear Completed" button                                                              
  //                                                                                                  
  // HOW IT WORKS:                                                                                    
  // 1. Find all todos where is_complete = true AND user_id = current user                            
  // 2. Delete them all at once                                                                       
  //                                                                                                  
  // RETURNS:                                                                                         
  // - void (nothing)                                                                                 
  //                                                                                                  
  // EXAMPLE USAGE:                                                                                   
  // await DatabaseService.deleteCompletedTodos();                                                    
  // // All completed todos are now deleted                                                           
  // ============================================================                                     
                                                                                                      
  static Future<void> deleteCompletedTodos() async {                                                  
    try {                                                                                             
      final userId = SupabaseService.userId;                                                          
                                                                                                      
      if (userId == null) {                                                                           
        throw Exception('User not logged in!');                                                       
      }                                                                                               
                                                                                                      
      // Delete WHERE is_complete = true AND user_id = current user                                   
      await SupabaseService.client                                                                    
          .from('todos')                                                                              
          .delete()                                                                                   
          .eq('user_id', userId) // Only this user's todos                                            
          .eq('is_complete', true); // Only completed ones                                            
                                                                                                      
      print('✅ All completed todos deleted');                                                        
    } catch (e) {                                                                                     
      print('❌ Error deleting completed todos: $e');                                                 
      rethrow;                                                                                        
    }                                                                                                 
  }                                                                                                   
                                                                                                      
  // ============================================================                                     
  // ADVANCED - LISTEN TO REAL-TIME CHANGES                                                           
  // ============================================================                                     
  // Supabase can notify your app INSTANTLY when data changes!                                        
  // This is called "real-time subscriptions"                                                         
  //                                                                                                  
  // HOW IT WORKS:                                                                                    
  // 1. Subscribe to the 'todos' table                                                                
  // 2. When ANY todo is added/updated/deleted, you get notified                                      
  // 3. Your UI can update automatically!                                                             
  //                                                                                                  
  // RETURNS:                                                                                         
  // - Stream<List<Map<String, dynamic>>>: A live stream of todos                                     
  //                                                                                                  
  // EXAMPLE USAGE IN WIDGET:                                                                         
  // StreamBuilder(                                                                                   
  //   stream: DatabaseService.todosStream(),                                                         
  //   builder: (context, snapshot) {                                                                 
  //     if (snapshot.hasData) {                                                                      
  //       final todos = snapshot.data!;                                                              
  //       return ListView.builder(...);                                                              
  //     }                                                                                            
  //   },                                                                                             
  // )                                                                                                
  // ============================================================                                     
                                                                                                      
  static Stream<List<Map<String, dynamic>>> todosStream() {                                           
    final userId = SupabaseService.userId;                                                            
                                                                                                      
    if (userId == null) {                                                                             
      // Return empty stream if not logged in                                                         
      return Stream.value([]);                                                                        
    }                                                                                                 
                                                                                                      
    // Create real-time subscription                                                                  
    // Every time the 'todos' table changes, this stream emits new data                               
    return SupabaseService.client                                                                     
        .from('todos')                                                                                
        .stream(primaryKey: ['id']) // Track changes by 'id' column                                   
        .eq('user_id', userId) // Only this user's todos                                              
        .order('created_at', ascending: false)                                                        
        .map((data) => List<Map<String, dynamic>>.from(data));                                        
  }                                                                                                   
                                                                                                      
  // ============================================================                                     
  // STATISTICS - GET TODO COUNTS                                                                     
  // ============================================================                                     
  // Gets summary statistics about user's todos                                                       
  //                                                                                                  
  // RETURNS:                                                                                         
  // - Map with keys:                                                                                 
  //   - 'total': Total number of todos                                                               
  //   - 'completed': Number of completed todos                                                       
  //   - 'active': Number of incomplete todos                                                         
  //                                                                                                  
  // EXAMPLE USAGE:                                                                                   
  // final stats = await DatabaseService.getTodoStats();                                              
  // print('You have ${stats['active']} todos to do!');                                               
  // ============================================================                                     
                                                                                                      
  static Future<Map<String, int>> getTodoStats() async {                                              
    try {                                                                                             
      final todos = await getTodos();                                                                 
                                                                                                      
      final total = todos.length;                                                                     
      final completed = todos.where((todo) => todo['is_complete'] == true).length;                    
      final active = total - completed;                                                               
                                                                                                      
      return {                                                                                        
        'total': total,                                                                               
        'completed': completed,                                                                       
        'active': active,                                                                             
      };                                                                                              
    } catch (e) {                                                                                     
      print('❌ Error getting stats: $e');                                                            
      return {'total': 0, 'completed': 0, 'active': 0};                                               
    }                                                                                                 
  }                                                                                                   
}                                                                                                     
                                                                                                      
// ============================================================                                       
// COMPLETE USAGE EXAMPLE - PUTTING IT ALL TOGETHER                                                   
// ============================================================                                       
//                                                                                                    
// // 1. CREATE A TODO                                                                                
// await DatabaseService.createTodo('Buy groceries');                                                 
//                                                                                                    
// // 2. GET ALL TODOS                                                                                
// final todos = await DatabaseService.getTodos();                                                    
// for (var todo in todos) {                                                                          
//   print('${todo['title']}: ${todo['is_complete']}');                                               
// }                                                                                                  
//                                                                                                    
// // 3. MARK TODO AS COMPLETE                                                                        
// await DatabaseService.toggleTodoComplete(id: 1, isComplete: true);                                 
//                                                                                                    
// // 4. EDIT A TODO                                                                                  
// await DatabaseService.updateTodoTitle(id: 1, newTitle: 'Buy organic groceries');                   
//                                                                                                    
// // 5. DELETE A TODO                                                                                
// await DatabaseService.deleteTodo(1);                                                               
//                                                                                                    
// // 6. GET STATISTICS                                                                               
// final stats = await DatabaseService.getTodoStats();                                                
// print('Total: ${stats['total']}, Active: ${stats['active']}');                                     
//                                                                                                    
// // 7. LISTEN TO REAL-TIME UPDATES                                                                  
// StreamBuilder(                                                                                     
//   stream: DatabaseService.todosStream(),                                                           
//   builder: (context, snapshot) {                                                                   
//     // UI updates automatically when todos change!                                                 
//   },                                                                                               
// )                                                                                                  
//                                                                                                    
// ============================================================                                       
// ROW LEVEL SECURITY (RLS) - IMPORTANT!                                                              
// ============================================================                                       
//                                                                                                    
// You MUST set up Row Level Security in Supabase to protect user data!                               
// Without RLS, users can see each other's todos (security risk!)                                     
//                                                                                                    
// Run this SQL in Supabase Dashboard → SQL Editor:                                                   
//                                                                                                    
// -- Enable RLS on todos table                                                                       
// ALTER TABLE todos ENABLE ROW LEVEL SECURITY;                                                       
//                                                                                                    
// -- Allow users to see only their own todos                                                         
// CREATE POLICY "Users can view own todos"                                                           
// ON todos FOR SELECT                                                                                
// USING (auth.uid() = user_id);                                                                      
//                                                                                                    
// -- Allow users to insert their own todos                                                           
// CREATE POLICY "Users can create own todos"                                                         
// ON todos FOR INSERT                                                                                
// WITH CHECK (auth.uid() = user_id);                                                                 
//                                                                                                    
// -- Allow users to update only their own todos                                                      
// CREATE POLICY "Users can update own todos"                                                         
// ON todos FOR UPDATE                                                                                
// USING (auth.uid() = user_id);                                                                      
//                                                                                                    
// -- Allow users to delete only their own todos                                                      
// CREATE POLICY "Users can delete own todos"                                                         
// ON todos FOR DELETE                                                                                
// USING (auth.uid() = user_id);                                                                      
//                                                                                                    
// Now your data is secure! Users can only access their own todos.                                    
//                                                                                                    
// ============================================================  