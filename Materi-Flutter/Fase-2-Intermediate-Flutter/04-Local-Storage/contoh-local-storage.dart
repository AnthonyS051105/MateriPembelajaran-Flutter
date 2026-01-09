// ============================================================================
// CONTOH LENGKAP LOCAL STORAGE
// ============================================================================
// File ini berisi implementasi lengkap 2 metode local storage:
// 1. SharedPreferences (Simple key-value storage)
// 2. Hive (Fast NoSQL database)
// 
// Setiap baris kode dijelaskan dengan detail untuk pemahaman mendalam
// ============================================================================

import 'dart:convert'; // Untuk JSON encoding/decoding
import 'package:flutter/material.dart';

// CATATAN PENTING:
// Untuk menjalankan contoh SharedPreferences dan Hive, Anda perlu:
// 1. Tambahkan dependencies di pubspec.yaml:
//    - shared_preferences: ^2.2.2
//    - hive: ^2.2.3
//    - hive_flutter: ^1.1.0
// 2. Uncomment import dan kode terkait
// 3. Run aplikasi

// Untuk demo ini, kita fokus ke konsep dan implementasi manual dulu

// ============================================================================
// BAGIAN 1: MODELS (Data Structure)
// ============================================================================

/// Model User untuk demonstrasi storage
class User {
  final String id;
  final String name;
  final String email;
  final int age;
  final bool isPremium;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.age,
    required this.isPremium,
  });

  /// Convert User object ke Map (untuk JSON serialization)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'age': age,
      'isPremium': isPremium,
    };
  }

  /// Create User object dari Map (JSON deserialization)
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      age: json['age'] as int,
      isPremium: json['isPremium'] as bool,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, age: $age, isPremium: $isPremium)';
  }
}

/// Model Todo untuk demonstrasi list storage
class Todo {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime createdAt;

  Todo({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      isCompleted: json['isCompleted'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  /// Create copy dengan beberapa field berubah
  Todo copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'Todo(id: $id, title: $title, completed: $isCompleted)';
  }
}

/// Model Settings untuk demonstrasi preferences
class AppSettings {
  final bool isDarkMode;
  final String language;
  final double fontSize;
  final bool notificationsEnabled;

  AppSettings({
    required this.isDarkMode,
    required this.language,
    required this.fontSize,
    required this.notificationsEnabled,
  });

  /// Default settings
  factory AppSettings.defaults() {
    return AppSettings(
      isDarkMode: false,
      language: 'en',
      fontSize: 14.0,
      notificationsEnabled: true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isDarkMode': isDarkMode,
      'language': language,
      'fontSize': fontSize,
      'notificationsEnabled': notificationsEnabled,
    };
  }

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    return AppSettings(
      isDarkMode: json['isDarkMode'] as bool,
      language: json['language'] as String,
      fontSize: (json['fontSize'] as num).toDouble(),
      notificationsEnabled: json['notificationsEnabled'] as bool,
    );
  }

  AppSettings copyWith({
    bool? isDarkMode,
    String? language,
    double? fontSize,
    bool? notificationsEnabled,
  }) {
    return AppSettings(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      language: language ?? this.language,
      fontSize: fontSize ?? this.fontSize,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}

// ============================================================================
// BAGIAN 2: SHARED PREFERENCES SERVICE
// ============================================================================

/*
import 'package:shared_preferences/shared_preferences.dart';

/// Service class untuk handle SharedPreferences operations
/// Ini adalah wrapper yang memudahkan penggunaan SharedPreferences
class SharedPreferencesService {
  // Singleton instance
  static SharedPreferences? _prefs;

  // Keys constants - gunakan const untuk avoid typos
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyAuthToken = 'auth_token';
  static const String _keyUserId = 'user_id';
  static const String _keyUserData = 'user_data';
  static const String _keySettings = 'app_settings';
  static const String _keyTodoList = 'todo_list';
  static const String _keyCounter = 'counter';
  static const String _keyFirstLaunch = 'first_launch';

  /// Initialize SharedPreferences
  /// Panggil method ini di main() atau splash screen
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    print('✅ SharedPreferences initialized');
  }

  /// Get SharedPreferences instance
  /// Throw error jika belum init
  static SharedPreferences get instance {
    if (_prefs == null) {
      throw Exception('SharedPreferences not initialized. Call init() first.');
    }
    return _prefs!;
  }

  // ========================================================================
  // AUTHENTICATION METHODS
  // ========================================================================

  /// Save login session
  static Future<bool> saveLoginSession({
    required String token,
    required String userId,
  }) async {
    try {
      await instance.setString(_keyAuthToken, token);
      await instance.setString(_keyUserId, userId);
      await instance.setBool(_keyIsLoggedIn, true);
      print('✅ Login session saved');
      return true;
    } catch (e) {
      print('❌ Error saving login session: $e');
      return false;
    }
  }

  /// Clear login session (logout)
  static Future<bool> clearLoginSession() async {
    try {
      await instance.remove(_keyAuthToken);
      await instance.remove(_keyUserId);
      await instance.remove(_keyUserData);
      await instance.setBool(_keyIsLoggedIn, false);
      print('✅ Login session cleared');
      return true;
    } catch (e) {
      print('❌ Error clearing login session: $e');
      return false;
    }
  }

  /// Check if user is logged in
  static bool get isLoggedIn {
    return instance.getBool(_keyIsLoggedIn) ?? false;
  }

  /// Get auth token
  static String? get authToken {
    return instance.getString(_keyAuthToken);
  }

  /// Get user ID
  static String? get userId {
    return instance.getString(_keyUserId);
  }

  // ========================================================================
  // USER DATA METHODS
  // ========================================================================

  /// Save user data as JSON string
  static Future<bool> saveUser(User user) async {
    try {
      // Convert User object to JSON string
      final jsonString = jsonEncode(user.toJson());
      
      // Save JSON string to SharedPreferences
      await instance.setString(_keyUserData, jsonString);
      print('✅ User saved: ${user.name}');
      return true;
    } catch (e) {
      print('❌ Error saving user: $e');
      return false;
    }
  }

  /// Load user data from JSON string
  static User? getUser() {
    try {
      // Get JSON string from SharedPreferences
      final jsonString = instance.getString(_keyUserData);
      
      // Return null if not exists
      if (jsonString == null) return null;
      
      // Parse JSON string to Map
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      
      // Create User object from Map
      final user = User.fromJson(jsonMap);
      print('✅ User loaded: ${user.name}');
      return user;
    } catch (e) {
      print('❌ Error loading user: $e');
      return null;
    }
  }

  // ========================================================================
  // SETTINGS METHODS
  // ========================================================================

  /// Save app settings
  static Future<bool> saveSettings(AppSettings settings) async {
    try {
      final jsonString = jsonEncode(settings.toJson());
      await instance.setString(_keySettings, jsonString);
      print('✅ Settings saved');
      return true;
    } catch (e) {
      print('❌ Error saving settings: $e');
      return false;
    }
  }

  /// Load app settings
  static AppSettings getSettings() {
    try {
      final jsonString = instance.getString(_keySettings);
      
      if (jsonString == null) {
        // Return default settings jika belum pernah save
        return AppSettings.defaults();
      }
      
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      final settings = AppSettings.fromJson(jsonMap);
      print('✅ Settings loaded');
      return settings;
    } catch (e) {
      print('❌ Error loading settings: $e');
      return AppSettings.defaults();
    }
  }

  // ========================================================================
  // TODO LIST METHODS
  // ========================================================================

  /// Save todo list as JSON string
  static Future<bool> saveTodoList(List<Todo> todos) async {
    try {
      // Convert List<Todo> to List<Map>
      final jsonList = todos.map((todo) => todo.toJson()).toList();
      
      // Convert List<Map> to JSON string
      final jsonString = jsonEncode(jsonList);
      
      // Save to SharedPreferences
      await instance.setString(_keyTodoList, jsonString);
      print('✅ Todo list saved (${todos.length} items)');
      return true;
    } catch (e) {
      print('❌ Error saving todo list: $e');
      return false;
    }
  }

  /// Load todo list
  static List<Todo> getTodoList() {
    try {
      final jsonString = instance.getString(_keyTodoList);
      
      if (jsonString == null) return [];
      
      // Parse JSON string to List
      final jsonList = jsonDecode(jsonString) as List<dynamic>;
      
      // Convert List<Map> to List<Todo>
      final todos = jsonList
          .map((json) => Todo.fromJson(json as Map<String, dynamic>))
          .toList();
      
      print('✅ Todo list loaded (${todos.length} items)');
      return todos;
    } catch (e) {
      print('❌ Error loading todo list: $e');
      return [];
    }
  }

  // ========================================================================
  // SIMPLE VALUE METHODS
  // ========================================================================

  /// Save counter value
  static Future<bool> saveCounter(int value) async {
    try {
      await instance.setInt(_keyCounter, value);
      return true;
    } catch (e) {
      print('❌ Error saving counter: $e');
      return false;
    }
  }

  /// Get counter value
  static int getCounter() {
    return instance.getInt(_keyCounter) ?? 0;
  }

  /// Increment counter
  static Future<int> incrementCounter() async {
    final current = getCounter();
    final newValue = current + 1;
    await saveCounter(newValue);
    return newValue;
  }

  /// Check if first launch
  static bool get isFirstLaunch {
    return instance.getBool(_keyFirstLaunch) ?? true;
  }

  /// Mark first launch as completed
  static Future<void> setFirstLaunchCompleted() async {
    await instance.setBool(_keyFirstLaunch, false);
  }

  // ========================================================================
  // UTILITY METHODS
  // ========================================================================

  /// Get all keys
  static Set<String> getAllKeys() {
    return instance.getKeys();
  }

  /// Clear all data
  static Future<bool> clearAll() async {
    try {
      await instance.clear();
      print('✅ All data cleared');
      return true;
    } catch (e) {
      print('❌ Error clearing data: $e');
      return false;
    }
  }

  /// Reload from disk
  static Future<void> reload() async {
    await instance.reload();
    print('✅ Data reloaded from disk');
  }

  /// Check if key exists
  static bool containsKey(String key) {
    return instance.containsKey(key);
  }
}
*/

// ============================================================================
// BAGIAN 3: HIVE SERVICE
// ============================================================================

/*
import 'package:hive_flutter/hive_flutter.dart';

/// Service class untuk handle Hive operations
class HiveService {
  // Box names
  static const String usersBox = 'users';
  static const String todosBox = 'todos';
  static const String settingsBox = 'settings';
  static const String cacheBox = 'cache';

  /// Initialize Hive
  /// Panggil di main() sebelum runApp()
  static Future<void> init() async {
    // Initialize Hive untuk Flutter
    await Hive.initFlutter();
    
    // Register adapters jika ada custom types
    // Hive.registerAdapter(UserAdapter());
    
    // Open boxes yang akan digunakan
    await Hive.openBox(usersBox);
    await Hive.openBox(todosBox);
    await Hive.openBox(settingsBox);
    await Hive.openBox(cacheBox);
    
    print('✅ Hive initialized with ${Hive.box(usersBox).length} users');
  }

  // ========================================================================
  // USER METHODS
  // ========================================================================

  /// Save user
  static Future<void> saveUser(User user) async {
    final box = Hive.box(usersBox);
    
    // Save user as Map (Hive bisa simpan Map langsung)
    await box.put(user.id, user.toJson());
    print('✅ User saved: ${user.name}');
  }

  /// Get user by ID
  static User? getUser(String userId) {
    final box = Hive.box(usersBox);
    
    final userData = box.get(userId);
    if (userData == null) return null;
    
    return User.fromJson(Map<String, dynamic>.from(userData));
  }

  /// Get all users
  static List<User> getAllUsers() {
    final box = Hive.box(usersBox);
    
    return box.values
        .map((data) => User.fromJson(Map<String, dynamic>.from(data)))
        .toList();
  }

  /// Delete user
  static Future<void> deleteUser(String userId) async {
    final box = Hive.box(usersBox);
    await box.delete(userId);
    print('✅ User deleted: $userId');
  }

  /// Check if user exists
  static bool userExists(String userId) {
    final box = Hive.box(usersBox);
    return box.containsKey(userId);
  }

  // ========================================================================
  // TODO METHODS
  // ========================================================================

  /// Add todo (auto-increment key)
  static Future<int> addTodo(Todo todo) async {
    final box = Hive.box(todosBox);
    
    // add() return auto-generated key (index)
    final key = await box.add(todo.toJson());
    print('✅ Todo added: ${todo.title} (key: $key)');
    return key;
  }

  /// Get todo by key
  static Todo? getTodo(int key) {
    final box = Hive.box(todosBox);
    
    final todoData = box.get(key);
    if (todoData == null) return null;
    
    return Todo.fromJson(Map<String, dynamic>.from(todoData));
  }

  /// Get all todos
  static List<Todo> getAllTodos() {
    final box = Hive.box(todosBox);
    
    return box.values
        .map((data) => Todo.fromJson(Map<String, dynamic>.from(data)))
        .toList();
  }

  /// Update todo
  static Future<void> updateTodo(int key, Todo todo) async {
    final box = Hive.box(todosBox);
    await box.put(key, todo.toJson());
    print('✅ Todo updated: ${todo.title}');
  }

  /// Delete todo
  static Future<void> deleteTodo(int key) async {
    final box = Hive.box(todosBox);
    await box.delete(key);
    print('✅ Todo deleted (key: $key)');
  }

  /// Get completed todos
  static List<Todo> getCompletedTodos() {
    return getAllTodos().where((todo) => todo.isCompleted).toList();
  }

  /// Get pending todos
  static List<Todo> getPendingTodos() {
    return getAllTodos().where((todo) => !todo.isCompleted).toList();
  }

  /// Clear all todos
  static Future<void> clearAllTodos() async {
    final box = Hive.box(todosBox);
    await box.clear();
    print('✅ All todos cleared');
  }

  // ========================================================================
  // SETTINGS METHODS
  // ========================================================================

  /// Save settings
  static Future<void> saveSettings(AppSettings settings) async {
    final box = Hive.box(settingsBox);
    await box.put('app_settings', settings.toJson());
    print('✅ Settings saved');
  }

  /// Get settings
  static AppSettings getSettings() {
    final box = Hive.box(settingsBox);
    
    final settingsData = box.get('app_settings');
    if (settingsData == null) return AppSettings.defaults();
    
    return AppSettings.fromJson(Map<String, dynamic>.from(settingsData));
  }

  // ========================================================================
  // CACHE METHODS
  // ========================================================================

  /// Cache API response dengan expiry time
  static Future<void> cacheData(
    String key,
    dynamic data, {
    Duration expiry = const Duration(hours: 1),
  }) async {
    final box = Hive.box(cacheBox);
    
    await box.put(key, {
      'data': data,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'expiry': expiry.inMilliseconds,
    });
    
    print('✅ Data cached: $key');
  }

  /// Get cached data (return null jika expired)
  static dynamic getCachedData(String key) {
    final box = Hive.box(cacheBox);
    
    final cached = box.get(key);
    if (cached == null) return null;
    
    // Check if expired
    final timestamp = cached['timestamp'] as int;
    final expiry = cached['expiry'] as int;
    final now = DateTime.now().millisecondsSinceEpoch;
    
    if (now - timestamp > expiry) {
      // Cache expired, delete it
      box.delete(key);
      print('⏰ Cache expired: $key');
      return null;
    }
    
    print('✅ Cache hit: $key');
    return cached['data'];
  }

  /// Clear cache
  static Future<void> clearCache() async {
    final box = Hive.box(cacheBox);
    await box.clear();
    print('✅ Cache cleared');
  }

  /// Clear expired cache entries
  static Future<void> clearExpiredCache() async {
    final box = Hive.box(cacheBox);
    final now = DateTime.now().millisecondsSinceEpoch;
    final keysToDelete = <dynamic>[];
    
    for (var key in box.keys) {
      final cached = box.get(key);
      if (cached != null) {
        final timestamp = cached['timestamp'] as int;
        final expiry = cached['expiry'] as int;
        
        if (now - timestamp > expiry) {
          keysToDelete.add(key);
        }
      }
    }
    
    await box.deleteAll(keysToDelete);
    print('✅ Cleared ${keysToDelete.length} expired cache entries');
  }

  // ========================================================================
  // UTILITY METHODS
  // ========================================================================

  /// Close all boxes
  static Future<void> closeAll() async {
    await Hive.close();
    print('✅ All boxes closed');
  }

  /// Delete box from disk
  static Future<void> deleteBox(String boxName) async {
    await Hive.deleteBoxFromDisk(boxName);
    print('✅ Box deleted: $boxName');
  }

  /// Get box statistics
  static Map<String, int> getStatistics() {
    return {
      'users': Hive.box(usersBox).length,
      'todos': Hive.box(todosBox).length,
      'settings': Hive.box(settingsBox).length,
      'cache': Hive.box(cacheBox).length,
    };
  }

  /// Listen to box changes
  static Stream<BoxEvent> watchBox(String boxName) {
    return Hive.box(boxName).watch();
  }
}
*/

// ============================================================================
// BAGIAN 4: FLUTTER UI DEMO
// ============================================================================

/// Main app
void main() async {
  // Ensure Flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize storage services
  // Uncomment setelah install packages:
  // await SharedPreferencesService.init();
  // await HiveService.init();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Local Storage Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const LocalStorageDemo(),
      debugShowCheckedModeBanner: false,
    );
  }
}

/// Main demo screen
class LocalStorageDemo extends StatefulWidget {
  const LocalStorageDemo({super.key});

  @override
  State<LocalStorageDemo> createState() => _LocalStorageDemoState();
}

class _LocalStorageDemoState extends State<LocalStorageDemo> {
  String _output = 'Pilih demo untuk melihat contoh implementasi';
  bool _isLoading = false;

  // ========================================================================
  // DEMO METHODS
  // ========================================================================

  /// Demo 1: SharedPreferences - Simple Values
  void _demoSharedPrefsSimple() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      // Simulate SharedPreferences operations
      final demoOutput = '''
📝 DEMO 1: SharedPreferences - Simple Values

// Save simple values
await prefs.setString('username', 'john_doe');
await prefs.setInt('age', 25);
await prefs.setBool('isDarkMode', true);
await prefs.setDouble('price', 99.99);
await prefs.setStringList('tags', ['flutter', 'dart']);

// Load values
String? username = prefs.getString('username');
// Result: "john_doe"

int age = prefs.getInt('age') ?? 0;
// Result: 25

bool isDarkMode = prefs.getBool('isDarkMode') ?? false;
// Result: true

// Check existence
bool exists = prefs.containsKey('username');
// Result: true

// Remove value
await prefs.remove('username');

✅ Use Case: Settings, preferences, flags, tokens

⚠️ Limitation: Only primitive types (no objects)
      ''';

      setState(() {
        _output = demoOutput;
        _isLoading = false;
      });
    });
  }

  /// Demo 2: SharedPreferences - Complex Objects (via JSON)
  void _demoSharedPrefsObject() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      final user = User(
        id: '1',
        name: 'John Doe',
        email: 'john@example.com',
        age: 25,
        isPremium: true,
      );

      final demoOutput = '''
📝 DEMO 2: SharedPreferences - Complex Objects

// Save User object as JSON
User user = User(
  id: '1',
  name: 'John Doe',
  email: 'john@example.com',
  age: 25,
  isPremium: true,
);

// Convert to JSON string
String jsonString = jsonEncode(user.toJson());
// Result: {"id":"1","name":"John Doe",...}

// Save to SharedPreferences
await prefs.setString('user', jsonString);

// ═══════════════════════════════════════════

// Load User object
String? jsonString = prefs.getString('user');

// Parse JSON string
Map<String, dynamic> jsonMap = jsonDecode(jsonString);

// Create User object
User user = User.fromJson(jsonMap);

// Access properties
print(user.name);      // John Doe
print(user.email);     // john@example.com
print(user.isPremium); // true

✅ Saved User: ${user.name}
✅ Email: ${user.email}
✅ Premium: ${user.isPremium ? 'Yes' : 'No'}

💡 Tip: Always use try-catch untuk error handling
      ''';

      setState(() {
        _output = demoOutput;
        _isLoading = false;
      });
    });
  }

  /// Demo 3: SharedPreferences - List of Objects
  void _demoSharedPrefsList() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      final todos = [
        Todo(
          id: '1',
          title: 'Learn Flutter',
          description: 'Complete tutorial',
          isCompleted: true,
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
        ),
        Todo(
          id: '2',
          title: 'Build App',
          description: 'Create local storage app',
          isCompleted: false,
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
      ];

      final demoOutput = '''
📝 DEMO 3: SharedPreferences - List of Objects

// Save List<Todo>

// 1. Convert List<Todo> to List<Map>
List<Map<String, dynamic>> jsonList = 
  todos.map((todo) => todo.toJson()).toList();

// 2. Convert to JSON string
String jsonString = jsonEncode(jsonList);

// 3. Save to SharedPreferences
await prefs.setString('todos', jsonString);

// ═══════════════════════════════════════════

// Load List<Todo>

// 1. Get JSON string
String? jsonString = prefs.getString('todos');

// 2. Parse to List
List<dynamic> jsonList = jsonDecode(jsonString);

// 3. Convert to List<Todo>
List<Todo> todos = jsonList
  .map((json) => Todo.fromJson(json))
  .toList();

✅ Saved ${todos.length} todos:

${todos.asMap().entries.map((e) => '${e.key + 1}. ${e.value.title} ${e.value.isCompleted ? '✅' : '⏳'}').join('\n')}

📊 Stats:
- Completed: ${todos.where((t) => t.isCompleted).length}
- Pending: ${todos.where((t) => !t.isCompleted).length}
      ''';

      setState(() {
        _output = demoOutput;
        _isLoading = false;
      });
    });
  }

  /// Demo 4: Hive - Simple Operations
  void _demoHiveSimple() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      final demoOutput = '''
📝 DEMO 4: Hive - Simple Operations

// Initialize Hive
await Hive.initFlutter();
Box box = await Hive.openBox('myBox');

// Save values (any type!)
await box.put('username', 'john_doe');
await box.put('age', 25);
await box.put('settings', {'theme': 'dark', 'lang': 'en'});
await box.put('tags', ['flutter', 'dart', 'mobile']);

// Load values
String username = box.get('username');
// Result: "john_doe"

int age = box.get('age', defaultValue: 0);
// Result: 25

Map settings = box.get('settings');
// Result: {theme: dark, lang: en}

// Auto-increment keys
int key1 = await box.add('First item');   // key = 0
int key2 = await box.add('Second item');  // key = 1
int key3 = await box.add('Third item');   // key = 2

// Get by auto key
String item = box.get(0);
// Result: "First item"

// Get all values
List values = box.values.toList();
// Result: [john_doe, 25, {...}, [...], ...]

// Statistics
int length = box.length;
// Result: 7

✅ Advantage: No JSON conversion needed!
✅ Advantage: Support any type (Map, List, Object)
✅ Advantage: Very fast (10x faster than SharedPrefs)
      ''';

      setState(() {
        _output = demoOutput;
        _isLoading = false;
      });
    });
  }

  /// Demo 5: Hive - Objects & Lists
  void _demoHiveObjects() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      final user = User(
        id: '1',
        name: 'Jane Smith',
        email: 'jane@example.com',
        age: 28,
        isPremium: true,
      );

      final demoOutput = '''
📝 DEMO 5: Hive - Objects & Lists

// Save User object (as Map)
User user = User(...);
await box.put(user.id, user.toJson());

// Load User object
Map userData = box.get('1');
User user = User.fromJson(userData);

// ═══════════════════════════════════════════

// Save multiple users
await box.putAll({
  'user1': user1.toJson(),
  'user2': user2.toJson(),
  'user3': user3.toJson(),
});

// Get all users
List<User> users = box.values
  .map((data) => User.fromJson(data))
  .toList();

// ═══════════════════════════════════════════

// Save todos with auto-increment
int key1 = await box.add(todo1.toJson());
int key2 = await box.add(todo2.toJson());

// Get todo by key
Todo todo = Todo.fromJson(box.get(key1));

// Update todo
todo.isCompleted = true;
await box.put(key1, todo.toJson());

// Delete todo
await box.delete(key1);

✅ User saved: ${user.name}
✅ Email: ${user.email}
✅ Premium: ${user.isPremium}

💡 No JSON string conversion needed!
💡 Hive handles serialization automatically
      ''';

      setState(() {
        _output = demoOutput;
        _isLoading = false;
      });
    });
  }

  /// Demo 6: Hive - Cache with Expiry
  void _demoCacheStrategy() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      final demoOutput = '''
📝 DEMO 6: Cache Strategy with Expiry

// Cache API response
Future<void> cacheData(String key, dynamic data) async {
  await box.put(key, {
    'data': data,
    'timestamp': DateTime.now().millisecondsSinceEpoch,
    'expiry': Duration(hours: 1).inMilliseconds,
  });
}

// Get cached data (check expiry)
dynamic getCachedData(String key) {
  final cached = box.get(key);
  if (cached == null) return null;
  
  final timestamp = cached['timestamp'] as int;
  final expiry = cached['expiry'] as int;
  final now = DateTime.now().millisecondsSinceEpoch;
  
  if (now - timestamp > expiry) {
    // Cache expired
    box.delete(key);
    return null;
  }
  
  return cached['data'];
}

// ═══════════════════════════════════════════

// Example: Cache user list
await cacheData('users', usersList);

// Later: Get from cache
var users = getCachedData('users');
if (users == null) {
  // Cache miss or expired - fetch from API
  users = await fetchFromAPI();
  await cacheData('users', users);
}

✅ Benefits:
- Offline mode support
- Reduce API calls
- Faster load times
- Better UX

⚠️ Remember:
- Set appropriate expiry time
- Clear expired cache periodically
- Handle cache size limits
      ''';

      setState(() {
        _output = demoOutput;
        _isLoading = false;
      });
    });
  }

  /// Demo 7: Comparison
  void _demoComparison() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      final demoOutput = '''
📝 DEMO 7: SharedPreferences vs Hive

┌─────────────────────────────────────────────┐
│ SHARED PREFERENCES                          │
├─────────────────────────────────────────────┤
│ ✅ Very easy to use                         │
│ ✅ No setup required                        │
│ ✅ Good for simple data                     │
│ ⚠️  Only primitive types                    │
│ ⚠️  Must convert objects to JSON            │
│ ⚠️  Limited to ~10 KB                       │
│ ⚠️  Slower for large data                   │
└─────────────────────────────────────────────┘

┌─────────────────────────────────────────────┐
│ HIVE                                        │
├─────────────────────────────────────────────┤
│ ✅ Very fast (10x faster)                   │
│ ✅ Support any type                         │
│ ✅ No JSON conversion needed                │
│ ✅ Can handle ~100 MB                       │
│ ✅ Built-in encryption                      │
│ ✅ Reactive (watch changes)                 │
│ ⚠️  Slightly more setup                     │
└─────────────────────────────────────────────┘

🎯 DECISION TREE:

Data < 10 KB & Simple types?
  └─ YES → SharedPreferences ✅

Need to store objects/lists?
  └─ YES → Hive ✅

Need encryption?
  └─ YES → Hive ✅

Need reactive updates?
  └─ YES → Hive ✅

Need offline cache?
  └─ YES → Hive ✅

Just simple settings?
  └─ YES → SharedPreferences ✅

💡 RECOMMENDATION:
- Use SharedPreferences for: Settings, tokens, flags
- Use Hive for: Objects, cache, lists, complex data
      ''';

      setState(() {
        _output = demoOutput;
        _isLoading = false;
      });
    });
  }

  // ========================================================================
  // BUILD UI
  // ========================================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Local Storage Demo'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Buttons
          Expanded(
            flex: 2,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'SharedPreferences Demos:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildDemoButton(
                    'Simple Values',
                    Icons.key,
                    Colors.blue,
                    _demoSharedPrefsSimple,
                  ),
                  _buildDemoButton(
                    'Complex Objects',
                    Icons.person,
                    Colors.green,
                    _demoSharedPrefsObject,
                  ),
                  _buildDemoButton(
                    'List of Objects',
                    Icons.list,
                    Colors.orange,
                    _demoSharedPrefsList,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Hive Demos:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildDemoButton(
                    'Simple Operations',
                    Icons.storage,
                    Colors.purple,
                    _demoHiveSimple,
                  ),
                  _buildDemoButton(
                    'Objects & Lists',
                    Icons.folder,
                    Colors.teal,
                    _demoHiveObjects,
                  ),
                  _buildDemoButton(
                    'Cache Strategy',
                    Icons.cached,
                    Colors.indigo,
                    _demoCacheStrategy,
                  ),
                  const SizedBox(height: 16),
                  _buildDemoButton(
                    'Comparison',
                    Icons.compare_arrows,
                    Colors.red,
                    _demoComparison,
                  ),
                ],
              ),
            ),
          ),

          const Divider(height: 1),

          // Output
          Expanded(
            flex: 3,
            child: Container(
              color: Colors.grey[100],
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: SelectableText(
                        _output,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDemoButton(
    String label,
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ElevatedButton.icon(
        onPressed: _isLoading ? null : onPressed,
        icon: Icon(icon),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          alignment: Alignment.centerLeft,
        ),
      ),
    );
  }
}

// ============================================================================
// RANGKUMAN PEMBELAJARAN
// ============================================================================
// 
// ✅ KONSEP YANG SUDAH DIPELAJARI:
// 
// 1. Local Storage Basics:
//    - Kenapa butuh local storage
//    - Perbedaan volatile vs persistent storage
//    - Pilihan local storage di Flutter
// 
// 2. SharedPreferences:
//    - Key-value storage sederhana
//    - Supported types: int, double, bool, String, List<String>
//    - Save/load simple values
//    - Save complex objects via JSON
//    - Save list of objects via JSON
//    - Singleton pattern
//    - Error handling
// 
// 3. Hive:
//    - Fast NoSQL database
//    - Box concept (like tables)
//    - Save/load any type (no JSON needed)
//    - Auto-increment keys
//    - Bulk operations
//    - Watch changes (reactive)
//    - Cache with expiry
//    - Lazy loading
//    - Encryption
// 
// ✅ PERBANDINGAN:
// 
// SharedPreferences:
// ✅ Very easy
// ✅ No setup
// ⚠️ Primitive types only
// ⚠️ Small size (~10 KB)
// ⚠️ Must convert to JSON
// 
// Hive:
// ✅ Very fast
// ✅ Any type
// ✅ No JSON needed
// ✅ Medium size (~100 MB)
// ✅ Encryption support
// ⚠️ Slightly more setup
// 
// ✅ BEST PRACTICES:
// 1. Use const for keys (avoid typos)
// 2. Singleton pattern untuk SharedPreferences
// 3. Wrapper class untuk Hive boxes
// 4. Error handling untuk I/O operations
// 5. Initialize di main() atau splash
// 6. Clear sensitive data on logout
// 7. Handle migration untuk schema changes
// 8. Set cache expiry appropriately
// 9. Test dengan mock/test packages
// 10. Document keys dan data structures
// 
// ✅ USE CASES:
// 
// SharedPreferences:
// - App settings (theme, language)
// - Auth tokens
// - User preferences
// - First launch flag
// - Simple key-value data
// 
// Hive:
// - Todo list
// - Notes app
// - Shopping cart
// - API response cache
// - User profiles
// - Game data
// - Offline mode data
// 
// ✅ NEXT STEPS:
// 1. Combine dengan State Management (Provider/Riverpod)
// 2. Implement offline-first architecture
// 3. Add data encryption untuk sensitive data
// 4. Implement data migration strategies
// 5. Optimize with lazy loading
// 6. Add data sync strategies
// 
// ============================================================================
