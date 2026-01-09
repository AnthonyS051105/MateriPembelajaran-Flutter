# Navigasi Flutter

## 📋 DAFTAR ISI LENGKAP

### BAGIAN 1: DASAR NAVIGASI

1. [Pengenalan Navigasi](#pengenalan-navigasi)

   - Apa itu Navigasi?
   - Navigation Stack Concept
   - Analogi Sederhana

2. [Navigator.push & Navigator.pop](#navigatorpush--navigatorpop)

   - Basic Navigation
   - Push ke Screen Baru
   - Pop Kembali ke Screen Sebelumnya
   - Syntax dan Contoh

3. [MaterialPageRoute](#materialpageroute)
   - Apa itu MaterialPageRoute?
   - Builder Function
   - Transition Animation

### BAGIAN 2: PASSING DATA

4. [Passing Data ke Screen Baru](#passing-data-ke-screen-baru)

   - Via Constructor
   - Sending Complex Data
   - Best Practices

5. [Returning Data dari Screen](#returning-data-dari-screen)
   - Pop dengan Result
   - Await Navigator.push
   - Use Cases

### BAGIAN 3: NAMED ROUTES

6. [Named Routes](#named-routes)

   - Apa itu Named Routes?
   - Defining Routes
   - Using Named Routes
   - Advantages

7. [Route Arguments](#route-arguments)

   - Passing Arguments via Settings
   - Extracting Arguments
   - Type Safety

8. [onGenerateRoute](#ongenerateroute)
   - Dynamic Route Generation
   - Parameter Parsing
   - Error Handling

### BAGIAN 4: ADVANCED PATTERNS

9. [Navigation Guards](#navigation-guards)

   - Conditional Navigation
   - Authentication Check
   - WillPopScope

10. [Nested Navigation](#nested-navigation)

    - Multiple Navigators
    - Bottom Navigation
    - Tab Navigation

11. [Deep Linking](#deep-linking)
    - URL-based Navigation
    - Route Configuration
    - Platform Integration

### BAGIAN 5: BEST PRACTICES

12. [Navigation Best Practices](#navigation-best-practices)

    - Code Organization
    - Route Management
    - Error Handling
    - Performance Tips

13. [Common Patterns](#common-patterns)

    - Login Flow
    - Onboarding Flow
    - Drawer Navigation
    - Modal Navigation

14. [Common Mistakes](#common-mistakes)
    - Memory Leaks
    - Navigation Bugs
    - Anti-patterns

### BAGIAN 6: REFERENCE

15. [Syntax Penting](#syntax-penting)
    - Navigator Methods
    - Route Builders
    - Navigation Callbacks

---

## 🎯 Pengenalan Navigasi

### Apa itu Navigasi?

**Navigasi** adalah proses berpindah dari satu screen (halaman) ke screen lain dalam aplikasi Flutter.

### Analogi Sederhana:

Bayangkan navigasi seperti **tumpukan buku** (stack):

```
┌─────────────────┐
│  Screen C       │  ← Top (Visible)
├─────────────────┤
│  Screen B       │
├─────────────────┤
│  Screen A       │  ← Bottom (Home)
└─────────────────┘
```

- **Push**: Tambah buku di atas tumpukan (pindah ke screen baru)
- **Pop**: Ambil buku paling atas (kembali ke screen sebelumnya)
- **Replace**: Ganti buku paling atas
- **PopUntil**: Ambil beberapa buku sekaligus

### Navigation Stack:

Flutter menggunakan **Stack** untuk manage screens:

1. Home screen di-push (bottom of stack)
2. User tap button → Detail screen di-push (on top)
3. User tap back → Detail screen di-pop (removed)
4. Home screen visible lagi

### Konsep Penting:

- **Route**: Representasi dari sebuah screen
- **Navigator**: Object yang manage route stack
- **Context**: Diperlukan untuk akses Navigator

---

## 🚀 Navigator.push & Navigator.pop

### Basic Navigation

Navigator adalah class yang manage route stack.

### Navigator.push

**Push** menambahkan screen baru ke stack.

```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => SecondScreen()),
);
```

**Alur:**

```
Before:                After Push:
┌────────┐            ┌────────────┐
│ First  │            │  Second    │ ← New
└────────┘            ├────────────┤
                      │  First     │
                      └────────────┘
```

### Navigator.pop

**Pop** menghapus screen paling atas dari stack.

```dart
Navigator.pop(context);
```

**Alur:**

```
Before:                After Pop:
┌────────────┐         ┌────────┐
│  Second    │ ← Pop   │ First  │
├────────────┤         └────────┘
│  First     │
└────────────┘
```

### Contoh Lengkap:

```dart
// Screen 1: Home
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Push ke Second Screen
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SecondScreen(),
              ),
            );
          },
          child: Text('Go to Second Screen'),
        ),
      ),
    );
  }
}

// Screen 2: Second
class SecondScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Pop kembali ke Home
            Navigator.pop(context);
          },
          child: Text('Go Back'),
        ),
      ),
    );
  }
}
```

### Auto Back Button:

Scaffold otomatis menambahkan back button di AppBar jika ada screen di bawahnya dalam stack.

```dart
Scaffold(
  appBar: AppBar(
    title: Text('Second Screen'),
    // Back button otomatis muncul
  ),
  // ...
)
```

---

## 📦 MaterialPageRoute

### Apa itu MaterialPageRoute?

**MaterialPageRoute** adalah Route yang menyediakan transition animation Material Design.

### Syntax:

```dart
MaterialPageRoute(
  builder: (context) => TargetScreen(),
)
```

### Builder Function:

Builder adalah function yang return Widget (screen).

```dart
builder: (context) {
  // Bisa ada logic di sini
  return TargetScreen();
}

// Atau shorthand:
builder: (context) => TargetScreen()
```

### Transition Animation:

MaterialPageRoute otomatis memberikan animation:

- **Android**: Slide dari bawah
- **iOS**: Slide dari kanan

### Custom Route (Optional):

Untuk custom animation, bisa extend PageRoute:

```dart
PageRouteBuilder(
  pageBuilder: (context, animation, secondaryAnimation) =>
    TargetScreen(),
  transitionsBuilder: (context, animation, secondaryAnimation, child) {
    return FadeTransition(
      opacity: animation,
      child: child,
    );
  },
)
```

---

## 📤 Passing Data ke Screen Baru

### Via Constructor

Cara paling mudah: pass data via constructor.

### Contoh:

```dart
// Screen dengan parameter
class DetailScreen extends StatelessWidget {
  final String title;
  final int id;

  const DetailScreen({
    required this.title,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text('ID: $id'),
      ),
    );
  }
}

// Navigasi dengan data
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => DetailScreen(
      title: 'Product Detail',
      id: 123,
    ),
  ),
);
```

### Passing Complex Data:

```dart
// Model class
class Product {
  final int id;
  final String name;
  final double price;

  Product({
    required this.id,
    required this.name,
    required this.price,
  });
}

// Screen menerima object
class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Column(
        children: [
          Text('ID: ${product.id}'),
          Text('Price: \$${product.price}'),
        ],
      ),
    );
  }
}

// Navigasi dengan object
final product = Product(id: 1, name: 'Laptop', price: 999.99);
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => ProductDetailScreen(product: product),
  ),
);
```

---

## 📥 Returning Data dari Screen

### Pop dengan Result

Screen bisa return data ketika di-pop.

### Contoh:

```dart
// Screen 1: Menunggu result
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedValue = 'No selection';

  Future<void> _navigateAndGetResult() async {
    // await Navigator.push untuk dapat result
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SelectionScreen(),
      ),
    );

    // Update state dengan result
    if (result != null) {
      setState(() {
        _selectedValue = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Selected: $_selectedValue'),
            ElevatedButton(
              onPressed: _navigateAndGetResult,
              child: Text('Select Item'),
            ),
          ],
        ),
      ),
    );
  }
}

// Screen 2: Return result
class SelectionScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Select')),
      body: ListView(
        children: [
          ListTile(
            title: Text('Option A'),
            onTap: () {
              // Pop dengan result
              Navigator.pop(context, 'Option A');
            },
          ),
          ListTile(
            title: Text('Option B'),
            onTap: () {
              Navigator.pop(context, 'Option B');
            },
          ),
          ListTile(
            title: Text('Option C'),
            onTap: () {
              Navigator.pop(context, 'Option C');
            },
          ),
        ],
      ),
    );
  }
}
```

### Use Cases:

- Select from list
- Form submission result
- Confirmation dialogs
- Camera/gallery selection
- Settings changes

---

## 🏷️ Named Routes

### Apa itu Named Routes?

**Named Routes** adalah sistem routing menggunakan string identifier (nama) untuk screens.

### Advantages:

- ✅ Centralized route management
- ✅ Easy to maintain
- ✅ Better for large apps
- ✅ Supports deep linking
- ✅ Easier testing

### Defining Routes:

Di MaterialApp, define routes map:

```dart
MaterialApp(
  title: 'My App',
  // Define named routes
  routes: {
    '/': (context) => HomeScreen(),
    '/second': (context) => SecondScreen(),
    '/detail': (context) => DetailScreen(),
    '/profile': (context) => ProfileScreen(),
  },
  // Initial route
  initialRoute: '/',
)
```

### Using Named Routes:

```dart
// Push to named route
Navigator.pushNamed(context, '/second');

// Pop back
Navigator.pop(context);
```

### Contoh Lengkap:

```dart
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Named Routes Demo',
      routes: {
        '/': (context) => HomeScreen(),
        '/second': (context) => SecondScreen(),
        '/third': (context) => ThirdScreen(),
      },
      initialRoute: '/',
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/second');
              },
              child: Text('Go to Second'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/third');
              },
              child: Text('Go to Third'),
            ),
          ],
        ),
      ),
    );
  }
}
```

### Best Practice - Route Constants:

```dart
// routes.dart
class Routes {
  static const String home = '/';
  static const String second = '/second';
  static const String detail = '/detail';
  static const String profile = '/profile';
}

// Usage
Navigator.pushNamed(context, Routes.second);
```

---

## 🎯 Route Arguments

### Passing Arguments

Named routes juga bisa pass arguments.

### Contoh:

```dart
// Navigasi dengan arguments
Navigator.pushNamed(
  context,
  '/detail',
  arguments: {
    'id': 123,
    'title': 'Product Name',
  },
);

// Extract arguments di target screen
class DetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Extract arguments
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final id = args['id'];
    final title = args['title'];

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text('ID: $id'),
      ),
    );
  }
}
```

### Type-Safe Arguments:

Buat class untuk arguments:

```dart
// Argument class
class DetailArguments {
  final int id;
  final String title;

  DetailArguments({required this.id, required this.title});
}

// Pass arguments
Navigator.pushNamed(
  context,
  '/detail',
  arguments: DetailArguments(id: 123, title: 'Product'),
);

// Extract arguments
class DetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as DetailArguments;

    return Scaffold(
      appBar: AppBar(title: Text(args.title)),
      body: Center(
        child: Text('ID: ${args.id}'),
      ),
    );
  }
}
```

---

## ⚙️ onGenerateRoute

### Dynamic Route Generation

**onGenerateRoute** adalah callback untuk generate routes dynamically.

### Use Cases:

- Parse URL parameters
- Authentication checks
- Error handling
- Complex routing logic

### Contoh:

```dart
MaterialApp(
  onGenerateRoute: (settings) {
    // settings.name adalah route name
    // settings.arguments adalah arguments

    if (settings.name == '/detail') {
      final args = settings.arguments as DetailArguments;
      return MaterialPageRoute(
        builder: (context) => DetailScreen(args: args),
      );
    }

    if (settings.name == '/profile') {
      return MaterialPageRoute(
        builder: (context) => ProfileScreen(),
      );
    }

    // Default / Unknown route
    return MaterialPageRoute(
      builder: (context) => NotFoundScreen(),
    );
  },
)
```

### With Parameter Parsing:

```dart
onGenerateRoute: (settings) {
  // Parse route like '/product/123'
  final uri = Uri.parse(settings.name!);

  if (uri.pathSegments.length == 2 && uri.pathSegments.first == 'product') {
    final id = uri.pathSegments[1];
    return MaterialPageRoute(
      builder: (context) => ProductScreen(id: id),
    );
  }

  // Default
  return MaterialPageRoute(builder: (context) => HomeScreen());
}
```

---

## 🛡️ Navigation Guards

### WillPopScope

**WillPopScope** menangkap back button press.

### Use Cases:

- Confirm before exit
- Save data before leaving
- Prevent accidental navigation
- Custom back behavior

### Contoh:

```dart
class FormScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      // onWillPop return Future<bool>
      // true = allow pop, false = prevent pop
      onWillPop: () async {
        // Show confirmation dialog
        final shouldPop = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Discard changes?'),
            content: Text('Are you sure you want to leave?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text('Discard'),
              ),
            ],
          ),
        );

        return shouldPop ?? false;
      },
      child: Scaffold(
        appBar: AppBar(title: Text('Form')),
        body: Center(
          child: Text('Form with unsaved changes'),
        ),
      ),
    );
  }
}
```

### Authentication Guard:

```dart
class AuthGuard extends StatelessWidget {
  final Widget child;

  const AuthGuard({required this.child});

  @override
  Widget build(BuildContext context) {
    // Check if user is authenticated
    final isAuthenticated = checkAuth(); // Your auth logic

    if (!isAuthenticated) {
      // Redirect to login
      Future.microtask(() {
        Navigator.pushReplacementNamed(context, '/login');
      });
      return Container(); // Empty while redirecting
    }

    return child;
  }
}

// Usage
routes: {
  '/profile': (context) => AuthGuard(child: ProfileScreen()),
}
```

---

## � Nested Navigation

### Apa itu Nested Navigation?

**Nested Navigation** adalah penggunaan **multiple Navigators** dalam satu aplikasi. Setiap Navigator memiliki stack sendiri yang independent.

### Use Cases:

- Bottom Navigation Bar dengan persistent state
- Tab Navigation dalam screen
- Multi-section apps
- Separate navigation flow per section

### Konsep:

```
App Navigator (Main)
├── Home Navigator (Section 1)
│   ├── Home Screen
│   ├── Detail Screen
│   └── Profile Screen
├── Search Navigator (Section 2)
│   ├── Search Screen
│   └── Results Screen
└── Settings Navigator (Section 3)
    ├── Settings Screen
    └── About Screen
```

### Contoh 1: Bottom Navigation dengan Nested Navigators

```dart
class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Keys untuk setiap Navigator
  final GlobalKey<NavigatorState> _homeNavigatorKey = GlobalKey();
  final GlobalKey<NavigatorState> _searchNavigatorKey = GlobalKey();
  final GlobalKey<NavigatorState> _profileNavigatorKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      // Handle back button untuk nested navigator
      onWillPop: () async {
        // Try to pop dari current navigator
        switch (_currentIndex) {
          case 0:
            return !await _homeNavigatorKey.currentState!.maybePop();
          case 1:
            return !await _searchNavigatorKey.currentState!.maybePop();
          case 2:
            return !await _profileNavigatorKey.currentState!.maybePop();
        }
        return true;
      },
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: [
            // Home Navigator
            Navigator(
              key: _homeNavigatorKey,
              onGenerateRoute: (settings) {
                return MaterialPageRoute(
                  builder: (context) => HomeScreen(),
                );
              },
            ),
            // Search Navigator
            Navigator(
              key: _searchNavigatorKey,
              onGenerateRoute: (settings) {
                return MaterialPageRoute(
                  builder: (context) => SearchScreen(),
                );
              },
            ),
            // Profile Navigator
            Navigator(
              key: _profileNavigatorKey,
              onGenerateRoute: (settings) {
                return MaterialPageRoute(
                  builder: (context) => ProfileScreen(),
                );
              },
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
```

### Contoh 2: Tab Navigation

```dart
class TabNavigationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Tabs'),
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.search), text: 'Search'),
              Tab(icon: Icon(Icons.person), text: 'Profile'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Setiap tab bisa punya Navigator sendiri
            Navigator(
              onGenerateRoute: (settings) {
                return MaterialPageRoute(
                  builder: (context) => HomeTabScreen(),
                );
              },
            ),
            Navigator(
              onGenerateRoute: (settings) {
                return MaterialPageRoute(
                  builder: (context) => SearchTabScreen(),
                );
              },
            ),
            Navigator(
              onGenerateRoute: (settings) {
                return MaterialPageRoute(
                  builder: (context) => ProfileTabScreen(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
```

### Benefits Nested Navigation:

- ✅ Persistent state per section
- ✅ Independent navigation stacks
- ✅ Better UX (tidak kehilangan posisi)
- ✅ Modular architecture

### Challenges:

- ⚠️ Kompleksitas lebih tinggi
- ⚠️ Perlu handle back button manually
- ⚠️ State management lebih kompleks

---

## 🔗 Deep Linking

### Apa itu Deep Linking?

**Deep Linking** adalah kemampuan membuka aplikasi langsung ke screen tertentu menggunakan URL.

### Tipe Deep Links:

**1. App Links (Android)**

```
myapp://product/123
```

**2. Universal Links (iOS)**

```
https://myapp.com/product/123
```

**3. Custom URL Schemes**

```
myapp://home
myapp://profile/user123
```

### Contoh Implementation:

#### 1. Setup Routes untuk Deep Link

```dart
MaterialApp(
  onGenerateRoute: (settings) {
    // Parse URI
    final uri = Uri.parse(settings.name ?? '/');

    // Root route
    if (uri.pathSegments.isEmpty) {
      return MaterialPageRoute(builder: (_) => HomeScreen());
    }

    // /product/:id
    if (uri.pathSegments.length == 2 &&
        uri.pathSegments.first == 'product') {
      final productId = uri.pathSegments[1];
      return MaterialPageRoute(
        builder: (_) => ProductDetailScreen(id: productId),
      );
    }

    // /user/:userId/posts/:postId
    if (uri.pathSegments.length == 4 &&
        uri.pathSegments.first == 'user' &&
        uri.pathSegments[2] == 'posts') {
      final userId = uri.pathSegments[1];
      final postId = uri.pathSegments[3];
      return MaterialPageRoute(
        builder: (_) => PostDetailScreen(
          userId: userId,
          postId: postId,
        ),
      );
    }

    // Query parameters: /search?q=flutter&category=mobile
    if (uri.pathSegments.first == 'search') {
      final query = uri.queryParameters['q'] ?? '';
      final category = uri.queryParameters['category'];
      return MaterialPageRoute(
        builder: (_) => SearchScreen(
          query: query,
          category: category,
        ),
      );
    }

    // 404
    return MaterialPageRoute(builder: (_) => NotFoundScreen());
  },
)
```

#### 2. Handle Incoming Links (Android)

**AndroidManifest.xml:**

```xml
<activity android:name=".MainActivity">
    <!-- App Links -->
    <intent-filter android:autoVerify="true">
        <action android:name="android.intent.action.VIEW" />
        <category android:name="android.intent.category.DEFAULT" />
        <category android:name="android.intent.category.BROWSABLE" />

        <!-- URL: https://myapp.com -->
        <data android:scheme="https"
              android:host="myapp.com" />
    </intent-filter>

    <!-- Custom URL Scheme -->
    <intent-filter>
        <action android:name="android.intent.action.VIEW" />
        <category android:name="android.intent.category.DEFAULT" />
        <category android:name="android.intent.category.BROWSABLE" />

        <!-- URL: myapp://product/123 -->
        <data android:scheme="myapp" />
    </intent-filter>
</activity>
```

#### 3. Handle Incoming Links (iOS)

**Info.plist:**

```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>myapp</string>
        </array>
    </dict>
</array>
```

#### 4. Parse Deep Link in Flutter

```dart
import 'package:uni_links/uni_links.dart';
import 'dart:async';

class DeepLinkHandler {
  StreamSubscription? _sub;

  void initDeepLinks(BuildContext context) {
    // Handle initial link (app opened from link)
    _handleInitialLink(context);

    // Handle links while app is running
    _sub = linkStream.listen((String? link) {
      if (link != null) {
        _handleLink(context, link);
      }
    });
  }

  Future<void> _handleInitialLink(BuildContext context) async {
    try {
      final initialLink = await getInitialLink();
      if (initialLink != null) {
        _handleLink(context, initialLink);
      }
    } catch (e) {
      print('Failed to get initial link: $e');
    }
  }

  void _handleLink(BuildContext context, String link) {
    final uri = Uri.parse(link);

    // myapp://product/123
    if (uri.scheme == 'myapp' && uri.host == 'product') {
      final productId = uri.pathSegments.first;
      Navigator.pushNamed(
        context,
        '/product/$productId',
      );
    }

    // https://myapp.com/profile/john
    else if (uri.scheme == 'https' && uri.host == 'myapp.com') {
      if (uri.pathSegments.first == 'profile') {
        final username = uri.pathSegments[1];
        Navigator.pushNamed(
          context,
          '/profile/$username',
        );
      }
    }
  }

  void dispose() {
    _sub?.cancel();
  }
}
```

### Deep Link Patterns:

```dart
// 1. Simple path
myapp://home
→ Navigator.pushNamed(context, '/home')

// 2. Path with ID
myapp://product/123
→ Navigator.pushNamed(context, '/product/123')

// 3. Nested path
myapp://user/john/posts/456
→ Navigator.pushNamed(context, '/user/john/posts/456')

// 4. Query parameters
myapp://search?q=flutter&filter=new
→ Navigator.pushNamed(
    context,
    '/search',
    arguments: {'q': 'flutter', 'filter': 'new'},
  )
```

### Best Practices:

- ✅ Validate incoming links
- ✅ Handle invalid/expired links gracefully
- ✅ Show loading state while processing
- ✅ Support both custom schemes and HTTPS
- ✅ Test with different scenarios
- ✅ Log deep link events for debugging

---

## �🔄 Navigation Best Practices

### 1. Route Organization

```dart
// lib/routes/routes.dart
class Routes {
  static const String home = '/';
  static const String login = '/login';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      home: (context) => HomeScreen(),
      login: (context) => LoginScreen(),
      profile: (context) => ProfileScreen(),
    };
  }
}

// main.dart
MaterialApp(
  routes: Routes.getRoutes(),
  initialRoute: Routes.home,
)
```

### 2. Navigation Helper

```dart
class NavigationHelper {
  static void goToHome(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      Routes.home,
      (route) => false,
    );
  }

  static void goToLogin(BuildContext context) {
    Navigator.pushReplacementNamed(context, Routes.login);
  }

  static Future<T?> goToDetail<T>(
    BuildContext context,
    DetailArguments args,
  ) {
    return Navigator.pushNamed<T>(
      context,
      Routes.detail,
      arguments: args,
    );
  }
}
```

### 3. Error Handling

```dart
onGenerateRoute: (settings) {
  try {
    // Your routing logic
    return MaterialPageRoute(
      builder: (context) => getScreen(settings),
    );
  } catch (e) {
    // Handle error
    return MaterialPageRoute(
      builder: (context) => ErrorScreen(error: e.toString()),
    );
  }
}
```

### 4. Separation of Concerns

Pisahkan route logic dari UI:

```dart
// lib/routes/app_router.dart
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => HomeScreen());

      case '/login':
        return MaterialPageRoute(builder: (_) => LoginScreen());

      case '/profile':
        final args = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (_) => ProfileScreen(userId: args),
        );

      default:
        return MaterialPageRoute(builder: (_) => NotFoundScreen());
    }
  }
}

// main.dart
MaterialApp(
  onGenerateRoute: AppRouter.generateRoute,
)
```

### 5. Navigation Service (Singleton Pattern)

Untuk navigate tanpa BuildContext:

```dart
// lib/services/navigation_service.dart
class NavigationService {
  static final NavigationService _instance = NavigationService._internal();
  factory NavigationService() => _instance;
  NavigationService._internal();

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<dynamic> navigateTo(String routeName, {dynamic arguments}) {
    return navigatorKey.currentState!.pushNamed(
      routeName,
      arguments: arguments,
    );
  }

  void goBack() {
    return navigatorKey.currentState!.pop();
  }

  void navigateAndReplace(String routeName) {
    return navigatorKey.currentState!.pushReplacementNamed(routeName);
  }
}

// main.dart
MaterialApp(
  navigatorKey: NavigationService().navigatorKey,
  routes: {...},
)

// Usage (di mana saja tanpa context)
NavigationService().navigateTo('/profile');
```

### 6. Type-Safe Navigation with Extensions

```dart
// lib/routes/route_extensions.dart
extension NavigationExtensions on BuildContext {
  void goToHome() {
    Navigator.pushNamedAndRemoveUntil(this, '/', (route) => false);
  }

  void goToLogin() {
    Navigator.pushReplacementNamed(this, '/login');
  }

  Future<T?> goToDetail<T>(String id) {
    return Navigator.pushNamed<T>(this, '/detail/$id');
  }
}

// Usage
context.goToHome();
context.goToDetail('123');
```

### 7. Avoid Memory Leaks

```dart
// ❌ BAD: Storing context
class MyWidget extends StatefulWidget {
  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  late BuildContext _context; // ❌ Don't store context

  @override
  void initState() {
    super.initState();
    _context = context; // ❌ BAD
  }
}

// ✅ GOOD: Use context directly
class _MyWidgetState extends State<MyWidget> {
  Future<void> loadData() async {
    final data = await fetchData();

    // Check if still mounted
    if (mounted) {
      Navigator.push(
        context, // ✅ Use context directly
        MaterialPageRoute(builder: (_) => DetailScreen(data)),
      );
    }
  }
}
```

### 8. Performance: Route Transitions

```dart
// Custom page route dengan optimized transition
class FadePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  FadePageRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 300),
        );
}

// Usage
Navigator.push(context, FadePageRoute(page: DetailScreen()));
```

---

## 🎨 Common Patterns

### 1. Login Flow

```dart
// Setelah login berhasil, clear semua screens dan ke home
void onLoginSuccess(BuildContext context) {
  Navigator.pushNamedAndRemoveUntil(
    context,
    '/home',
    (route) => false, // Remove all routes
  );
}

// Logout: clear stack dan ke login
void onLogout(BuildContext context) {
  Navigator.pushNamedAndRemoveUntil(
    context,
    '/login',
    (route) => false,
  );
}
```

### 2. Onboarding Flow

```dart
class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _onFinish() {
    // Save flag bahwa onboarding sudah selesai
    // Lalu navigate ke home dan remove onboarding dari stack
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (page) {
          setState(() => _currentPage = page);
        },
        children: [
          OnboardingPage(title: 'Welcome'),
          OnboardingPage(title: 'Features'),
          OnboardingPage(title: 'Get Started'),
        ],
      ),
      bottomSheet: _currentPage == 2
          ? ElevatedButton(
              onPressed: _onFinish,
              child: Text('Get Started'),
            )
          : null,
    );
  }
}
```

### 3. Drawer Navigation

```dart
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () {
                Navigator.pop(context); // Close drawer
                // Already on home
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () {
                Navigator.pop(context); // Close drawer
                Navigator.pushNamed(context, '/settings');
              },
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Profile'),
              onTap: () {
                Navigator.pop(context); // Close drawer
                Navigator.pushNamed(context, '/profile');
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout'),
              onTap: () {
                Navigator.pop(context); // Close drawer
                _showLogoutDialog(context);
              },
            ),
          ],
        ),
      ),
      body: Center(child: Text('Home Content')),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Logout'),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            child: Text('Logout'),
          ),
        ],
      ),
    );
  }
}
```

### 4. Bottom Navigation Bar

```dart
class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    HomeScreen(),
    SearchScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
```

### 5. Modal Navigation (Bottom Sheet & Dialog)

```dart
// Bottom Sheet Navigation
void showOptionsBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    builder: (context) {
      return Container(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.share),
              title: Text('Share'),
              onTap: () {
                Navigator.pop(context);
                // Handle share
              },
            ),
            ListTile(
              leading: Icon(Icons.edit),
              title: Text('Edit'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/edit');
              },
            ),
            ListTile(
              leading: Icon(Icons.delete),
              title: Text('Delete'),
              onTap: () {
                Navigator.pop(context);
                _showDeleteConfirmation(context);
              },
            ),
          ],
        ),
      );
    },
  );
}

// Dialog Navigation
Future<bool?> _showDeleteConfirmation(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text('Delete'),
        content: Text('Are you sure you want to delete this item?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text('Delete'),
          ),
        ],
      );
    },
  );
}
```

### 6. Splash Screen → Conditional Navigation

```dart
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Simulate loading
    await Future.delayed(Duration(seconds: 2));

    // Check authentication & onboarding status
    final isLoggedIn = await checkLoginStatus();
    final hasSeenOnboarding = await checkOnboardingStatus();

    if (!mounted) return;

    // Navigate berdasarkan kondisi
    if (!hasSeenOnboarding) {
      Navigator.pushReplacementNamed(context, '/onboarding');
    } else if (!isLoggedIn) {
      Navigator.pushReplacementNamed(context, '/login');
    } else {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FlutterLogo(size: 100),
            SizedBox(height: 24),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
```

---

## ⚠️ Common Mistakes

### 1. Forgetting to Check `mounted`

```dart
// ❌ BAD
Future<void> loadData() async {
  final data = await fetchData();

  // Widget mungkin sudah di-dispose!
  setState(() {
    this.data = data;
  });
}

// ✅ GOOD
Future<void> loadData() async {
  final data = await fetchData();

  if (mounted) {
    setState(() {
      this.data = data;
    });
  }
}
```

### 2. Using Context After Async Gap Without Check

```dart
// ❌ BAD
Future<void> login() async {
  await performLogin();

  // Context mungkin sudah invalid!
  Navigator.pushNamed(context, '/home');
}

// ✅ GOOD
Future<void> login() async {
  await performLogin();

  if (!mounted) return;

  Navigator.pushNamed(context, '/home');
}
```

### 3. Memory Leak - Not Disposing Controllers

```dart
// ❌ BAD
class MyScreen extends StatefulWidget {
  @override
  _MyScreenState createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  final _controller = PageController();

  // Tidak ada dispose! Memory leak!
}

// ✅ GOOD
class _MyScreenState extends State<MyScreen> {
  final _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

### 4. Overusing pushReplacement

```dart
// ❌ BAD - User tidak bisa back
void navigateToDetail() {
  Navigator.pushReplacement( // Menghapus current screen
    context,
    MaterialPageRoute(builder: (_) => DetailScreen()),
  );
}

// ✅ GOOD - User bisa back
void navigateToDetail() {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => DetailScreen()),
  );
}

// ✅ GOOD - Gunakan pushReplacement hanya untuk login flow
void onLoginSuccess() {
  Navigator.pushReplacement( // Replace login dengan home
    context,
    MaterialPageRoute(builder: (_) => HomeScreen()),
  );
}
```

### 5. Ignoring Back Button on Critical Screens

```dart
// ❌ BAD - User bisa accidentally exit
class PaymentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Payment')),
      body: PaymentForm(),
    );
  }
}

// ✅ GOOD - Confirm before exit
class PaymentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final shouldPop = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Cancel Payment?'),
            content: Text('Are you sure you want to cancel the payment?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text('No'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text('Yes'),
              ),
            ],
          ),
        );
        return shouldPop ?? false;
      },
      child: Scaffold(
        appBar: AppBar(title: Text('Payment')),
        body: PaymentForm(),
      ),
    );
  }
}
```

### 6. Not Handling Navigation Errors

```dart
// ❌ BAD - Crash jika route tidak ada
Navigator.pushNamed(context, '/non-existent-route');

// ✅ GOOD - Handle dengan onUnknownRoute
MaterialApp(
  routes: {...},
  onUnknownRoute: (settings) {
    return MaterialPageRoute(
      builder: (context) => NotFoundScreen(),
    );
  },
)

// ✅ GOOD - Try-catch untuk dynamic navigation
try {
  await Navigator.pushNamed(context, '/some-route');
} catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Navigation failed: $e')),
  );
}
```

### 7. Circular Navigation

```dart
// ❌ BAD - Infinite loop!
class ScreenA extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ScreenB()),
          );
        },
        child: Text('Go to B'),
      ),
    );
  }
}

class ScreenB extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Di initState atau button
    Navigator.push( // ❌ Kembali ke A, lalu ke B, lalu ke A...
      context,
      MaterialPageRoute(builder: (_) => ScreenA()),
    );
    return Container();
  }
}

// ✅ GOOD - Use proper navigation flow
class ScreenB extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ElevatedButton(
        onPressed: () {
          Navigator.pop(context); // Just go back
        },
        child: Text('Go Back'),
      ),
    );
  }
}
```

### 8. Not Passing Data Correctly

```dart
// ❌ BAD - Type unsafe
Navigator.pushNamed(
  context,
  '/detail',
  arguments: 'some-id', // String? Map? Object?
);

class DetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final id = ModalRoute.of(context)!.settings.arguments; // ❌ dynamic
    return Container();
  }
}

// ✅ GOOD - Type safe dengan class
class DetailArguments {
  final String id;
  final String title;

  DetailArguments({required this.id, required this.title});
}

Navigator.pushNamed(
  context,
  '/detail',
  arguments: DetailArguments(id: '123', title: 'Product'),
);

class DetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as DetailArguments;
    return Scaffold(
      appBar: AppBar(title: Text(args.title)),
      body: Text('ID: ${args.id}'),
    );
  }
}
```

---

## 📚 Syntax Penting

### Navigator Methods:

```dart
// 1. Push - Add new screen
Navigator.push(context, route);
Navigator.pushNamed(context, '/route');

// 2. Pop - Remove current screen
Navigator.pop(context);
Navigator.pop(context, result);

// 3. PushReplacement - Replace current screen
Navigator.pushReplacement(context, route);
Navigator.pushReplacementNamed(context, '/route');

// 4. PushAndRemoveUntil - Push and remove screens until condition
Navigator.pushAndRemoveUntil(
  context,
  route,
  (route) => false, // Remove all
);

// 5. PopUntil - Pop multiple screens
Navigator.popUntil(context, ModalRoute.withName('/home'));

// 6. CanPop - Check if can pop
if (Navigator.canPop(context)) {
  Navigator.pop(context);
}

// 7. MaybePop - Pop if possible
Navigator.maybePop(context);
```

### Common Patterns:

```dart
// Login flow - Go to home and clear stack
Navigator.pushNamedAndRemoveUntil(
  context,
  '/home',
  (route) => false,
);

// Logout - Go to login and clear stack
Navigator.pushNamedAndRemoveUntil(
  context,
  '/login',
  (route) => false,
);

// Go back to specific screen
Navigator.popUntil(context, ModalRoute.withName('/home'));

// Replace current screen
Navigator.pushReplacementNamed(context, '/new-screen');
```

---

## ✅ Checklist Pembelajaran

- [ ] Memahami Navigation Stack concept
- [ ] Bisa menggunakan Navigator.push & pop
- [ ] Memahami MaterialPageRoute
- [ ] Bisa passing data via constructor
- [ ] Bisa return data dari screen
- [ ] Bisa setup named routes
- [ ] Bisa pass arguments ke named routes
- [ ] Memahami onGenerateRoute
- [ ] Bisa implement WillPopScope
- [ ] Memahami navigation best practices
- [ ] Bisa implement common navigation patterns

---

## 🚀 Next Step

Lanjut ke: **Project BMI Calculator** - Aplikasi lengkap menggunakan State Management + Navigasi!

---

**Happy Learning! 🎉**
