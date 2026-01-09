// CONTOH LENGKAP NAVIGASI FLUTTER
// =================================
// File ini mendemonstrasikan semua konsep navigasi di Flutter
// termasuk push/pop, passing data, named routes, dan patterns

import 'package:flutter/material.dart';

void main() {
  // Menjalankan aplikasi dengan MyApp sebagai root widget
  runApp(const MyApp());
}

// ============================================================================
// ROOT APP - Setup Named Routes
// ============================================================================

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigation Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // NAMED ROUTES: Define semua routes di sini
      // Key adalah route name, value adalah builder function
      routes: {
        '/': (context) => const HomePage(),
        '/basic': (context) => const BasicNavigationPage(),
        '/passing-data': (context) => const PassingDataPage(),
        '/return-data': (context) => const ReturnDataPage(),
        '/named-routes': (context) => const NamedRoutesPage(),
        '/guards': (context) => const NavigationGuardsPage(),
        '/patterns': (context) => const NavigationPatternsPage(),
        '/drawer': (context) => const DrawerNavigationDemo(),
        '/bottom-nav': (context) => const BottomNavigationDemo(),
        '/tabs': (context) => const TabNavigationDemo(),
        '/deep-linking': (context) => const DeepLinkingDemo(),
      },
      // Initial route (home screen)
      initialRoute: '/',
      // onGenerateRoute untuk dynamic routing
      onGenerateRoute: _onGenerateRoute,
      // onUnknownRoute untuk handle 404
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => const NotFoundPage(),
        );
      },
    );
  }

  // Dynamic route generation
  static Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    // Parse URI untuk dynamic routes
    final uri = Uri.parse(settings.name ?? '');

    // Example: /product/123
    if (uri.pathSegments.length == 2 && uri.pathSegments.first == 'product') {
      final id = uri.pathSegments[1];
      return MaterialPageRoute(
        builder: (context) => ProductDetailPage(productId: id),
      );
    }

    // Return null untuk let routes map handle it
    return null;
  }
}

// ============================================================================
// SECTION 1: HOME PAGE - Navigation Menu
// ============================================================================

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigation Demo'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header
          Card(
            color: Colors.blue[50],
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(Icons.navigation, size: 48, color: Colors.blue),
                  SizedBox(height: 8),
                  Text(
                    'Flutter Navigation Examples',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Explore different navigation patterns',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Menu items
          _buildMenuItem(
            context,
            title: '1. Basic Navigation',
            subtitle: 'Navigator.push & pop',
            icon: Icons.arrow_forward,
            route: '/basic',
          ),
          _buildMenuItem(
            context,
            title: '2. Passing Data',
            subtitle: 'Send data to new screen',
            icon: Icons.send,
            route: '/passing-data',
          ),
          _buildMenuItem(
            context,
            title: '3. Return Data',
            subtitle: 'Get data back from screen',
            icon: Icons.keyboard_return,
            route: '/return-data',
          ),
          _buildMenuItem(
            context,
            title: '4. Named Routes',
            subtitle: 'Using route names',
            icon: Icons.label,
            route: '/named-routes',
          ),
          _buildMenuItem(
            context,
            title: '5. Navigation Guards',
            subtitle: 'WillPopScope & confirmation',
            icon: Icons.security,
            route: '/guards',
          ),
          _buildMenuItem(
            context,
            title: '6. Common Patterns',
            subtitle: 'Login flow, drawer, tabs',
            icon: Icons.pattern,
            route: '/patterns',
          ),
          _buildMenuItem(
            context,
            title: '7. Drawer Navigation',
            subtitle: 'Side menu navigation',
            icon: Icons.menu,
            route: '/drawer',
          ),
          _buildMenuItem(
            context,
            title: '8. Bottom Navigation',
            subtitle: 'Bottom nav bar with tabs',
            icon: Icons.navigation,
            route: '/bottom-nav',
          ),
          _buildMenuItem(
            context,
            title: '9. Tab Navigation',
            subtitle: 'TabBar and TabView',
            icon: Icons.tab,
            route: '/tabs',
          ),
          _buildMenuItem(
            context,
            title: '10. Deep Linking',
            subtitle: 'URL schemes & deep links',
            icon: Icons.link,
            route: '/deep-linking',
          ),
        ],
      ),
    );
  }

  // Helper method untuk membuat menu item
  Widget _buildMenuItem(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required String route,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, size: 32, color: Colors.blue),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          // Navigate menggunakan named route
          Navigator.pushNamed(context, route);
        },
      ),
    );
  }
}

// ============================================================================
// SECTION 2: BASIC NAVIGATION - Push & Pop
// ============================================================================

class BasicNavigationPage extends StatelessWidget {
  const BasicNavigationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Basic Navigation'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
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
                      'Navigator.push & pop:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('• push: Add new screen to stack'),
                    Text('• pop: Remove current screen'),
                    Text('• MaterialPageRoute: Route with transition'),
                    Text('• Context: Required for navigation'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Push to second screen
            ElevatedButton.icon(
              onPressed: () {
                // BASIC PUSH: Navigate ke screen baru
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SecondScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Push to Second Screen'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),
            const SizedBox(height: 8),

            // Push to third screen
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ThirdScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Push to Third Screen'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),
            const SizedBox(height: 16),

            // Stack visualization
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Current Stack:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('┌─────────────────┐'),
                    Text('│ Basic Nav (YOU) │ ← Top'),
                    Text('├─────────────────┤'),
                    Text('│ Home            │'),
                    Text('└─────────────────┘'),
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

// Second Screen (untuk demo basic navigation)
class SecondScreen extends StatelessWidget {
  const SecondScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar dengan back button otomatis
      appBar: AppBar(
        title: const Text('Second Screen'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Card(
              color: Colors.green,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(Icons.check_circle, size: 48, color: Colors.white),
                    SizedBox(height: 8),
                    Text(
                      'You are on Second Screen!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Manual pop button
            ElevatedButton.icon(
              onPressed: () {
                // POP: Kembali ke screen sebelumnya
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Go Back (Pop)'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
            const SizedBox(height: 8),

            // Push to third
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ThirdScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Push to Third Screen'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),
            const SizedBox(height: 16),

            // Stack visualization
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Current Stack:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('┌─────────────────┐'),
                    Text('│ Second (YOU)    │ ← Top'),
                    Text('├─────────────────┤'),
                    Text('│ Basic Nav       │'),
                    Text('├─────────────────┤'),
                    Text('│ Home            │'),
                    Text('└─────────────────┘'),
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

// Third Screen (untuk demo navigation stack)
class ThirdScreen extends StatelessWidget {
  const ThirdScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Third Screen'),
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Card(
              color: Colors.purple,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(Icons.looks_3, size: 48, color: Colors.white),
                    SizedBox(height: 8),
                    Text(
                      'Third Screen in Stack!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Pop once
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Pop (Go Back One)'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
            const SizedBox(height: 8),

            // Pop until home
            ElevatedButton.icon(
              onPressed: () {
                // POP UNTIL: Pop sampai route tertentu
                Navigator.popUntil(context, ModalRoute.withName('/'));
              },
              icon: const Icon(Icons.home),
              label: const Text('Pop Until Home'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
            const SizedBox(height: 16),

            // Stack visualization
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Current Stack:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('┌─────────────────┐'),
                    Text('│ Third (YOU)     │ ← Top'),
                    Text('├─────────────────┤'),
                    Text('│ Second          │'),
                    Text('├─────────────────┤'),
                    Text('│ Basic Nav       │'),
                    Text('├─────────────────┤'),
                    Text('│ Home            │'),
                    Text('└─────────────────┘'),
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
// SECTION 3: PASSING DATA - Send Data to Screen
// ============================================================================

// Model class untuk product
class Product {
  final int id;
  final String name;
  final double price;
  final String description;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
  });
}

class PassingDataPage extends StatelessWidget {
  const PassingDataPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Sample products
    final products = [
      Product(
        id: 1,
        name: 'Laptop',
        price: 999.99,
        description: 'High performance laptop',
        imageUrl: '💻',
      ),
      Product(
        id: 2,
        name: 'Smartphone',
        price: 699.99,
        description: 'Latest smartphone',
        imageUrl: '📱',
      ),
      Product(
        id: 3,
        name: 'Headphones',
        price: 199.99,
        description: 'Wireless noise-cancelling',
        imageUrl: '🎧',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Passing Data'),
      ),
      body: Column(
        children: [
          // Info card
          Card(
            margin: const EdgeInsets.all(16),
            color: Colors.blue[50],
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Passing Data via Constructor:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('• Pass data via constructor parameters'),
                  Text('• Can pass any type (int, String, Object, etc)'),
                  Text('• Data available immediately in target screen'),
                  Text('• Tap a product to see detail'),
                ],
              ),
            ),
          ),

          // Product list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return Card(
                  child: ListTile(
                    // Product emoji sebagai leading
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue[100],
                      child: Text(
                        product.imageUrl,
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                    title: Text(
                      product.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      // PASSING DATA: Navigate dengan object
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailScreen(
                            product: product, // Pass entire object
                          ),
                        ),
                      );
                    },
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

// Product Detail Screen (menerima data via constructor)
class ProductDetailScreen extends StatelessWidget {
  // Receive data via constructor
  final Product product;

  const ProductDetailScreen({
    Key? key,
    required this.product,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Product image
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Center(
                  child: Text(
                    product.imageUrl,
                    style: const TextStyle(fontSize: 120),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Product info
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '\$${product.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 32,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(),
                    Text(
                      'Description:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(product.description),
                    const Divider(),
                    Text(
                      'Product ID: ${product.id}',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Buy button
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Added ${product.name} to cart!'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              icon: const Icon(Icons.shopping_cart),
              label: const Text('Add to Cart'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION 4: RETURN DATA - Get Data Back from Screen
// ============================================================================

class ReturnDataPage extends StatefulWidget {
  const ReturnDataPage({Key? key}) : super(key: key);

  @override
  State<ReturnDataPage> createState() => _ReturnDataPageState();
}

class _ReturnDataPageState extends State<ReturnDataPage> {
  // State untuk menyimpan selected values
  String? _selectedFruit;
  String? _selectedColor;
  int? _selectedNumber;

  // Navigate dan tunggu result
  Future<void> _selectFruit() async {
    // AWAIT Navigator.push untuk dapat result
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => const SelectionScreen(
          title: 'Select Fruit',
          options: ['🍎 Apple', '🍌 Banana', '🍇 Grape', '🍊 Orange'],
        ),
      ),
    );

    // Update state dengan result (jika tidak null)
    if (result != null) {
      setState(() {
        _selectedFruit = result;
      });
    }
  }

  Future<void> _selectColor() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => const SelectionScreen(
          title: 'Select Color',
          options: ['🔴 Red', '🟢 Green', '🔵 Blue', '🟡 Yellow'],
        ),
      ),
    );

    if (result != null) {
      setState(() {
        _selectedColor = result;
      });
    }
  }

  Future<void> _selectNumber() async {
    final result = await Navigator.push<int>(
      context,
      MaterialPageRoute(
        builder: (context) => const NumberPickerScreen(),
      ),
    );

    if (result != null) {
      setState(() {
        _selectedNumber = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Return Data'),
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
                    'Returning Data from Screen:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('• Use await Navigator.push to get result'),
                  Text('• Pop with data: Navigator.pop(context, result)'),
                  Text('• Result can be any type'),
                  Text('• Check if result is not null'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Select fruit
          Card(
            child: ListTile(
              leading: const Icon(Icons.apple, color: Colors.red),
              title: const Text('Select Fruit'),
              subtitle: Text(_selectedFruit ?? 'No selection'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: _selectFruit,
            ),
          ),
          const SizedBox(height: 8),

          // Select color
          Card(
            child: ListTile(
              leading: const Icon(Icons.palette, color: Colors.blue),
              title: const Text('Select Color'),
              subtitle: Text(_selectedColor ?? 'No selection'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: _selectColor,
            ),
          ),
          const SizedBox(height: 8),

          // Select number
          Card(
            child: ListTile(
              leading: const Icon(Icons.pin, color: Colors.green),
              title: const Text('Pick Number'),
              subtitle: Text(_selectedNumber?.toString() ?? 'No selection'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: _selectNumber,
            ),
          ),
          const SizedBox(height: 16),

          // Display selected values
          if (_selectedFruit != null ||
              _selectedColor != null ||
              _selectedNumber != null)
            Card(
              color: Colors.green[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Selected Values:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Divider(),
                    if (_selectedFruit != null)
                      Text('Fruit: $_selectedFruit'),
                    if (_selectedColor != null)
                      Text('Color: $_selectedColor'),
                    if (_selectedNumber != null)
                      Text('Number: $_selectedNumber'),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Selection Screen (return data ketika di-pop)
class SelectionScreen extends StatelessWidget {
  final String title;
  final List<String> options;

  const SelectionScreen({
    Key? key,
    required this.title,
    required this.options,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: ListView.builder(
        itemCount: options.length,
        itemBuilder: (context, index) {
          final option = options[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: ListTile(
              title: Text(option),
              trailing: const Icon(Icons.check),
              onTap: () {
                // POP WITH RESULT: Return selected value
                Navigator.pop(context, option);
              },
            ),
          );
        },
      ),
    );
  }
}

// Number Picker Screen
class NumberPickerScreen extends StatefulWidget {
  const NumberPickerScreen({Key? key}) : super(key: key);

  @override
  State<NumberPickerScreen> createState() => _NumberPickerScreenState();
}

class _NumberPickerScreenState extends State<NumberPickerScreen> {
  int _selectedNumber = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pick a Number'),
        actions: [
          // Confirm button di AppBar
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              // Return selected number
              Navigator.pop(context, _selectedNumber);
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Selected Number:',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 16),
            Text(
              '$_selectedNumber',
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Decrease button
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      if (_selectedNumber > 1) _selectedNumber--;
                    });
                  },
                  icon: const Icon(Icons.remove),
                  label: const Text(''),
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(20),
                  ),
                ),
                const SizedBox(width: 32),
                // Increase button
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      if (_selectedNumber < 100) _selectedNumber++;
                    });
                  },
                  icon: const Icon(Icons.add),
                  label: const Text(''),
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(20),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION 5: NAMED ROUTES
// ============================================================================

class NamedRoutesPage extends StatelessWidget {
  const NamedRoutesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Named Routes'),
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
                    'Named Routes:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('• Use route names instead of widgets'),
                  Text('• Centralized route management'),
                  Text('• Easy to maintain'),
                  Text('• Supports deep linking'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Navigate to home using named route
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, '/');
            },
            icon: const Icon(Icons.home),
            label: const Text('Go to Home (/)'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(16),
            ),
          ),
          const SizedBox(height: 8),

          // Dynamic route example
          ElevatedButton.icon(
            onPressed: () {
              // Navigate to dynamic route
              Navigator.pushNamed(context, '/product/123');
            },
            icon: const Icon(Icons.shopping_bag),
            label: const Text('Product Detail (/product/123)'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(16),
            ),
          ),
          const SizedBox(height: 8),

          // Unknown route (404)
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, '/unknown-route');
            },
            icon: const Icon(Icons.error),
            label: const Text('Unknown Route (404)'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(16),
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 16),

          // Available routes
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Available Routes:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Divider(),
                  Text('/ - Home'),
                  Text('/basic - Basic Navigation'),
                  Text('/passing-data - Passing Data'),
                  Text('/return-data - Return Data'),
                  Text('/named-routes - Named Routes'),
                  Text('/guards - Navigation Guards'),
                  Text('/patterns - Navigation Patterns'),
                  Text('/product/:id - Dynamic Route'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Product Detail Page (dari dynamic route)
class ProductDetailPage extends StatelessWidget {
  final String productId;

  const ProductDetailPage({
    Key? key,
    required this.productId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Detail'),
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.shopping_bag,
                  size: 64,
                  color: Colors.blue,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Product Detail',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Product ID: $productId',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'This page was generated dynamically\nfrom route: /product/$productId',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Not Found Page (404)
class NotFoundPage extends StatelessWidget {
  const NotFoundPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('404 - Not Found'),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red,
                ),
                const SizedBox(height: 16),
                const Text(
                  '404',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Page Not Found',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'The requested route does not exist.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/',
                      (route) => false,
                    );
                  },
                  icon: const Icon(Icons.home),
                  label: const Text('Go to Home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION 6: NAVIGATION GUARDS - WillPopScope
// ============================================================================

class NavigationGuardsPage extends StatelessWidget {
  const NavigationGuardsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigation Guards'),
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
                    'WillPopScope:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('• Intercept back button press'),
                  Text('• Show confirmation dialog'),
                  Text('• Prevent accidental navigation'),
                  Text('• Save data before leaving'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Form with confirmation
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FormWithConfirmation(),
                ),
              );
            },
            icon: const Icon(Icons.edit),
            label: const Text('Form with Exit Confirmation'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(16),
            ),
          ),
          const SizedBox(height: 8),

          // Double back to exit
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DoubleBackToExit(),
                ),
              );
            },
            icon: const Icon(Icons.exit_to_app),
            label: const Text('Double Back to Exit'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(16),
            ),
          ),
        ],
      ),
    );
  }
}

// Form with Exit Confirmation
class FormWithConfirmation extends StatefulWidget {
  const FormWithConfirmation({Key? key}) : super(key: key);

  @override
  State<FormWithConfirmation> createState() => _FormWithConfirmationState();
}

class _FormWithConfirmationState extends State<FormWithConfirmation> {
  final _textController = TextEditingController();
  bool _hasUnsavedChanges = false;

  @override
  void initState() {
    super.initState();
    // Listen to changes
    _textController.addListener(() {
      if (!_hasUnsavedChanges && _textController.text.isNotEmpty) {
        setState(() {
          _hasUnsavedChanges = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  // Show confirmation dialog
  Future<bool> _showExitConfirmation() async {
    if (!_hasUnsavedChanges) {
      return true; // Allow pop if no changes
    }

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Discard changes?'),
        content: const Text('You have unsaved changes. Are you sure you want to leave?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Discard'),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      // onWillPop dipanggil ketika user menekan back button
      // Return true untuk allow pop, false untuk prevent
      onWillPop: _showExitConfirmation,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Form'),
          backgroundColor: _hasUnsavedChanges ? Colors.orange : null,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Warning card
              if (_hasUnsavedChanges)
                Card(
                  color: Colors.orange[100],
                  child: const Padding(
                    padding: EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(Icons.warning, color: Colors.orange),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'You have unsaved changes',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 16),

              // Text field
              TextField(
                controller: _textController,
                decoration: const InputDecoration(
                  labelText: 'Enter some text',
                  hintText: 'Type something...',
                  border: OutlineInputBorder(),
                ),
                maxLines: 5,
              ),
              const SizedBox(height: 16),

              // Save button
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _hasUnsavedChanges = false;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Changes saved!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                icon: const Icon(Icons.save),
                label: const Text('Save'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              // Info
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Try to go back:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('• If you have unsaved changes, you will see a confirmation dialog'),
                      Text('• Press "Discard" to leave without saving'),
                      Text('• Press "Cancel" to stay on this page'),
                      Text('• Press "Save" to save changes'),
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

// Double Back to Exit Pattern
class DoubleBackToExit extends StatefulWidget {
  const DoubleBackToExit({Key? key}) : super(key: key);

  @override
  State<DoubleBackToExit> createState() => _DoubleBackToExitState();
}

class _DoubleBackToExitState extends State<DoubleBackToExit> {
  DateTime? _lastBackPressed;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final now = DateTime.now();
        final maxDuration = const Duration(seconds: 2);

        // Check if back was pressed recently
        if (_lastBackPressed == null ||
            now.difference(_lastBackPressed!) > maxDuration) {
          // First back press
          _lastBackPressed = now;

          // Show snackbar
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Press back again to exit'),
              duration: Duration(seconds: 2),
            ),
          );

          return false; // Prevent pop
        }

        // Second back press within duration
        return true; // Allow pop
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Double Back to Exit'),
        ),
        body: const Center(
          child: Card(
            margin: EdgeInsets.all(16),
            child: Padding(
              padding: EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.exit_to_app,
                    size: 64,
                    color: Colors.blue,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Double Back to Exit',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Press back button twice within 2 seconds to exit.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION 7: COMMON NAVIGATION PATTERNS
// ============================================================================

class NavigationPatternsPage extends StatelessWidget {
  const NavigationPatternsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigation Patterns'),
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
                    'Common Patterns:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('• Login Flow'),
                  Text('• Replace vs Push'),
                  Text('• Clear Stack'),
                  Text('• Drawer Navigation'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Login flow
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginFlowDemo(),
                ),
              );
            },
            icon: const Icon(Icons.login),
            label: const Text('Login Flow Pattern'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(16),
            ),
          ),
          const SizedBox(height: 8),

          // Modal bottom sheet
          ElevatedButton.icon(
            onPressed: () {
              _showModalBottomSheetDemo(context);
            },
            icon: const Icon(Icons.arrow_upward),
            label: const Text('Modal Bottom Sheet'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(16),
            ),
          ),
          const SizedBox(height: 8),

          // Dialog navigation
          ElevatedButton.icon(
            onPressed: () {
              _showDialogDemo(context);
            },
            icon: const Icon(Icons.message),
            label: const Text('Dialog Navigation'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(16),
            ),
          ),
        ],
      ),
    );
  }

  // Modal Bottom Sheet Demo
  void _showModalBottomSheetDemo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Modal Bottom Sheet',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text('This is a modal bottom sheet. It slides up from the bottom.'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
        );
      },
    );
  }

  // Dialog Demo
  void _showDialogDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Dialog Navigation'),
          content: const Text('Dialogs are also a form of navigation!'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}

// Login Flow Demo
class LoginFlowDemo extends StatelessWidget {
  const LoginFlowDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.login, size: 64, color: Colors.blue),
              const SizedBox(height: 16),
              const Text(
                'Login Screen',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),

              // Login button
              ElevatedButton.icon(
                onPressed: () {
                  // LOGIN SUCCESS: Go to home and clear stack
                  // Menggunakan pushNamedAndRemoveUntil untuk clear semua screens
                  // dan navigate ke home
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/',
                    (route) => false, // Remove all routes
                  );

                  // Show success message
                  Future.delayed(const Duration(milliseconds: 500), () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Login successful!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  });
                },
                icon: const Icon(Icons.check),
                label: const Text('Login (Clear Stack)'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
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
                        'Login Flow Pattern:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('• User logs in'),
                      Text('• Navigate to home'),
                      Text('• Clear all previous screens'),
                      Text('• User cannot go back to login'),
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
// SECTION 8: DRAWER NAVIGATION
// ============================================================================

// Drawer Navigation Demo - Side menu navigation
class DrawerNavigationDemo extends StatelessWidget {
  const DrawerNavigationDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Drawer Navigation'),
      ),
      // DRAWER: Side menu yang slide dari kiri
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Drawer Header dengan gradient background
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.blue.shade700],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 40, color: Colors.blue),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'John Doe',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'john@example.com',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),

            // Menu Items
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context); // Close drawer
                // Already on this screen
              },
            ),
            ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: const Text('Products'),
              onTap: () {
                Navigator.pop(context); // Close drawer
                Navigator.pushNamed(context, '/passing-data');
              },
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Favorites'),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '5',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening Favorites...')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening Settings...')),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.help),
              title: const Text('Help & Support'),
              onTap: () {
                Navigator.pop(context);
                _showHelpDialog(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About'),
              onTap: () {
                Navigator.pop(context);
                _showAboutDialog(context);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Logout',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                Navigator.pop(context);
                _showLogoutDialog(context);
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.menu, size: 64, color: Colors.blue),
            const SizedBox(height: 16),
            const Text(
              'Drawer Navigation Demo',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tap the menu icon to open drawer',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 32),
            Card(
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Drawer Features:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildFeature('• Side menu navigation'),
                    _buildFeature('• User profile header'),
                    _buildFeature('• Menu items with icons'),
                    _buildFeature('• Badge for notifications'),
                    _buildFeature('• Logout confirmation'),
                    _buildFeature('• Auto-close after selection'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeature(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(text),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Help & Support'),
        content: const Text(
          'Need help? Contact us at:\n\n'
          'Email: support@example.com\n'
          'Phone: +1 234 567 890',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About'),
        content: const Text(
          'Navigation Demo App\n'
          'Version 1.0.0\n\n'
          'A comprehensive Flutter navigation example.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/',
                (route) => false,
              );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Logged out successfully'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// SECTION 9: BOTTOM NAVIGATION
// ============================================================================

// Bottom Navigation Demo - Tab bar at bottom
class BottomNavigationDemo extends StatefulWidget {
  const BottomNavigationDemo({Key? key}) : super(key: key);

  @override
  State<BottomNavigationDemo> createState() => _BottomNavigationDemoState();
}

class _BottomNavigationDemoState extends State<BottomNavigationDemo> {
  // Current selected index
  int _currentIndex = 0;

  // List of screens untuk setiap tab
  final List<Widget> _screens = [
    const BottomNavHomeScreen(),
    const BottomNavSearchScreen(),
    const BottomNavFavoritesScreen(),
    const BottomNavProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Display screen berdasarkan selected index
      body: _screens[_currentIndex],
      // BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          // Update selected index
          setState(() {
            _currentIndex = index;
          });
        },
        // Type: fixed (untuk 3-5 items) atau shifting (untuk 4+ items)
        type: BottomNavigationBarType.fixed,
        // Styling
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 14,
        unselectedFontSize: 12,
        // Items (max 5 recommended)
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            activeIcon: Icon(Icons.home, size: 28),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            activeIcon: Icon(Icons.search, size: 28),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            activeIcon: Icon(Icons.favorite, size: 28),
            label: 'Favorites',
            // Badge untuk notification
            // badge: Text('3'),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            activeIcon: Icon(Icons.person, size: 28),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// Screen 1: Home
class BottomNavHomeScreen extends StatelessWidget {
  const BottomNavHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Colors.blue[50],
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(Icons.home, size: 48, color: Colors.blue),
                  SizedBox(height: 8),
                  Text(
                    'Home Screen',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text('Main dashboard content'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildCard('Recent Items', Icons.history, Colors.orange),
          _buildCard('Trending', Icons.trending_up, Colors.green),
          _buildCard('Recommended', Icons.star, Colors.purple),
        ],
      ),
    );
  }

  Widget _buildCard(String title, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

// Screen 2: Search
class BottomNavSearchScreen extends StatefulWidget {
  const BottomNavSearchScreen({Key? key}) : super(key: key);

  @override
  State<BottomNavSearchScreen> createState() => _BottomNavSearchScreenState();
}

class _BottomNavSearchScreenState extends State<BottomNavSearchScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          Expanded(
            child: _searchQuery.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          'Start typing to search',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.article),
                        ),
                        title: Text('Result ${index + 1}'),
                        subtitle: Text('Matches "$_searchQuery"'),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Tapped Result ${index + 1}'),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// Screen 3: Favorites
class BottomNavFavoritesScreen extends StatelessWidget {
  const BottomNavFavoritesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 8,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: const Icon(Icons.favorite, color: Colors.red),
              title: Text('Favorite Item ${index + 1}'),
              subtitle: const Text('Added to favorites'),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.grey),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Removed Item ${index + 1}'),
                      action: SnackBarAction(
                        label: 'Undo',
                        onPressed: () {},
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

// Screen 4: Profile
class BottomNavProfileScreen extends StatelessWidget {
  const BottomNavProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile header
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.blue,
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'John Doe',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    'john@example.com',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Edit Profile'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Settings
          _buildSettingItem(context, 'Account Settings', Icons.settings),
          _buildSettingItem(context, 'Notifications', Icons.notifications),
          _buildSettingItem(context, 'Privacy', Icons.privacy_tip),
          _buildSettingItem(context, 'Help & Support', Icons.help),
          _buildSettingItem(context, 'About', Icons.info),
        ],
      ),
    );
  }

  Widget _buildSettingItem(BuildContext context, String title, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Tapped $title')),
          );
        },
      ),
    );
  }
}

// ============================================================================
// SECTION 10: TAB NAVIGATION
// ============================================================================

// Tab Navigation Demo - Tabs at top
class TabNavigationDemo extends StatelessWidget {
  const TabNavigationDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // DefaultTabController provides TabController to descendants
    return DefaultTabController(
      length: 4, // Number of tabs
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tab Navigation'),
          bottom: const TabBar(
            // isScrollable: true, // Enable scrolling untuk banyak tabs
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            tabs: [
              Tab(
                icon: Icon(Icons.home),
                text: 'Home',
              ),
              Tab(
                icon: Icon(Icons.explore),
                text: 'Explore',
              ),
              Tab(
                icon: Icon(Icons.notifications),
                text: 'Notif',
              ),
              Tab(
                icon: Icon(Icons.settings),
                text: 'Settings',
              ),
            ],
          ),
        ),
        // TabBarView contains the content of each tab
        body: const TabBarView(
          children: [
            TabHomeScreen(),
            TabExploreScreen(),
            TabNotificationsScreen(),
            TabSettingsScreen(),
          ],
        ),
      ),
    );
  }
}

// Tab 1: Home
class TabHomeScreen extends StatelessWidget {
  const TabHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: Colors.blue[50],
          child: const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Icon(Icons.home, size: 48, color: Colors.blue),
                SizedBox(height: 8),
                Text(
                  'Home Tab',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text('Swipe left/right to switch tabs'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ...List.generate(
          5,
          (index) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text('Home Item ${index + 1}'),
              subtitle: const Text('Tap to view details'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Tapped Item ${index + 1}')),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

// Tab 2: Explore
class TabExploreScreen extends StatelessWidget {
  const TabExploreScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1,
      ),
      itemCount: 10,
      itemBuilder: (context, index) {
        return Card(
          child: InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Tapped Grid ${index + 1}')),
              );
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.explore,
                  size: 48,
                  color: Colors.orange[700],
                ),
                const SizedBox(height: 8),
                Text(
                  'Explore ${index + 1}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Tab 3: Notifications
class TabNotificationsScreen extends StatelessWidget {
  const TabNotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 15,
      itemBuilder: (context, index) {
        final isUnread = index < 3;
        return Card(
          color: isUnread ? Colors.blue[50] : null,
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: isUnread ? Colors.blue : Colors.grey,
              child: Icon(
                Icons.notifications,
                color: Colors.white,
                size: 20,
              ),
            ),
            title: Text(
              'Notification ${index + 1}',
              style: TextStyle(
                fontWeight: isUnread ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            subtitle: Text(
              isUnread ? 'New notification' : '2 hours ago',
              style: TextStyle(
                color: isUnread ? Colors.blue : Colors.grey,
              ),
            ),
            trailing: isUnread
                ? Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                  )
                : null,
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Opened Notification ${index + 1}')),
              );
            },
          ),
        );
      },
    );
  }
}

// Tab 4: Settings
class TabSettingsScreen extends StatefulWidget {
  const TabSettingsScreen({Key? key}) : super(key: key);

  @override
  State<TabSettingsScreen> createState() => _TabSettingsScreenState();
}

class _TabSettingsScreenState extends State<TabSettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  double _fontSize = 14;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Enable Notifications'),
                subtitle: const Text('Receive push notifications'),
                value: _notificationsEnabled,
                onChanged: (value) {
                  setState(() {
                    _notificationsEnabled = value;
                  });
                },
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Dark Mode'),
                subtitle: const Text('Use dark theme'),
                value: _darkModeEnabled,
                onChanged: (value) {
                  setState(() {
                    _darkModeEnabled = value;
                  });
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Font Size: ${_fontSize.toInt()}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Slider(
                  value: _fontSize,
                  min: 10,
                  max: 24,
                  divisions: 14,
                  label: _fontSize.toInt().toString(),
                  onChanged: (value) {
                    setState(() {
                      _fontSize = value;
                    });
                  },
                ),
                Text(
                  'Sample text with current font size',
                  style: TextStyle(fontSize: _fontSize),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.language),
                title: const Text('Language'),
                subtitle: const Text('English'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.security),
                title: const Text('Privacy'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text('About'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// SECTION 11: DEEP LINKING SIMULATION
// ============================================================================

// Deep Linking Demo - Simulate handling deep links
class DeepLinkingDemo extends StatefulWidget {
  const DeepLinkingDemo({Key? key}) : super(key: key);

  @override
  State<DeepLinkingDemo> createState() => _DeepLinkingDemoState();
}

class _DeepLinkingDemoState extends State<DeepLinkingDemo> {
  String? _lastDeepLink;
  final List<String> _deepLinkHistory = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Deep Linking Demo'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Info Card
          Card(
            color: Colors.blue[50],
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.link, color: Colors.blue),
                      SizedBox(width: 8),
                      Text(
                        'Deep Linking',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Deep linking memungkinkan aplikasi dibuka langsung '
                    'ke screen tertentu dari URL eksternal.',
                  ),
                  SizedBox(height: 8),
                  Text(
                    '💡 Tips: Dalam produksi, gunakan package uni_links '
                    'atau app_links untuk handle deep links dari URL.',
                    style: TextStyle(
                      color: Colors.blue,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // URL Scheme Examples
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '📱 Contoh URL Schemes:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    '• myapp://home\n'
                    '• myapp://product/123\n'
                    '• myapp://user/john/profile\n'
                    '• myapp://search?q=flutter\n'
                    '• https://myapp.com/product/456',
                    style: TextStyle(fontFamily: 'monospace'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Simulate Deep Links
          const Text(
            'Simulasi Deep Links:',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          // Deep Link Buttons
          _buildDeepLinkButton(
            'myapp://home',
            'Open Home Screen',
            Icons.home,
            Colors.blue,
          ),
          _buildDeepLinkButton(
            'myapp://product/999',
            'Open Product #999',
            Icons.shopping_bag,
            Colors.green,
          ),
          _buildDeepLinkButton(
            'myapp://user/john/profile',
            'Open User Profile',
            Icons.person,
            Colors.orange,
          ),
          _buildDeepLinkButton(
            'myapp://search?q=flutter&category=mobile',
            'Search "flutter"',
            Icons.search,
            Colors.purple,
          ),
          _buildDeepLinkButton(
            'https://myapp.com/promo/summer-sale',
            'Open Promo Page',
            Icons.local_offer,
            Colors.red,
          ),
          const SizedBox(height: 16),

          // Last Deep Link
          if (_lastDeepLink != null)
            Card(
              color: Colors.green[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green),
                        SizedBox(width: 8),
                        Text(
                          'Last Deep Link:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _lastDeepLink!,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // History
          if (_deepLinkHistory.isNotEmpty) ...[
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'History:',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              _deepLinkHistory.clear();
                              _lastDeepLink = null;
                            });
                          },
                          child: const Text('Clear'),
                        ),
                      ],
                    ),
                    const Divider(),
                    ..._deepLinkHistory.reversed.take(5).map(
                          (link) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text(
                              '• $link',
                              style: const TextStyle(
                                fontSize: 12,
                                fontFamily: 'monospace',
                              ),
                            ),
                          ),
                        ),
                  ],
                ),
              ),
            ),
          ],

          // Implementation Code Example
          const SizedBox(height: 16),
          Card(
            color: Colors.grey[100],
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '💻 Implementasi Real:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '1. Add package: uni_links atau app_links\n'
                    '2. Configure AndroidManifest.xml\n'
                    '3. Configure Info.plist (iOS)\n'
                    '4. Listen to incoming links\n'
                    '5. Parse URL dan navigate',
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeepLinkButton(
    String url,
    String label,
    IconData icon,
    Color color,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(label),
        subtitle: Text(
          url,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 11,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward),
        onTap: () => _handleDeepLink(url),
      ),
    );
  }

  // Simulate Deep Link Handler
  void _handleDeepLink(String url) {
    setState(() {
      _lastDeepLink = url;
      _deepLinkHistory.add(url);
    });

    // Parse URL
    final uri = Uri.parse(url);
    
    // Show parsing result
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.link, color: Colors.blue),
            SizedBox(width: 8),
            Text('Deep Link Parsed'),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoRow('Scheme:', uri.scheme),
              _buildInfoRow('Host:', uri.host),
              _buildInfoRow('Path:', uri.path),
              if (uri.pathSegments.isNotEmpty) ...[
                const Divider(),
                const Text(
                  'Path Segments:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                ...uri.pathSegments.asMap().entries.map(
                      (entry) => Text('  [${entry.key}]: ${entry.value}'),
                    ),
              ],
              if (uri.queryParameters.isNotEmpty) ...[
                const Divider(),
                const Text(
                  'Query Parameters:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                ...uri.queryParameters.entries.map(
                      (entry) => Text('  ${entry.key}: ${entry.value}'),
                    ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _navigateBasedOnDeepLink(uri);
            },
            child: const Text('Navigate'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(
              value.isEmpty ? '(empty)' : value,
              style: TextStyle(
                fontFamily: 'monospace',
                color: value.isEmpty ? Colors.grey : Colors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Navigate based on deep link
  void _navigateBasedOnDeepLink(Uri uri) {
    // Example routing logic
    if (uri.path == '/home' || uri.path == 'home') {
      Navigator.pushNamed(context, '/');
    } else if (uri.pathSegments.isNotEmpty &&
        uri.pathSegments.first == 'product') {
      // Navigate to product detail
      if (uri.pathSegments.length > 1) {
        final productId = uri.pathSegments[1];
        Navigator.pushNamed(context, '/product/$productId');
      }
    } else if (uri.pathSegments.length >= 2 &&
        uri.pathSegments.first == 'user') {
      // Navigate to user profile
      final username = uri.pathSegments[1];
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DeepLinkResultScreen(
            title: 'User Profile',
            content: 'Username: $username',
            uri: uri,
          ),
        ),
      );
    } else if (uri.path == '/search' || uri.pathSegments.contains('search')) {
      // Navigate to search
      final query = uri.queryParameters['q'] ?? '';
      final category = uri.queryParameters['category'] ?? '';
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DeepLinkResultScreen(
            title: 'Search Results',
            content: 'Query: $query\nCategory: $category',
            uri: uri,
          ),
        ),
      );
    } else if (uri.pathSegments.isNotEmpty &&
        uri.pathSegments.first == 'promo') {
      // Navigate to promo
      final promoName = uri.pathSegments.length > 1
          ? uri.pathSegments[1]
          : 'unknown';
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DeepLinkResultScreen(
            title: 'Promo',
            content: 'Promo: ${promoName.replaceAll('-', ' ')}',
            uri: uri,
          ),
        ),
      );
    } else {
      // Unknown route
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unknown route: ${uri.path}'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }
}

// Result Screen untuk Deep Link Navigation
class DeepLinkResultScreen extends StatelessWidget {
  final String title;
  final String content;
  final Uri uri;

  const DeepLinkResultScreen({
    Key? key,
    required this.title,
    required this.content,
    required this.uri,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Success Card
            Card(
              color: Colors.green[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      size: 64,
                      color: Colors.green,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      '✅ Deep Link Berhasil!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Navigated to: $title',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Content Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Parsed Content:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      content,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // URL Info Card
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Original URL:',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      uri.toString(),
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Back Button
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Back to Deep Linking Demo'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
RANGKUMAN KONSEP NAVIGASI
================================================================================

1. BASIC NAVIGATION
   - Navigator.push: Add new screen
   - Navigator.pop: Remove current screen
   - MaterialPageRoute: Route with Material transition
   - Context required for navigation

2. NAVIGATION STACK
   - Stack structure (LIFO - Last In First Out)
   - Push: Add to top
   - Pop: Remove from top
   - PopUntil: Remove multiple
   - CanPop: Check if can pop

3. PASSING DATA
   - Via constructor (recommended)
   - Can pass any type
   - Type-safe
   - Data available immediately

4. RETURNING DATA
   - await Navigator.push to get result
   - Navigator.pop with result
   - Check if result is not null
   - Use for selections, confirmations

5. NAMED ROUTES
   - Use route names (strings)
   - Centralized in routes map
   - Navigator.pushNamed
   - Supports deep linking

6. DYNAMIC ROUTES
   - onGenerateRoute callback
   - Parse URL parameters
   - Dynamic page generation
   - Error handling

7. NAVIGATION GUARDS
   - WillPopScope widget
   - Intercept back button
   - Show confirmation
   - Prevent accidental exit

8. COMMON PATTERNS
   - Login flow: pushNamedAndRemoveUntil
   - Logout: pushNamedAndRemoveUntil
   - Replace screen: pushReplacement
   - Clear stack: (route) => false
   - Double back to exit
   - Modal navigation

9. DRAWER NAVIGATION
   - Drawer widget untuk side menu
   - DrawerHeader untuk profile section
   - Auto-close setelah selection
   - Support badges dan dividers

10. BOTTOM NAVIGATION
    - BottomNavigationBar dengan 3-5 items
    - State management untuk selected index
    - IndexedStack atau manual switching
    - Icons + labels

11. TAB NAVIGATION
    - DefaultTabController + TabBar + TabBarView
    - Swipeable tabs
    - Icons + text labels
    - Scrollable tabs untuk banyak items

12. DEEP LINKING
    - URL Schemes (myapp://)
    - Universal Links (https://)
    - Parse URI parameters
    - Navigate based on URL
    - Production: use uni_links or app_links package
    - Configure AndroidManifest.xml & Info.plist

13. BEST PRACTICES
    ✓ Use named routes for large apps
    ✓ Create route constants
    ✓ Type-safe arguments
    ✓ Handle 404 errors
    ✓ Dispose controllers
    ✓ Check mounted before async setState
    ✓ Close drawer before navigation
    ✓ Save state di bottom navigation

14. NAVIGATOR METHODS
    - push / pushNamed
    - pop
    - pushReplacement / pushReplacementNamed
    - pushAndRemoveUntil / pushNamedAndRemoveUntil
    - popUntil
    - canPop / maybePop

================================================================================
LATIHAN
================================================================================

1. Buat multi-page app dengan 3+ screens
2. Implement product list → detail flow dengan passing data
3. Buat form yang return data ke previous screen
4. Setup named routes untuk semua screens
5. Implement confirmation dialog before exit
6. Buat login flow yang clear stack after login
7. Create settings screen dengan return changes
8. Implement drawer navigation

================================================================================
NEXT STEP: PROJECT BMI CALCULATOR
================================================================================

Aplikasi lengkap yang menggunakan:
- State Management (setState)
- Navigation (multi-screen)
- Passing data
- Return results
- Form input
- Calculations

Happy Learning! 🚀
*/
