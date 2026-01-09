// ============================================================================
// CONTOH LENGKAP STATE MANAGEMENT INTERMEDIATE
// ============================================================================
// File ini berisi implementasi lengkap 3 pendekatan state management:
// 1. setState (Basic - untuk perbandingan)
// 2. Provider (Intermediate - Recommended untuk belajar)
// 3. Riverpod (Advanced - Recommended untuk production)
// 
// Setiap baris kode dijelaskan dengan detail untuk pemahaman mendalam
// ============================================================================

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'; // Untuk ChangeNotifier

// CATATAN PENTING:
// Untuk menjalankan contoh Provider dan Riverpod, Anda perlu:
// 1. Tambahkan dependencies di pubspec.yaml:
//    - provider: ^6.1.1
//    - flutter_riverpod: ^2.4.9
// 2. Uncomment import dan kode terkait
// 3. Pilih tab untuk melihat implementasi masing-masing

// Untuk demo ini, kita fokus ke implementasi manual (setState) dulu
// Lalu jelaskan konsep Provider dan Riverpod dengan kode yang bisa di-uncomment

// ============================================================================
// BAGIAN 1: DEMO dengan setState (BASIC)
// ============================================================================

/// Counter app dengan setState
/// Ini adalah cara paling dasar untuk manage state di Flutter
class CounterAppSetState extends StatelessWidget {
  const CounterAppSetState({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'setState Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CounterScreenSetState(),
    );
  }
}

/// Screen dengan stateful widget untuk setState
class CounterScreenSetState extends StatefulWidget {
  const CounterScreenSetState({super.key});

  @override
  State<CounterScreenSetState> createState() => _CounterScreenSetStateState();
}

class _CounterScreenSetStateState extends State<CounterScreenSetState> {
  // State variable - hanya bisa diakses di widget ini
  int _counter = 0;

  /// Method untuk increment counter
  void _incrementCounter() {
    // setState() memberitahu Flutter bahwa state berubah
    // Flutter akan rebuild widget ini (call build method lagi)
    setState(() {
      _counter++; // Update state
    });
  }

  /// Method untuk decrement counter
  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  /// Method untuk reset counter
  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    // build() dipanggil setiap kali setState() dipanggil
    print('🔄 Build called - Counter: $_counter'); // Untuk debugging

    return Scaffold(
      appBar: AppBar(
        title: const Text('setState Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Tampilkan counter value
            const Text(
              'Counter Value:',
              style: TextStyle(fontSize: 24),
            ),
            Text(
              '$_counter', // Akses state variable
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 32),

            // Buttons untuk manipulasi counter
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Decrement button
                ElevatedButton.icon(
                  onPressed: _decrementCounter, // Call method tanpa ()
                  icon: const Icon(Icons.remove),
                  label: const Text('Decrease'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),

                const SizedBox(width: 16),

                // Reset button
                ElevatedButton.icon(
                  onPressed: _resetCounter,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),

                const SizedBox(width: 16),

                // Increment button
                ElevatedButton.icon(
                  onPressed: _incrementCounter,
                  icon: const Icon(Icons.add),
                  label: const Text('Increase'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 48),

            // Info box
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(horizontal: 32),
              decoration: BoxDecoration(
                color: Colors.amber.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.amber),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '⚠️ Problem dengan setState:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text('• State hanya bisa diakses di widget ini'),
                  Text('• Tidak bisa dibagi ke widget lain'),
                  Text('• Seluruh widget rebuild setiap perubahan'),
                  Text('• Logic tercampur dengan UI'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// BAGIAN 2: PROVIDER PATTERN (INTERMEDIATE)
// ============================================================================

// ----------------------------------------------------------------------------
// 2.1 MODEL & NOTIFIER (Business Logic)
// ----------------------------------------------------------------------------

/// CounterNotifier untuk Provider
/// Extend ChangeNotifier untuk bisa notify listeners saat state berubah
class CounterNotifier extends ChangeNotifier {
  // Private state variable
  // Underscore (_) berarti private (tidak bisa diakses dari luar class)
  int _counter = 0;

  // Public getter untuk akses state
  // Dari luar class, akses pakai notifier.counter (tidak bisa ubah langsung)
  int get counter => _counter;

  /// Method untuk increment counter
  void increment() {
    _counter++; // Update state
    
    // notifyListeners() memberitahu semua listeners bahwa state berubah
    // Semua widget yang listen ke notifier ini akan rebuild
    notifyListeners();
  }

  /// Method untuk decrement counter
  void decrement() {
    _counter--;
    notifyListeners();
  }

  /// Method untuk reset counter
  void reset() {
    _counter = 0;
    notifyListeners();
  }

  /// Method untuk set value langsung
  void setValue(int value) {
    _counter = value;
    notifyListeners();
  }

  /// Method untuk increment by amount
  void incrementBy(int amount) {
    _counter += amount;
    notifyListeners();
  }

  // Override dispose untuk cleanup resources jika ada
  @override
  void dispose() {
    print('🗑️ CounterNotifier disposed');
    super.dispose();
  }
}

/// TodoNotifier untuk demonstrasi list management
class TodoNotifier extends ChangeNotifier {
  // Private list of todos
  final List<String> _todos = [];

  // Public getter untuk get copy of todos (immutable)
  // UnmodifiableListView mencegah external modification
  List<String> get todos => List.unmodifiable(_todos);

  // Getter untuk stats
  int get todoCount => _todos.length;
  bool get isEmpty => _todos.isEmpty;
  bool get isNotEmpty => _todos.isNotEmpty;

  /// Add todo
  void addTodo(String todo) {
    if (todo.trim().isNotEmpty) {
      _todos.add(todo);
      notifyListeners();
    }
  }

  /// Remove todo by index
  void removeTodo(int index) {
    if (index >= 0 && index < _todos.length) {
      _todos.removeAt(index);
      notifyListeners();
    }
  }

  /// Clear all todos
  void clearAll() {
    _todos.clear();
    notifyListeners();
  }

  /// Update todo at index
  void updateTodo(int index, String newTodo) {
    if (index >= 0 && index < _todos.length && newTodo.trim().isNotEmpty) {
      _todos[index] = newTodo;
      notifyListeners();
    }
  }
}

/// UserNotifier untuk demonstrasi complex state
class UserNotifier extends ChangeNotifier {
  // Multiple state variables
  String _name = 'Guest';
  int _age = 0;
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _error;

  // Getters
  String get name => _name;
  int get age => _age;
  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Simulate login
  Future<void> login(String name, int age) async {
    // Set loading state
    _isLoading = true;
    _error = null;
    notifyListeners();

    // Simulate API call dengan delay
    await Future.delayed(const Duration(seconds: 2));

    // Simulate validation
    if (name.isEmpty) {
      _error = 'Name cannot be empty';
      _isLoading = false;
      notifyListeners();
      return;
    }

    if (age < 1 || age > 150) {
      _error = 'Age must be between 1 and 150';
      _isLoading = false;
      notifyListeners();
      return;
    }

    // Success
    _name = name;
    _age = age;
    _isLoggedIn = true;
    _isLoading = false;
    _error = null;
    notifyListeners();
  }

  /// Logout
  void logout() {
    _name = 'Guest';
    _age = 0;
    _isLoggedIn = false;
    _error = null;
    notifyListeners();
  }
}

// ----------------------------------------------------------------------------
// 2.2 PROVIDER UI (Uncomment jika sudah install provider package)
// ----------------------------------------------------------------------------

/*
import 'package:provider/provider.dart';

/// Main app dengan Provider
class CounterAppProvider extends StatelessWidget {
  const CounterAppProvider({super.key});

  @override
  Widget build(BuildContext context) {
    // MultiProvider untuk provide multiple notifiers
    return MultiProvider(
      providers: [
        // ChangeNotifierProvider untuk CounterNotifier
        ChangeNotifierProvider(
          create: (context) => CounterNotifier(),
        ),
        
        // ChangeNotifierProvider untuk TodoNotifier
        ChangeNotifierProvider(
          create: (context) => TodoNotifier(),
        ),
        
        // ChangeNotifierProvider untuk UserNotifier
        ChangeNotifierProvider(
          create: (context) => UserNotifier(),
        ),
      ],
      child: MaterialApp(
        title: 'Provider Demo',
        theme: ThemeData(primarySwatch: Colors.green),
        home: const ProviderDemoScreen(),
      ),
    );
  }
}

/// Screen dengan Provider
class ProviderDemoScreen extends StatelessWidget {
  const ProviderDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Provider Examples'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.numbers), text: 'Counter'),
              Tab(icon: Icon(Icons.list), text: 'Todos'),
              Tab(icon: Icon(Icons.person), text: 'User'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            CounterTabProvider(),
            TodoTabProvider(),
            UserTabProvider(),
          ],
        ),
      ),
    );
  }
}

/// Counter Tab dengan Provider
class CounterTabProvider extends StatelessWidget {
  const CounterTabProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Counter Value:',
            style: TextStyle(fontSize: 24),
          ),
          
          // Consumer untuk listen ke CounterNotifier
          // Hanya widget di dalam builder yang rebuild saat state berubah
          Consumer<CounterNotifier>(
            builder: (context, notifier, child) {
              // builder dipanggil setiap notifyListeners()
              return Text(
                '${notifier.counter}',
                style: const TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              );
            },
          ),
          
          const SizedBox(height: 32),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                // context.read() untuk akses notifier tanpa rebuild
                // Gunakan read() di event handlers
                onPressed: () {
                  context.read<CounterNotifier>().decrement();
                },
                icon: const Icon(Icons.remove),
                label: const Text('Decrease'),
              ),
              
              const SizedBox(width: 16),
              
              ElevatedButton.icon(
                onPressed: () {
                  context.read<CounterNotifier>().reset();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
              ),
              
              const SizedBox(width: 16),
              
              ElevatedButton.icon(
                onPressed: () {
                  context.read<CounterNotifier>().increment();
                },
                icon: const Icon(Icons.add),
                label: const Text('Increase'),
              ),
            ],
          ),
          
          const SizedBox(height: 32),
          
          // Alternative: context.watch() di build method
          // Otomatis rebuild widget ini saat state berubah
          Builder(
            builder: (context) {
              final counter = context.watch<CounterNotifier>().counter;
              return Text(
                'Counter is ${counter.isEven ? 'EVEN' : 'ODD'}',
                style: TextStyle(
                  fontSize: 20,
                  color: counter.isEven ? Colors.blue : Colors.orange,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Todo Tab dengan Provider
class TodoTabProvider extends StatefulWidget {
  const TodoTabProvider({super.key});

  @override
  State<TodoTabProvider> createState() => _TodoTabProviderState();
}

class _TodoTabProviderState extends State<TodoTabProvider> {
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _textController,
                  decoration: const InputDecoration(
                    labelText: 'Enter todo',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (value) {
                    if (value.isNotEmpty) {
                      context.read<TodoNotifier>().addTodo(value);
                      _textController.clear();
                    }
                  },
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  final text = _textController.text;
                  if (text.isNotEmpty) {
                    context.read<TodoNotifier>().addTodo(text);
                    _textController.clear();
                  }
                },
                child: const Icon(Icons.add),
              ),
            ],
          ),
        ),
        
        // Consumer untuk todo count
        Consumer<TodoNotifier>(
          builder: (context, notifier, child) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total: ${notifier.todoCount} todos'),
                  if (notifier.isNotEmpty)
                    TextButton.icon(
                      onPressed: () => notifier.clearAll(),
                      icon: const Icon(Icons.delete),
                      label: const Text('Clear All'),
                    ),
                ],
              ),
            );
          },
        ),
        
        const Divider(),
        
        // List of todos
        Expanded(
          child: Consumer<TodoNotifier>(
            builder: (context, notifier, child) {
              if (notifier.isEmpty) {
                return const Center(
                  child: Text('No todos yet. Add one!'),
                );
              }
              
              return ListView.builder(
                itemCount: notifier.todoCount,
                itemBuilder: (context, index) {
                  final todo = notifier.todos[index];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text('${index + 1}'),
                    ),
                    title: Text(todo),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => notifier.removeTodo(index),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

/// User Tab dengan Provider (async example)
class UserTabProvider extends StatefulWidget {
  const UserTabProvider({super.key});

  @override
  State<UserTabProvider> createState() => _UserTabProviderState();
}

class _UserTabProviderState extends State<UserTabProvider> {
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UserNotifier>(
      builder: (context, notifier, child) {
        if (notifier.isLoggedIn) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle, size: 100, color: Colors.green),
                const SizedBox(height: 16),
                Text(
                  'Welcome, ${notifier.name}!',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Age: ${notifier.age}',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: notifier.logout,
                  child: const Text('Logout'),
                ),
              ],
            ),
          );
        }
        
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
                enabled: !notifier.isLoading,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _ageController,
                decoration: const InputDecoration(
                  labelText: 'Age',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                enabled: !notifier.isLoading,
              ),
              const SizedBox(height: 24),
              
              if (notifier.error != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    notifier.error!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              
              ElevatedButton(
                onPressed: notifier.isLoading
                    ? null
                    : () {
                        final name = _nameController.text;
                        final age = int.tryParse(_ageController.text) ?? 0;
                        notifier.login(name, age);
                      },
                child: notifier.isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Login'),
              ),
            ],
          ),
        );
      },
    );
  }
}
*/

// ============================================================================
// BAGIAN 3: RIVERPOD PATTERN (ADVANCED)
// ============================================================================

// ----------------------------------------------------------------------------
// 3.1 RIVERPOD PROVIDERS (Uncomment jika sudah install riverpod)
// ----------------------------------------------------------------------------

/*
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Simple StateProvider untuk counter
final counterRiverpodProvider = StateProvider<int>((ref) {
  return 0; // Initial value
});

// StateNotifierProvider untuk complex counter dengan logic
class CounterStateNotifier extends StateNotifier<int> {
  CounterStateNotifier() : super(0); // Initial state = 0
  
  void increment() => state++;
  void decrement() => state--;
  void reset() => state = 0;
  void setValue(int value) => state = value;
  void incrementBy(int amount) => state += amount;
}

final counterNotifierProvider = StateNotifierProvider<CounterStateNotifier, int>((ref) {
  return CounterStateNotifier();
});

// StateNotifier untuk Todo list
class TodoState {
  final List<String> todos;
  
  TodoState({required this.todos});
  
  TodoState copyWith({List<String>? todos}) {
    return TodoState(todos: todos ?? this.todos);
  }
}

class TodoStateNotifier extends StateNotifier<TodoState> {
  TodoStateNotifier() : super(TodoState(todos: []));
  
  void addTodo(String todo) {
    if (todo.trim().isNotEmpty) {
      state = state.copyWith(
        todos: [...state.todos, todo],
      );
    }
  }
  
  void removeTodo(int index) {
    final newTodos = [...state.todos];
    newTodos.removeAt(index);
    state = state.copyWith(todos: newTodos);
  }
  
  void clearAll() {
    state = TodoState(todos: []);
  }
}

final todoRiverpodProvider = StateNotifierProvider<TodoStateNotifier, TodoState>((ref) {
  return TodoStateNotifier();
});

// FutureProvider untuk async data
final userDataProvider = FutureProvider<String>((ref) async {
  // Simulate API call
  await Future.delayed(const Duration(seconds: 2));
  return 'John Doe';
});

// Provider dengan family (parameterized)
final userByIdProvider = FutureProvider.family<String, int>((ref, userId) async {
  await Future.delayed(const Duration(seconds: 1));
  return 'User #$userId';
});

/// Main app dengan Riverpod
class CounterAppRiverpod extends StatelessWidget {
  const CounterAppRiverpod({super.key});

  @override
  Widget build(BuildContext context) {
    // ProviderScope adalah root untuk Riverpod
    return ProviderScope(
      child: MaterialApp(
        title: 'Riverpod Demo',
        theme: ThemeData(primarySwatch: Colors.purple),
        home: const RiverpodDemoScreen(),
      ),
    );
  }
}

/// Screen dengan Riverpod
class RiverpodDemoScreen extends StatelessWidget {
  const RiverpodDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Riverpod Examples'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.numbers), text: 'Counter'),
              Tab(icon: Icon(Icons.list), text: 'Todos'),
              Tab(icon: Icon(Icons.cloud), text: 'Async'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            CounterTabRiverpod(),
            TodoTabRiverpod(),
            AsyncTabRiverpod(),
          ],
        ),
      ),
    );
  }
}

/// Counter Tab dengan Riverpod
class CounterTabRiverpod extends ConsumerWidget {
  const CounterTabRiverpod({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch() untuk subscribe ke provider
    // Widget rebuild otomatis saat state berubah
    final counter = ref.watch(counterNotifierProvider);
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Counter Value:',
            style: TextStyle(fontSize: 24),
          ),
          Text(
            '$counter',
            style: const TextStyle(
              fontSize: 72,
              fontWeight: FontWeight.bold,
              color: Colors.purple,
            ),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                // ref.read() untuk akses provider tanpa subscribe
                // Tidak trigger rebuild
                onPressed: () {
                  ref.read(counterNotifierProvider.notifier).decrement();
                },
                icon: const Icon(Icons.remove),
                label: const Text('Decrease'),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () {
                  ref.read(counterNotifierProvider.notifier).reset();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () {
                  ref.read(counterNotifierProvider.notifier).increment();
                },
                icon: const Icon(Icons.add),
                label: const Text('Increase'),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            'Counter is ${counter.isEven ? 'EVEN' : 'ODD'}',
            style: TextStyle(
              fontSize: 20,
              color: counter.isEven ? Colors.blue : Colors.orange,
            ),
          ),
        ],
      ),
    );
  }
}

/// Todo Tab dengan Riverpod
class TodoTabRiverpod extends ConsumerStatefulWidget {
  const TodoTabRiverpod({super.key});

  @override
  ConsumerState<TodoTabRiverpod> createState() => _TodoTabRiverpodState();
}

class _TodoTabRiverpodState extends ConsumerState<TodoTabRiverpod> {
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final todoState = ref.watch(todoRiverpodProvider);
    final todos = todoState.todos;
    
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _textController,
                  decoration: const InputDecoration(
                    labelText: 'Enter todo',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (value) {
                    if (value.isNotEmpty) {
                      ref.read(todoRiverpodProvider.notifier).addTodo(value);
                      _textController.clear();
                    }
                  },
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  final text = _textController.text;
                  if (text.isNotEmpty) {
                    ref.read(todoRiverpodProvider.notifier).addTodo(text);
                    _textController.clear();
                  }
                },
                child: const Icon(Icons.add),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total: ${todos.length} todos'),
              if (todos.isNotEmpty)
                TextButton.icon(
                  onPressed: () {
                    ref.read(todoRiverpodProvider.notifier).clearAll();
                  },
                  icon: const Icon(Icons.delete),
                  label: const Text('Clear All'),
                ),
            ],
          ),
        ),
        const Divider(),
        Expanded(
          child: todos.isEmpty
              ? const Center(child: Text('No todos yet. Add one!'))
              : ListView.builder(
                  itemCount: todos.length,
                  itemBuilder: (context, index) {
                    final todo = todos[index];
                    return ListTile(
                      leading: CircleAvatar(child: Text('${index + 1}')),
                      title: Text(todo),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          ref.read(todoRiverpodProvider.notifier).removeTodo(index);
                        },
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

/// Async Tab dengan Riverpod (FutureProvider)
class AsyncTabRiverpod extends ConsumerWidget {
  const AsyncTabRiverpod({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch FutureProvider
    final asyncUser = ref.watch(userDataProvider);
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Fetching User Data',
            style: TextStyle(fontSize: 24),
          ),
          const SizedBox(height: 32),
          
          // AsyncValue.when() untuk handle loading/data/error
          asyncUser.when(
            loading: () => const CircularProgressIndicator(),
            data: (userName) => Column(
              children: [
                const Icon(Icons.check_circle, size: 80, color: Colors.green),
                const SizedBox(height: 16),
                Text(
                  userName,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            error: (error, stack) => Column(
              children: [
                const Icon(Icons.error, size: 80, color: Colors.red),
                const SizedBox(height: 16),
                Text('Error: $error'),
              ],
            ),
          ),
          
          const SizedBox(height: 32),
          
          ElevatedButton(
            onPressed: () {
              // Refresh provider
              ref.refresh(userDataProvider);
            },
            child: const Text('Refresh'),
          ),
          
          const SizedBox(height: 48),
          const Divider(),
          const SizedBox(height: 16),
          
          // Example dengan family provider
          const Text('User By ID Example:'),
          const SizedBox(height: 16),
          Consumer(
            builder: (context, ref, child) {
              final user1 = ref.watch(userByIdProvider(1));
              final user2 = ref.watch(userByIdProvider(2));
              
              return Column(
                children: [
                  user1.when(
                    loading: () => const Text('Loading user 1...'),
                    data: (name) => Text('User 1: $name'),
                    error: (e, s) => Text('Error: $e'),
                  ),
                  const SizedBox(height: 8),
                  user2.when(
                    loading: () => const Text('Loading user 2...'),
                    data: (name) => Text('User 2: $name'),
                    error: (e, s) => Text('Error: $e'),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
*/

// ============================================================================
// MAIN ENTRY POINT
// ============================================================================

void main() {
  // Untuk demo, kita jalankan setState version
  // Uncomment salah satu untuk test Provider atau Riverpod:
  
  runApp(const CounterAppSetState()); // setState version
  
  // Uncomment untuk Provider (setelah install package):
  // runApp(const CounterAppProvider());
  
  // Uncomment untuk Riverpod (setelah install package):
  // runApp(const CounterAppRiverpod());
}

// ============================================================================
// RANGKUMAN PEMBELAJARAN
// ============================================================================
// 
// ✅ KONSEP YANG SUDAH DIPELAJARI:
// 
// 1. setState (Basic):
//    - State local di StatefulWidget
//    - setState() untuk trigger rebuild
//    - Simple tapi tidak scalable
// 
// 2. Provider (Intermediate):
//    - ChangeNotifier untuk manage state
//    - notifyListeners() untuk trigger rebuild
//    - ChangeNotifierProvider untuk provide state
//    - Consumer untuk consume state
//    - context.watch() dan context.read()
//    - MultiProvider untuk multiple providers
// 
// 3. Riverpod (Advanced):
//    - StateProvider untuk simple state
//    - StateNotifierProvider untuk complex state
//    - FutureProvider untuk async data
//    - ProviderScope sebagai root
//    - ConsumerWidget dan ConsumerStatefulWidget
//    - ref.watch() dan ref.read()
//    - AsyncValue untuk handle loading/data/error
//    - Family modifier untuk parameterized providers
// 
// ✅ PERBANDINGAN:
// 
// setState:
// ✅ Simple dan mudah
// ❌ Tidak scalable
// ❌ Prop drilling
// ❌ Logic tercampur UI
// 
// Provider:
// ✅ Scalable
// ✅ Pisahkan logic dari UI
// ✅ Mudah dipelajari
// ⚠️ Butuh BuildContext
// ⚠️ Runtime errors possible
// 
// Riverpod:
// ✅ Sangat scalable
// ✅ Tidak butuh BuildContext
// ✅ Compile-time safety
// ✅ Easy testing
// ✅ Advanced features
// ⚠️ Learning curve lebih tinggi
// 
// ✅ BEST PRACTICES:
// 1. Pisahkan business logic dari UI
// 2. Gunakan private variables dengan getters
// 3. Jangan panggil notifyListeners() terlalu sering
// 4. Handle loading dan error states
// 5. Dispose resources dengan benar
// 6. Gunakan const untuk optimization
// 7. Test notifiers dengan unit tests
// 8. Pilih state management sesuai kebutuhan
// 
// ✅ KAPAN PAKAI APA:
// - setState: State lokal, UI simple
// - Provider: Belajar, apps medium, production
// - Riverpod: Apps kompleks, production, testability tinggi
// 
// ✅ NEXT STEPS:
// 1. Combine dengan HTTP untuk fetch data dari API
// 2. Implement loading dan error states
// 3. Add persistence dengan local storage
// 4. Explore advanced patterns (Repository, MVVM)
// 5. Write unit tests untuk notifiers
// 
// ============================================================================
