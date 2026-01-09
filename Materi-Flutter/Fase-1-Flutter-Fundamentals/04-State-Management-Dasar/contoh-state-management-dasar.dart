// CONTOH LENGKAP STATE MANAGEMENT DASAR
// =====================================
// File ini mendemonstrasikan semua konsep state management dasar
// menggunakan setState dan StatefulWidget

import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  // Menjalankan aplikasi Flutter
  runApp(const MyApp());
}

// Root Application Widget
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // MaterialApp adalah root widget untuk aplikasi Material Design
    return MaterialApp(
      title: 'State Management Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // Home page menampilkan menu untuk navigasi ke berbagai contoh
      home: const HomePage(),
    );
  }
}

// ============================================================================
// SECTION 1: HOME PAGE - Menu Navigation
// ============================================================================

// HomePage menampilkan menu untuk memilih contoh yang ingin dilihat
class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('State Management Dasar'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Setiap ListTile adalah menu item yang navigasi ke halaman contoh
          _buildMenuItem(
            context,
            title: '1. Counter App',
            subtitle: 'Basic setState with increment/decrement',
            icon: Icons.add_circle,
            destination: const CounterPage(),
          ),
          const Divider(),
          _buildMenuItem(
            context,
            title: '2. Toggle & Switch',
            subtitle: 'Boolean state management',
            icon: Icons.toggle_on,
            destination: const TogglePage(),
          ),
          const Divider(),
          _buildMenuItem(
            context,
            title: '3. Form Input',
            subtitle: 'TextEditingController & form state',
            icon: Icons.edit,
            destination: const FormPage(),
          ),
          const Divider(),
          _buildMenuItem(
            context,
            title: '4. List Management',
            subtitle: 'Add, remove, update items',
            icon: Icons.list,
            destination: const ListManagementPage(),
          ),
          const Divider(),
          _buildMenuItem(
            context,
            title: '5. Async Loading',
            subtitle: 'Loading state with async operations',
            icon: Icons.cloud_download,
            destination: const AsyncLoadingPage(),
          ),
          const Divider(),
          _buildMenuItem(
            context,
            title: '6. State Lifting',
            subtitle: 'Parent-child state communication',
            icon: Icons.arrow_upward,
            destination: const StateLiftingPage(),
          ),
          const Divider(),
          _buildMenuItem(
            context,
            title: '7. Complete Example',
            subtitle: 'Todo app with all concepts',
            icon: Icons.check_circle,
            destination: const TodoAppPage(),
          ),
        ],
      ),
    );
  }

  // Helper method untuk membuat menu item dengan navigasi
  Widget _buildMenuItem(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Widget destination,
  }) {
    return ListTile(
      // Leading icon di sebelah kiri
      leading: Icon(icon, size: 40, color: Colors.blue),
      // Title dan subtitle
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      subtitle: Text(subtitle),
      // Trailing arrow di sebelah kanan
      trailing: const Icon(Icons.arrow_forward_ios),
      // onTap untuk navigasi ke halaman tujuan
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => destination),
        );
      },
    );
  }
}

// ============================================================================
// SECTION 2: COUNTER APP - Basic setState
// ============================================================================

// Counter adalah contoh paling dasar dari state management
// Mendemonstrasikan: increment, decrement, reset
class CounterPage extends StatefulWidget {
  const CounterPage({Key? key}) : super(key: key);

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  // STATE VARIABLE
  // _counter adalah state yang akan berubah dan memicu rebuild
  int _counter = 0;

  // METHOD untuk update state
  void _incrementCounter() {
    // setState memberitahu Flutter bahwa state berubah
    // dan UI perlu di-rebuild
    setState(() {
      _counter++; // Increment counter
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--; // Decrement counter
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0; // Reset ke 0
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Label
            const Text(
              'Counter Value:',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 16),
            // Menampilkan nilai counter
            // Ketika _counter berubah via setState, Text ini akan rebuild
            // dan menampilkan nilai baru
            Text(
              '$_counter',
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 32),
            // Button Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Decrement Button
                ElevatedButton.icon(
                  onPressed: _decrementCounter,
                  icon: const Icon(Icons.remove),
                  label: const Text('Decrease'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Reset Button
                ElevatedButton.icon(
                  onPressed: _resetCounter,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Increment Button
                ElevatedButton.icon(
                  onPressed: _incrementCounter,
                  icon: const Icon(Icons.add),
                  label: const Text('Increase'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Info card
            Card(
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'How it works:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '• When you press a button, setState() is called\n'
                      '• setState() updates the state variable (_counter)\n'
                      '• Flutter rebuilds the widget with new state\n'
                      '• UI shows the updated counter value',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION 3: TOGGLE & SWITCH - Boolean State
// ============================================================================

// Toggle mendemonstrasikan management boolean state
// Cocok untuk ON/OFF, Show/Hide, Enable/Disable scenarios
class TogglePage extends StatefulWidget {
  const TogglePage({Key? key}) : super(key: key);

  @override
  State<TogglePage> createState() => _TogglePageState();
}

class _TogglePageState extends State<TogglePage> {
  // Multiple boolean states
  bool _isLightOn = false;
  bool _isNotificationsEnabled = true;
  bool _isDarkMode = false;
  bool _isTextVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Toggle & Switch'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 1. Basic Switch
          Card(
            child: SwitchListTile(
              // title adalah label untuk switch
              title: const Text('Light'),
              subtitle: Text(_isLightOn ? 'ON' : 'OFF'),
              // value adalah state boolean
              value: _isLightOn,
              // onChanged dipanggil ketika user toggle switch
              onChanged: (bool value) {
                setState(() {
                  _isLightOn = value; // Update state
                });
              },
              // secondary adalah icon di sebelah kiri
              secondary: Icon(
                _isLightOn ? Icons.lightbulb : Icons.lightbulb_outline,
                color: _isLightOn ? Colors.yellow : Colors.grey,
                size: 32,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // 2. Notification Switch
          Card(
            child: SwitchListTile(
              title: const Text('Notifications'),
              subtitle: Text(
                _isNotificationsEnabled ? 'Enabled' : 'Disabled',
              ),
              value: _isNotificationsEnabled,
              onChanged: (bool value) {
                setState(() {
                  _isNotificationsEnabled = value;
                });
              },
              secondary: Icon(
                _isNotificationsEnabled
                    ? Icons.notifications_active
                    : Icons.notifications_off,
                color: _isNotificationsEnabled ? Colors.blue : Colors.grey,
                size: 32,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // 3. Dark Mode Toggle
          Card(
            child: SwitchListTile(
              title: const Text('Dark Mode'),
              subtitle: Text(_isDarkMode ? 'ON' : 'OFF'),
              value: _isDarkMode,
              onChanged: (bool value) {
                setState(() {
                  _isDarkMode = value;
                });
              },
              secondary: Icon(
                _isDarkMode ? Icons.dark_mode : Icons.light_mode,
                color: _isDarkMode ? Colors.indigo : Colors.orange,
                size: 32,
              ),
            ),
          ),
          const SizedBox(height: 32),

          // 4. Checkbox with Visibility Toggle
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // CheckboxListTile
                  CheckboxListTile(
                    title: const Text('Show Secret Text'),
                    value: _isTextVisible,
                    onChanged: (bool? value) {
                      setState(() {
                        _isTextVisible = value ?? false;
                      });
                    },
                    secondary: const Icon(Icons.visibility),
                  ),
                  const SizedBox(height: 16),
                  // Conditional rendering berdasarkan state
                  // Hanya render widget ini jika _isTextVisible adalah true
                  if (_isTextVisible)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        '🎉 This is a secret message!\n'
                        'It only appears when checkbox is checked.',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),

          // 5. Summary Card - Menampilkan semua state
          Card(
            color: Colors.blue[50],
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Current State Summary:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const Divider(),
                  _buildStateSummary('Light', _isLightOn),
                  _buildStateSummary(
                      'Notifications', _isNotificationsEnabled),
                  _buildStateSummary('Dark Mode', _isDarkMode),
                  _buildStateSummary('Text Visible', _isTextVisible),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget untuk menampilkan state summary
  Widget _buildStateSummary(String label, bool value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text('$label: '),
          const SizedBox(width: 8),
          Icon(
            value ? Icons.check_circle : Icons.cancel,
            color: value ? Colors.green : Colors.red,
            size: 20,
          ),
          const SizedBox(width: 4),
          Text(
            value ? 'ON' : 'OFF',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: value ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// SECTION 4: FORM INPUT - TextEditingController
// ============================================================================

// Form mendemonstrasikan management form input state
// Menggunakan TextEditingController untuk manage text input
class FormPage extends StatefulWidget {
  const FormPage({Key? key}) : super(key: key);

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  // TextEditingController untuk manage input
  // PENTING: Harus di-dispose untuk menghindari memory leak
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Form key untuk validation
  final _formKey = GlobalKey<FormState>();

  // State untuk show/hide password
  bool _isPasswordVisible = false;

  // State untuk menyimpan submitted data
  String _submittedName = '';
  String _submittedEmail = '';

  @override
  void initState() {
    super.initState();
    // Listener untuk real-time updates
    // Dipanggil setiap kali text berubah
    _nameController.addListener(() {
      // setState akan dipanggil untuk update UI
      // Tapi kita tidak perlu setState di sini karena tidak ada UI
      // yang bergantung pada perubahan real-time name
      print('Name changed: ${_nameController.text}');
    });
  }

  @override
  void dispose() {
    // PENTING: Dispose controllers untuk menghindari memory leak
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Method untuk submit form
  void _submitForm() {
    // Validate semua field
    if (_formKey.currentState!.validate()) {
      // Save form values
      _formKey.currentState!.save();

      // Update state dengan submitted values
      setState(() {
        _submittedName = _nameController.text;
        _submittedEmail = _emailController.text;
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Form submitted successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  // Method untuk clear form
  void _clearForm() {
    setState(() {
      _nameController.clear();
      _emailController.clear();
      _passwordController.clear();
      _submittedName = '';
      _submittedEmail = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Input'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Form widget
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Name Field
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Name',
                    hintText: 'Enter your name',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  // Validator untuk validasi input
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    if (value.length < 3) {
                      return 'Name must be at least 3 characters';
                    }
                    return null; // Valid
                  },
                ),
                const SizedBox(height: 16),

                // Email Field
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'Enter your email',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    // Simple email validation
                    if (!value.contains('@')) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Password Field
                TextFormField(
                  controller: _passwordController,
                  // obscureText menyembunyikan password
                  obscureText: !_isPasswordVisible,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Enter your password',
                    prefixIcon: const Icon(Icons.lock),
                    border: const OutlineInputBorder(),
                    // Suffix icon untuk toggle visibility
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        // Toggle password visibility
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                // Submit Button
                ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'Submit',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                const SizedBox(height: 8),

                // Clear Button
                OutlinedButton(
                  onPressed: _clearForm,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                  ),
                  child: const Text(
                    'Clear Form',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Display submitted data
          if (_submittedName.isNotEmpty)
            Card(
              color: Colors.green[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Submitted Data:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Divider(),
                    Text('Name: $_submittedName'),
                    Text('Email: $_submittedEmail'),
                    const Text('Password: ••••••••'),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ============================================================================
// SECTION 5: LIST MANAGEMENT - Add, Remove, Update
// ============================================================================

// List Management mendemonstrasikan CRUD operations pada list
class ListManagementPage extends StatefulWidget {
  const ListManagementPage({Key? key}) : super(key: key);

  @override
  State<ListManagementPage> createState() => _ListManagementPageState();
}

class _ListManagementPageState extends State<ListManagementPage> {
  // State: List of items
  List<String> _items = [
    'Apple',
    'Banana',
    'Cherry',
  ];

  // Controller untuk add new item
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  // Add item to list
  void _addItem() {
    if (_textController.text.isNotEmpty) {
      setState(() {
        // PENTING: Create new list, jangan mutate langsung
        _items = [..._items, _textController.text];
        _textController.clear(); // Clear input
      });
    }
  }

  // Remove item from list
  void _removeItem(int index) {
    setState(() {
      // Create new list without the item at index
      _items = [
        ..._items.sublist(0, index),
        ..._items.sublist(index + 1),
      ];
    });
  }

  // Update item in list
  void _updateItem(int index, String newValue) {
    setState(() {
      // Create new list with updated item
      _items = [
        ..._items.sublist(0, index),
        newValue,
        ..._items.sublist(index + 1),
      ];
    });
  }

  // Show dialog untuk edit item
  void _showEditDialog(int index) {
    final controller = TextEditingController(text: _items[index]);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Item'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: 'Enter new value',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                _updateItem(index, controller.text);
                Navigator.pop(context);
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    ).then((_) => controller.dispose());
  }

  // Clear all items
  void _clearAll() {
    setState(() {
      _items = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List Management'),
        actions: [
          // Clear all button
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: _items.isEmpty ? null : _clearAll,
            tooltip: 'Clear All',
          ),
        ],
      ),
      body: Column(
        children: [
          // Add item section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Text field
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: const InputDecoration(
                      hintText: 'Enter item name',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.add),
                    ),
                    // Submit on enter key
                    onSubmitted: (_) => _addItem(),
                  ),
                ),
                const SizedBox(width: 8),
                // Add button
                ElevatedButton(
                  onPressed: _addItem,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                  ),
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),

          // List header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Items (${_items.length})',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          const Divider(),

          // List of items
          Expanded(
            child: _items.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inbox,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No items yet',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _items.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: ListTile(
                          // Leading: Index number
                          leading: CircleAvatar(
                            child: Text('${index + 1}'),
                          ),
                          // Title: Item name
                          title: Text(_items[index]),
                          // Trailing: Edit & Delete buttons
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Edit button
                              IconButton(
                                icon: const Icon(Icons.edit),
                                color: Colors.blue,
                                onPressed: () => _showEditDialog(index),
                              ),
                              // Delete button
                              IconButton(
                                icon: const Icon(Icons.delete),
                                color: Colors.red,
                                onPressed: () => _removeItem(index),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// SECTION 6: ASYNC LOADING - Loading State
// ============================================================================

// Async Loading mendemonstrasikan state management untuk async operations
// Pattern: Loading -> Success/Error
class AsyncLoadingPage extends StatefulWidget {
  const AsyncLoadingPage({Key? key}) : super(key: key);

  @override
  State<AsyncLoadingPage> createState() => _AsyncLoadingPageState();
}

class _AsyncLoadingPageState extends State<AsyncLoadingPage> {
  // State variables
  bool _isLoading = false;
  String? _data;
  String? _error;

  // Simulate async API call
  Future<String> _fetchData() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Simulate random success/error
    if (DateTime.now().second % 2 == 0) {
      return 'Data loaded successfully at ${DateTime.now().toIso8601String()}';
    } else {
      throw Exception('Failed to load data');
    }
  }

  // Load data with proper state management
  Future<void> _loadData() async {
    // Set loading state
    setState(() {
      _isLoading = true;
      _error = null;
      _data = null;
    });

    try {
      // Fetch data
      final data = await _fetchData();

      // Check if widget is still mounted before calling setState
      // PENTING: Async operation bisa selesai setelah widget di-dispose
      if (mounted) {
        setState(() {
          _data = data;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Async Loading'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Load button
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _loadData,
                icon: const Icon(Icons.cloud_download),
                label: const Text('Load Data'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Status display
              if (_isLoading)
                // Loading state
                const Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Loading...'),
                  ],
                )
              else if (_error != null)
                // Error state
                Card(
                  color: Colors.red[50],
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.error,
                          color: Colors.red,
                          size: 48,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Error:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(_error!),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _loadData,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              else if (_data != null)
                // Success state
                Card(
                  color: Colors.green[50],
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: 48,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Success:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(_data!),
                      ],
                    ),
                  ),
                )
              else
                // Initial state
                Card(
                  color: Colors.blue[50],
                  child: const Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Icon(
                          Icons.info,
                          color: Colors.blue,
                          size: 48,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Press the button to load data',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),

              const SizedBox(height: 32),

              // Info
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Loading States:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text('• Initial: No data loaded yet'),
                      Text('• Loading: Fetching data...'),
                      Text('• Success: Data loaded successfully'),
                      Text('• Error: Failed to load data'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION 7: STATE LIFTING - Parent-Child Communication
// ============================================================================

// State Lifting: State dipindahkan ke parent untuk dishare ke children
class StateLiftingPage extends StatefulWidget {
  const StateLiftingPage({Key? key}) : super(key: key);

  @override
  State<StateLiftingPage> createState() => _StateLiftingPageState();
}

class _StateLiftingPageState extends State<StateLiftingPage> {
  // STATE IN PARENT
  // State ini dishare ke multiple children via props
  int _counter = 0;
  String _selectedColor = 'Blue';

  // Methods untuk update state dari child
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  void _changeColor(String color) {
    setState(() {
      _selectedColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('State Lifting'),
        backgroundColor: _getColor(),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Info card
          Card(
            color: Colors.blue[50],
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'State Lifting Pattern:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('• Parent holds the state (_counter, _selectedColor)'),
                  Text('• Children receive state via props'),
                  Text('• Children call parent methods to update state'),
                  Text('• All children update when state changes'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Child 1: Display Counter
          CounterDisplay(
            counter: _counter,
            color: _getColor(),
          ),
          const SizedBox(height: 16),

          // Child 2: Control Buttons
          CounterControls(
            onIncrement: _incrementCounter,
            onDecrement: _decrementCounter,
          ),
          const SizedBox(height: 16),

          // Child 3: Color Selector
          ColorSelector(
            selectedColor: _selectedColor,
            onColorChanged: _changeColor,
          ),
        ],
      ),
    );
  }

  // Helper untuk get color dari string
  Color _getColor() {
    switch (_selectedColor) {
      case 'Red':
        return Colors.red;
      case 'Green':
        return Colors.green;
      case 'Blue':
        return Colors.blue;
      case 'Purple':
        return Colors.purple;
      default:
        return Colors.blue;
    }
  }
}

// Child Widget 1: Hanya display data (stateless)
class CounterDisplay extends StatelessWidget {
  final int counter; // Props dari parent
  final Color color; // Props dari parent

  const CounterDisplay({
    Key? key,
    required this.counter,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              'Counter Value:',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              '$counter',
              style: TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Child Widget 2: Control buttons (stateless)
class CounterControls extends StatelessWidget {
  final VoidCallback onIncrement; // Callback dari parent
  final VoidCallback onDecrement; // Callback dari parent

  const CounterControls({
    Key? key,
    required this.onIncrement,
    required this.onDecrement,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: onDecrement, // Call parent's method
              icon: const Icon(Icons.remove),
              label: const Text('Decrease'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(width: 16),
            ElevatedButton.icon(
              onPressed: onIncrement, // Call parent's method
              icon: const Icon(Icons.add),
              label: const Text('Increase'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Child Widget 3: Color selector (stateless)
class ColorSelector extends StatelessWidget {
  final String selectedColor; // Props dari parent
  final Function(String) onColorChanged; // Callback dari parent

  const ColorSelector({
    Key? key,
    required this.selectedColor,
    required this.onColorChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = ['Red', 'Green', 'Blue', 'Purple'];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Color:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: colors.map((color) {
                final isSelected = color == selectedColor;
                return FilterChip(
                  label: Text(color),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      onColorChanged(color); // Call parent's method
                    }
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION 8: COMPLETE EXAMPLE - Todo App
// ============================================================================

// Todo App: Complete example combining all concepts
class TodoAppPage extends StatefulWidget {
  const TodoAppPage({Key? key}) : super(key: key);

  @override
  State<TodoAppPage> createState() => _TodoAppPageState();
}

// Todo model class
class Todo {
  final String id;
  final String title;
  bool isCompleted;

  Todo({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });
}

class _TodoAppPageState extends State<TodoAppPage> {
  // State: List of todos
  List<Todo> _todos = [];

  // State: Filter
  String _filter = 'All'; // All, Active, Completed

  // Controller untuk input
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  // Add todo
  void _addTodo() {
    if (_textController.text.isNotEmpty) {
      setState(() {
        _todos = [
          ..._todos,
          Todo(
            id: DateTime.now().toString(),
            title: _textController.text,
          ),
        ];
        _textController.clear();
      });
    }
  }

  // Toggle todo completion
  void _toggleTodo(String id) {
    setState(() {
      _todos = _todos.map((todo) {
        if (todo.id == id) {
          todo.isCompleted = !todo.isCompleted;
        }
        return todo;
      }).toList();
    });
  }

  // Delete todo
  void _deleteTodo(String id) {
    setState(() {
      _todos = _todos.where((todo) => todo.id != id).toList();
    });
  }

  // Update todo title
  void _updateTodo(String id, String newTitle) {
    setState(() {
      _todos = _todos.map((todo) {
        if (todo.id == id) {
          return Todo(
            id: todo.id,
            title: newTitle,
            isCompleted: todo.isCompleted,
          );
        }
        return todo;
      }).toList();
    });
  }

  // Clear completed todos
  void _clearCompleted() {
    setState(() {
      _todos = _todos.where((todo) => !todo.isCompleted).toList();
    });
  }

  // Get filtered todos
  List<Todo> get _filteredTodos {
    switch (_filter) {
      case 'Active':
        return _todos.where((todo) => !todo.isCompleted).toList();
      case 'Completed':
        return _todos.where((todo) => todo.isCompleted).toList();
      default:
        return _todos;
    }
  }

  // Get counts
  int get _totalCount => _todos.length;
  int get _activeCount => _todos.where((todo) => !todo.isCompleted).length;
  int get _completedCount => _todos.where((todo) => todo.isCompleted).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App'),
        actions: [
          if (_completedCount > 0)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              onPressed: _clearCompleted,
              tooltip: 'Clear Completed',
            ),
        ],
      ),
      body: Column(
        children: [
          // Add todo section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: const InputDecoration(
                      hintText: 'What needs to be done?',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.add_task),
                    ),
                    onSubmitted: (_) => _addTodo(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTodo,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                  ),
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),

          // Filter chips
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildFilterChip('All'),
                const SizedBox(width: 8),
                _buildFilterChip('Active'),
                const SizedBox(width: 8),
                _buildFilterChip('Completed'),
              ],
            ),
          ),

          // Stats
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStat('Total', _totalCount, Colors.blue),
                _buildStat('Active', _activeCount, Colors.orange),
                _buildStat('Done', _completedCount, Colors.green),
              ],
            ),
          ),

          const Divider(),

          // Todo list
          Expanded(
            child: _filteredTodos.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _todos.isEmpty
                              ? 'No todos yet'
                              : 'No $_filter todos',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _filteredTodos.length,
                    itemBuilder: (context, index) {
                      final todo = _filteredTodos[index];
                      return _buildTodoItem(todo);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Build filter chip
  Widget _buildFilterChip(String label) {
    final isSelected = _filter == label;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _filter = label;
        });
      },
    );
  }

  // Build stat widget
  Widget _buildStat(String label, int count, Color color) {
    return Column(
      children: [
        Text(
          '$count',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  // Build todo item
  Widget _buildTodoItem(Todo todo) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        // Checkbox
        leading: Checkbox(
          value: todo.isCompleted,
          onChanged: (_) => _toggleTodo(todo.id),
        ),
        // Title with strikethrough if completed
        title: Text(
          todo.title,
          style: TextStyle(
            decoration: todo.isCompleted
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color: todo.isCompleted ? Colors.grey : Colors.black,
          ),
        ),
        // Edit and Delete buttons
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit),
              color: Colors.blue,
              onPressed: () => _showEditDialog(todo),
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              color: Colors.red,
              onPressed: () => _deleteTodo(todo.id),
            ),
          ],
        ),
      ),
    );
  }

  // Show edit dialog
  void _showEditDialog(Todo todo) {
    final controller = TextEditingController(text: todo.title);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Todo'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: 'Enter todo title',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                _updateTodo(todo.id, controller.text);
                Navigator.pop(context);
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    ).then((_) => controller.dispose());
  }
}

/*
================================================================================
RANGKUMAN KONSEP STATE MANAGEMENT DASAR
================================================================================

1. STATEFULWIDGET vs STATELESSWIDGET
   - StatelessWidget: Tidak punya state, immutable
   - StatefulWidget: Punya state yang bisa berubah, mutable

2. LIFECYCLE METHODS
   - createState(): Membuat State object
   - initState(): Initialize state, dipanggil sekali
   - build(): Render UI, dipanggil setiap setState
   - didUpdateWidget(): Dipanggil ketika props berubah
   - dispose(): Cleanup resources

3. setState()
   - Method untuk update state dan trigger rebuild
   - Harus dipanggil untuk update UI
   - Jangan panggil di build() method
   - Check mounted sebelum setState di async operations

4. STATE vs PROPS
   - State: Internal data, mutable, owned by widget
   - Props: External data, immutable, dari parent

5. COMMON PATTERNS
   - Counter: Increment/decrement number
   - Toggle: Boolean ON/OFF state
   - Form: TextEditingController untuk input
   - List: Add, remove, update items
   - Async: Loading, success, error states
   - State Lifting: Parent holds state, children receive via props

6. BEST PRACTICES
   ✓ Minimal state (only store what's needed)
   ✓ Immutable updates (create new objects)
   ✓ Dispose controllers
   ✓ Check mounted before setState in async
   ✓ Group related state
   ✓ Use const when possible

7. COMMON MISTAKES
   ✗ Forget setState
   ✗ Mutate state directly
   ✗ Forget to dispose
   ✗ setState after dispose
   ✗ Complex logic in setState
   ✗ setState in build method

8. FORM MANAGEMENT
   - TextEditingController untuk manage input
   - Form & GlobalKey untuk validation
   - onChanged untuk real-time updates
   - onSaved untuk submit form

9. LIST MANAGEMENT
   - Create new list untuk update (immutability)
   - Use spread operator [...] untuk copy
   - Filter, map, where untuk transformasi

10. STATE LIFTING
    - Move state ke parent untuk share ke children
    - Pass state via props
    - Pass callbacks untuk update state dari child

================================================================================
LATIHAN
================================================================================

1. Buat counter dengan step (increment/decrement by custom value)
2. Buat form login dengan validation
3. Buat shopping cart app (add, remove, update quantity, calculate total)
4. Buat expense tracker dengan filter by category
5. Buat note taking app dengan search functionality
6. Implement undo/redo functionality
7. Create multi-step form dengan state management
8. Build weather app dengan loading states

================================================================================
NEXT STEP: NAVIGASI
================================================================================

Setelah memahami state management dasar, lanjut ke:
- Navigator.push & Navigator.pop
- Named routes
- Passing data between screens
- Return data from screen
- Navigation dengan state

Happy Learning! 🚀
*/
