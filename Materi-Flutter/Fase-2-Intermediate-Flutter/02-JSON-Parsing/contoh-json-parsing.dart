// ============================================================================
// CONTOH LENGKAP JSON PARSING DI FLUTTER
// ============================================================================
// File ini berisi implementasi lengkap 3 metode JSON Parsing:
// 1. Manual Parsing (dart:convert)
// 2. json_serializable (Code Generation)
// 3. freezed (Immutable + Union Types)
// 
// Setiap baris kode dijelaskan dengan detail untuk pemahaman mendalam
// ============================================================================

import 'dart:convert'; // Library untuk jsonDecode dan jsonEncode
import 'package:flutter/material.dart';

// CATATAN PENTING UNTUK MENJALANKAN CONTOH INI:
// 
// Untuk contoh json_serializable dan freezed, Anda perlu:
// 1. Tambahkan dependencies di pubspec.yaml (lihat materi)
// 2. Run: flutter pub run build_runner build
// 3. Uncomment bagian kode yang menggunakan generated files
//
// Untuk saat ini, kita fokus ke Manual Parsing yang tidak butuh setup tambahan

// ============================================================================
// BAGIAN 1: MANUAL PARSING (BASIC)
// ============================================================================

// ----------------------------------------------------------------------------
// 1.1 SIMPLE MODEL (User)
// ----------------------------------------------------------------------------

/// Model User untuk demonstrasi manual parsing
/// Ini adalah cara paling dasar untuk parsing JSON di Flutter
class UserManual {
  // Properties class - semua final karena immutable data lebih baik
  final int id; // ID unik user
  final String name; // Nama lengkap user
  final String email; // Email user
  final int age; // Umur user (optional di JSON, tapi required di class)

  // Constructor dengan named parameters
  // 'required' berarti parameter wajib diisi saat membuat object
  UserManual({
    required this.id,
    required this.name,
    required this.email,
    required this.age,
  });

  /// Factory constructor untuk parsing JSON ke Object (Deserialization)
  /// 
  /// Factory constructor adalah special constructor yang tidak selalu
  /// return instance baru - bisa return cached instance atau throw error
  /// 
  /// Parameter: Map<String, dynamic> json
  /// - String: key dari JSON (nama field)
  /// - dynamic: value bisa tipe apapun (int, string, bool, list, map, null)
  factory UserManual.fromJson(Map<String, dynamic> json) {
    return UserManual(
      // as int = explicit casting untuk type safety
      // Jika json['id'] bukan int, akan throw error
      id: json['id'] as int,
      
      name: json['name'] as String,
      
      email: json['email'] as String,
      
      // ?? operator = null-aware operator
      // Jika json['age'] null atau tidak ada, gunakan 0 sebagai default
      age: json['age'] as int? ?? 0,
    );
  }

  /// Method untuk convert Object ke JSON (Serialization)
  /// 
  /// Return Map<String, dynamic> yang siap di-convert ke JSON string
  Map<String, dynamic> toJson() {
    return {
      'id': id, // Key 'id' di JSON akan berisi value dari property id
      'name': name,
      'email': email,
      'age': age,
    };
  }

  /// Override toString untuk print object dengan format readable
  /// Berguna untuk debugging dan logging
  @override
  String toString() {
    return 'UserManual(id: $id, name: $name, email: $email, age: $age)';
  }

  /// Method copyWith untuk membuat copy object dengan perubahan
  /// Karena object immutable (semua field final), kita butuh cara untuk
  /// "update" data dengan membuat object baru
  UserManual copyWith({
    int? id,
    String? name,
    String? email,
    int? age,
  }) {
    return UserManual(
      // Jika parameter id tidak null, pakai yang baru, kalau null pakai yang lama
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      age: age ?? this.age,
    );
  }
}

// ----------------------------------------------------------------------------
// 1.2 NESTED MODEL (Address + User with Address)
// ----------------------------------------------------------------------------

/// Model Address untuk demonstrasi nested object
/// Nested object = object di dalam object
class Address {
  final String street; // Nama jalan
  final String city; // Nama kota
  final String zipCode; // Kode pos

  Address({
    required this.street,
    required this.city,
    required this.zipCode,
  });

  /// Parsing JSON ke Address object
  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      street: json['street'] as String,
      city: json['city'] as String,
      zipCode: json['zipCode'] as String,
    );
  }

  /// Convert Address object ke JSON
  Map<String, dynamic> toJson() {
    return {
      'street': street,
      'city': city,
      'zipCode': zipCode,
    };
  }

  @override
  String toString() => 'Address(street: $street, city: $city, zipCode: $zipCode)';
}

/// Model UserWithAddress untuk demonstrasi nested object parsing
class UserWithAddress {
  final int id;
  final String name;
  final String email;
  
  // Nested object - Address di dalam User
  final Address address;

  UserWithAddress({
    required this.id,
    required this.name,
    required this.email,
    required this.address,
  });

  /// Parsing JSON dengan nested object
  factory UserWithAddress.fromJson(Map<String, dynamic> json) {
    return UserWithAddress(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      
      // Parse nested object
      // json['address'] return Map<String, dynamic>
      // Kita pass Map tersebut ke Address.fromJson()
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      
      // Convert nested object ke JSON juga
      'address': address.toJson(),
    };
  }

  @override
  String toString() {
    return 'UserWithAddress(id: $id, name: $name, email: $email, address: $address)';
  }
}

// ----------------------------------------------------------------------------
// 1.3 LIST MODEL (Post with Comments)
// ----------------------------------------------------------------------------

/// Model Comment untuk demonstrasi list of objects
class Comment {
  final int id;
  final String name; // Nama commenter
  final String email; // Email commenter
  final String body; // Isi comment

  Comment({
    required this.id,
    required this.name,
    required this.email,
    required this.body,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      body: json['body'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'body': body,
    };
  }

  @override
  String toString() => 'Comment(id: $id, name: $name)';
}

/// Model Post dengan list of comments
class Post {
  final int id;
  final String title;
  final String body;
  
  // List of String (simple list)
  final List<String> tags;
  
  // List of Objects (complex list)
  final List<Comment> comments;

  Post({
    required this.id,
    required this.title,
    required this.body,
    required this.tags,
    required this.comments,
  });

  /// Parsing JSON dengan list
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
      
      // Parse List<String>
      // 1. json['tags'] return List<dynamic>
      // 2. Cast ke List
      // 3. Map setiap element ke String
      // 4. toList() untuk convert Iterable ke List
      tags: (json['tags'] as List<dynamic>)
          .map((tag) => tag as String)
          .toList(),
      
      // Parse List<Comment>
      // 1. json['comments'] return List<dynamic>
      // 2. Cast ke List
      // 3. Map setiap element (yang berupa Map) ke Comment object
      // 4. toList() untuk convert Iterable ke List<Comment>
      comments: (json['comments'] as List<dynamic>)
          .map((commentJson) => Comment.fromJson(commentJson as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      
      // List<String> bisa langsung, tidak perlu transform
      'tags': tags,
      
      // List<Comment> perlu di-convert satu-satu ke JSON
      'comments': comments.map((comment) => comment.toJson()).toList(),
    };
  }

  @override
  String toString() {
    return 'Post(id: $id, title: $title, tags: ${tags.length}, comments: ${comments.length})';
  }
}

// ----------------------------------------------------------------------------
// 1.4 COMPLEX MODEL (Product dengan berbagai tipe data)
// ----------------------------------------------------------------------------

/// Enum untuk kategori product
enum ProductCategory {
  electronics, // Elektronik
  clothing, // Pakaian
  food, // Makanan
  books, // Buku
}

/// Helper untuk convert String <-> ProductCategory
extension ProductCategoryExtension on ProductCategory {
  // Convert enum ke string
  String toJson() {
    return toString().split('.').last; // 'ProductCategory.electronics' -> 'electronics'
  }
  
  // Convert string ke enum
  static ProductCategory fromJson(String value) {
    return ProductCategory.values.firstWhere(
      (category) => category.toJson() == value,
      orElse: () => ProductCategory.electronics, // Default value jika tidak ketemu
    );
  }
}

/// Model Product yang kompleks dengan berbagai tipe data
class Product {
  final int id;
  final String name;
  final String description;
  final double price; // Harga (double untuk decimal)
  final int stock; // Stok barang
  final bool isAvailable; // Apakah tersedia
  final ProductCategory category; // Kategori (enum)
  final DateTime createdAt; // Tanggal dibuat (DateTime)
  final List<String> images; // List gambar
  final Map<String, dynamic> metadata; // Extra data (flexible)

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.isAvailable,
    required this.category,
    required this.createdAt,
    required this.images,
    required this.metadata,
  });

  /// Parsing JSON kompleks dengan berbagai tipe data
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      
      // Parse double
      // JSON bisa return int atau double, jadi kita parse ke double
      price: (json['price'] as num).toDouble(),
      
      stock: json['stock'] as int,
      
      // Parse boolean
      isAvailable: json['isAvailable'] as bool,
      
      // Parse enum dari string
      category: ProductCategoryExtension.fromJson(json['category'] as String),
      
      // Parse DateTime dari ISO 8601 string
      // Format: "2024-01-09T10:30:00.000Z"
      createdAt: DateTime.parse(json['createdAt'] as String),
      
      // Parse List<String>
      images: (json['images'] as List<dynamic>)
          .map((image) => image as String)
          .toList(),
      
      // Metadata bisa berisi apapun, jadi kita simpan sebagai Map
      metadata: json['metadata'] as Map<String, dynamic>,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
      'isAvailable': isAvailable,
      
      // Convert enum ke string
      'category': category.toJson(),
      
      // Convert DateTime ke ISO 8601 string
      'createdAt': createdAt.toIso8601String(),
      
      'images': images,
      'metadata': metadata,
    };
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: \$$price, category: ${category.toJson()})';
  }
}

// ============================================================================
// BAGIAN 2: JSON PARSING UTILITIES & HELPERS
// ============================================================================

/// Service class untuk handle JSON parsing dengan error handling
class JsonParsingService {
  /// Parse single object dengan error handling
  /// 
  /// T adalah generic type - bisa User, Product, dll
  /// fromJsonCallback adalah function untuk parse JSON ke object
  static T? parseObject<T>(
    String jsonString,
    T Function(Map<String, dynamic>) fromJsonCallback,
  ) {
    try {
      // Decode JSON string ke Map
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      
      // Parse Map ke object menggunakan callback
      return fromJsonCallback(jsonMap);
    } catch (e) {
      // Catch semua error (format error, type error, dll)
      print('❌ Error parsing object: $e');
      return null; // Return null jika error
    }
  }

  /// Parse list of objects dengan error handling
  static List<T> parseList<T>(
    String jsonString,
    T Function(Map<String, dynamic>) fromJsonCallback,
  ) {
    try {
      // Decode JSON string ke List
      final jsonList = jsonDecode(jsonString) as List<dynamic>;
      
      // Map setiap element ke object
      return jsonList
          .map((json) => fromJsonCallback(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('❌ Error parsing list: $e');
      return []; // Return empty list jika error
    }
  }

  /// Serialize object ke JSON string
  static String? serializeObject(Map<String, dynamic> Function() toJsonCallback) {
    try {
      final jsonMap = toJsonCallback();
      return jsonEncode(jsonMap);
    } catch (e) {
      print('❌ Error serializing object: $e');
      return null;
    }
  }

  /// Serialize list of objects ke JSON string
  static String? serializeList(List<Map<String, dynamic>> Function() toJsonCallback) {
    try {
      final jsonList = toJsonCallback();
      return jsonEncode(jsonList);
    } catch (e) {
      print('❌ Error serializing list: $e');
      return null;
    }
  }

  /// Validate JSON string
  static bool isValidJson(String jsonString) {
    try {
      jsonDecode(jsonString);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Pretty print JSON (formatted dengan indentation)
  static String? prettyPrintJson(Map<String, dynamic> json) {
    try {
      // JsonEncoder.withIndent() untuk pretty print
      const encoder = JsonEncoder.withIndent('  '); // 2 spaces indent
      return encoder.convert(json);
    } catch (e) {
      print('❌ Error pretty printing: $e');
      return null;
    }
  }
}

// ============================================================================
// BAGIAN 3: FLUTTER UI - DEMO JSON PARSING
// ============================================================================

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JSON Parsing Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const JsonParsingDemo(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class JsonParsingDemo extends StatefulWidget {
  const JsonParsingDemo({super.key});

  @override
  State<JsonParsingDemo> createState() => _JsonParsingDemoState();
}

class _JsonParsingDemoState extends State<JsonParsingDemo> {
  // State variables untuk menyimpan hasil parsing
  String _output = 'Tekan tombol untuk melihat hasil parsing';
  bool _isLoading = false;

  // ============================================================
  // Demo Methods untuk setiap tipe parsing
  // ============================================================

  /// Demo 1: Simple User Parsing
  void _demoSimpleUserParsing() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    // Simulate async operation (seperti fetch dari API)
    Future.delayed(const Duration(milliseconds: 500), () {
      // JSON string yang akan di-parse (biasanya dari API)
      const jsonString = '''
      {
        "id": 1,
        "name": "John Doe",
        "email": "john@example.com",
        "age": 25
      }
      ''';

      // Parse JSON string ke Map
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;

      // Parse Map ke User object
      final user = UserManual.fromJson(jsonMap);

      // Serialize User object kembali ke JSON
      final jsonOutput = jsonEncode(user.toJson());

      // Pretty print JSON
      final prettyJson = JsonParsingService.prettyPrintJson(user.toJson());

      setState(() {
        _output = '''
📝 DEMO 1: Simple User Parsing

🔹 Original JSON:
$jsonString

🔹 Parsed Object:
$user

🔹 Serialized Back:
$prettyJson

✅ Success: JSON ↔ Object conversion working!
        ''';
        _isLoading = false;
      });
    });
  }

  /// Demo 2: Nested Object Parsing
  void _demoNestedObjectParsing() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      // JSON dengan nested object
      const jsonString = '''
      {
        "id": 1,
        "name": "Jane Smith",
        "email": "jane@example.com",
        "address": {
          "street": "123 Main St",
          "city": "New York",
          "zipCode": "10001"
        }
      }
      ''';

      // Parse JSON
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      final user = UserWithAddress.fromJson(jsonMap);

      // Pretty print
      final prettyJson = JsonParsingService.prettyPrintJson(user.toJson());

      setState(() {
        _output = '''
📝 DEMO 2: Nested Object Parsing

🔹 Original JSON:
$jsonString

🔹 Parsed Object:
$user

🔹 Access Nested Data:
- User Name: ${user.name}
- City: ${user.address.city}
- Zip Code: ${user.address.zipCode}

🔹 Serialized Back:
$prettyJson

✅ Success: Nested object parsing working!
        ''';
        _isLoading = false;
      });
    });
  }

  /// Demo 3: List Parsing
  void _demoListParsing() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      // JSON dengan list of objects
      const jsonString = '''
      {
        "id": 1,
        "title": "Flutter Tutorial",
        "body": "Learn Flutter JSON parsing",
        "tags": ["flutter", "json", "tutorial"],
        "comments": [
          {
            "id": 1,
            "name": "Alice",
            "email": "alice@example.com",
            "body": "Great tutorial!"
          },
          {
            "id": 2,
            "name": "Bob",
            "email": "bob@example.com",
            "body": "Very helpful, thanks!"
          }
        ]
      }
      ''';

      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      final post = Post.fromJson(jsonMap);

      final prettyJson = JsonParsingService.prettyPrintJson(post.toJson());

      setState(() {
        _output = '''
📝 DEMO 3: List Parsing

🔹 Original JSON:
$jsonString

🔹 Parsed Object:
$post

🔹 List Details:
- Tags (${post.tags.length}): ${post.tags.join(', ')}
- Comments (${post.comments.length}):
${post.comments.map((c) => '  • ${c.name}: ${c.body}').join('\n')}

🔹 Serialized Back:
$prettyJson

✅ Success: List parsing working!
        ''';
        _isLoading = false;
      });
    });
  }

  /// Demo 4: Complex Object Parsing
  void _demoComplexParsing() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      // JSON kompleks dengan berbagai tipe data
      const jsonString = '''
      {
        "id": 101,
        "name": "iPhone 15 Pro",
        "description": "Latest flagship smartphone",
        "price": 999.99,
        "stock": 50,
        "isAvailable": true,
        "category": "electronics",
        "createdAt": "2024-01-09T10:30:00.000Z",
        "images": [
          "https://example.com/img1.jpg",
          "https://example.com/img2.jpg"
        ],
        "metadata": {
          "brand": "Apple",
          "warranty": "1 year",
          "color": "Titanium"
        }
      }
      ''';

      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      final product = Product.fromJson(jsonMap);

      final prettyJson = JsonParsingService.prettyPrintJson(product.toJson());

      setState(() {
        _output = '''
📝 DEMO 4: Complex Object Parsing

🔹 Original JSON:
$jsonString

🔹 Parsed Object:
$product

🔹 Detailed Info:
- Name: ${product.name}
- Price: \$${product.price}
- Stock: ${product.stock} units
- Available: ${product.isAvailable ? 'Yes' : 'No'}
- Category: ${product.category.toJson()}
- Created: ${product.createdAt.toString()}
- Images: ${product.images.length} photos
- Metadata: ${product.metadata.keys.join(', ')}

🔹 Serialized Back:
$prettyJson

✅ Success: Complex parsing with enum, DateTime, and Map!
        ''';
        _isLoading = false;
      });
    });
  }

  /// Demo 5: List of Users Parsing
  void _demoListOfUsers() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      // JSON array of users
      const jsonString = '''
      [
        {
          "id": 1,
          "name": "John Doe",
          "email": "john@example.com",
          "age": 25
        },
        {
          "id": 2,
          "name": "Jane Smith",
          "email": "jane@example.com",
          "age": 30
        },
        {
          "id": 3,
          "name": "Bob Johnson",
          "email": "bob@example.com",
          "age": 28
        }
      ]
      ''';

      // Parse list of users
      final users = JsonParsingService.parseList<UserManual>(
        jsonString,
        (json) => UserManual.fromJson(json),
      );

      // Serialize back
      final serialized = JsonParsingService.serializeList(
        () => users.map((user) => user.toJson()).toList(),
      );

      setState(() {
        _output = '''
📝 DEMO 5: List of Users Parsing

🔹 Original JSON:
$jsonString

🔹 Parsed Users (${users.length}):
${users.map((u) => '• ${u.name} (${u.age} years) - ${u.email}').join('\n')}

🔹 Serialized Back:
$serialized

✅ Success: List of objects parsed!
        ''';
        _isLoading = false;
      });
    });
  }

  /// Demo 6: Error Handling
  void _demoErrorHandling() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      // Invalid JSON - missing closing brace
      const invalidJson = '''
      {
        "id": 1,
        "name": "John"
      ''';

      // JSON dengan missing required field
      const incompleteJson = '''
      {
        "id": 1,
        "name": "John"
      }
      ''';

      // Try parse invalid JSON
      final result1 = JsonParsingService.isValidJson(invalidJson);

      // Try parse incomplete JSON (will get error on age)
      UserManual? user;
      String error = '';
      try {
        final jsonMap = jsonDecode(incompleteJson) as Map<String, dynamic>;
        user = UserManual.fromJson(jsonMap);
      } catch (e) {
        error = e.toString();
      }

      setState(() {
        _output = '''
📝 DEMO 6: Error Handling

🔹 Test 1: Invalid JSON (missing brace)
Input: $invalidJson
Valid? ${result1 ? '✅ Yes' : '❌ No'}

🔹 Test 2: Incomplete JSON (missing age field)
Input: $incompleteJson
Result: ${user != null ? '✅ Parsed with default age: ${user.age}' : '❌ Error: $error'}

💡 Best Practice:
1. Always validate JSON before parsing
2. Use try-catch for error handling
3. Provide default values for optional fields
4. Log errors for debugging
        ''';
        _isLoading = false;
      });
    });
  }

  /// Demo 7: copyWith Example
  void _demoCopyWith() {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      // Create original user
      final user = UserManual(
        id: 1,
        name: 'John Doe',
        email: 'john@example.com',
        age: 25,
      );

      // Update only name using copyWith
      final updatedUser = user.copyWith(name: 'Jane Doe');

      // Update multiple fields
      final fullyUpdatedUser = user.copyWith(
        name: 'Bob Smith',
        email: 'bob@example.com',
        age: 30,
      );

      setState(() {
        _output = '''
📝 DEMO 7: copyWith for Immutable Objects

🔹 Original User:
$user

🔹 Update Name Only:
$updatedUser

Notice:
- Name changed: John Doe → Jane Doe
- Other fields unchanged (id, email, age)

🔹 Update Multiple Fields:
$fullyUpdatedUser

Notice:
- All fields changed except id
- Original object NOT modified (immutable)

💡 Why copyWith?
- Objects are immutable (all fields final)
- Can't do: user.name = "Jane" ❌
- Must create new object with changes
- copyWith makes this easy and clean
        ''';
        _isLoading = false;
      });
    });
  }

  // ============================================================
  // Build UI
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JSON Parsing Demo'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Buttons untuk demo
          Expanded(
            flex: 2,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildDemoButton(
                    'Simple User',
                    Icons.person,
                    Colors.blue,
                    _demoSimpleUserParsing,
                  ),
                  _buildDemoButton(
                    'Nested Object',
                    Icons.layers,
                    Colors.green,
                    _demoNestedObjectParsing,
                  ),
                  _buildDemoButton(
                    'List Parsing',
                    Icons.list,
                    Colors.orange,
                    _demoListParsing,
                  ),
                  _buildDemoButton(
                    'Complex Object',
                    Icons.phone_android,
                    Colors.purple,
                    _demoComplexParsing,
                  ),
                  _buildDemoButton(
                    'List of Users',
                    Icons.group,
                    Colors.teal,
                    _demoListOfUsers,
                  ),
                  _buildDemoButton(
                    'Error Handling',
                    Icons.error_outline,
                    Colors.red,
                    _demoErrorHandling,
                  ),
                  _buildDemoButton(
                    'copyWith Demo',
                    Icons.copy,
                    Colors.indigo,
                    _demoCopyWith,
                  ),
                ],
              ),
            ),
          ),

          const Divider(height: 1),

          // Output area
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

  /// Helper method untuk build demo button
  Widget _buildDemoButton(
    String label,
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) {
    return ElevatedButton.icon(
      onPressed: _isLoading ? null : onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}

// ============================================================================
// RANGKUMAN PEMBELAJARAN
// ============================================================================
// 
// ✅ KONSEP YANG SUDAH DIPELAJARI:
// 1. Manual JSON parsing dengan jsonDecode/jsonEncode
// 2. Factory constructor untuk fromJson
// 3. Method toJson untuk serialization
// 4. Parsing nested objects
// 5. Parsing list of strings dan list of objects
// 6. Handling berbagai tipe data (int, String, double, bool, DateTime, enum)
// 7. Null safety dengan nullable types dan default values
// 8. copyWith pattern untuk immutable objects
// 9. Error handling saat parsing
// 10. Pretty print JSON untuk debugging
// 
// ✅ PATTERN YANG HARUS DIINGAT:
// 1. Factory constructor: factory ClassName.fromJson(Map<String, dynamic> json)
// 2. Serialization method: Map<String, dynamic> toJson()
// 3. Cast dengan as: json['field'] as Type
// 4. Null-aware operator: json['field'] as Type? ?? defaultValue
// 5. List parsing: (json['list'] as List).map((item) => Type.fromJson(item)).toList()
// 6. Nested parsing: NestedType.fromJson(json['nested'] as Map<String, dynamic>)
// 7. DateTime: DateTime.parse(json['date']) & dateTime.toIso8601String()
// 8. Enum: custom extension untuk fromJson/toJson
// 
// ✅ BEST PRACTICES:
// 1. Gunakan factory constructor untuk fromJson
// 2. Semua field sebaiknya final (immutable)
// 3. Gunakan required untuk mandatory fields
// 4. Sediakan default value untuk optional fields
// 5. Always use try-catch untuk parsing
// 6. Validate JSON sebelum parsing
// 7. Override toString() untuk debugging
// 8. Implement copyWith untuk immutable updates
// 9. Gunakan explicit casting (as) untuk type safety
// 10. Pisahkan model ke file tersendiri
// 
// ✅ COMMON ERRORS & SOLUTIONS:
// 1. type 'X' is not a subtype of type 'Y' → Gunakan explicit casting
// 2. Null check operator used on null value → Gunakan nullable atau default
// 3. FormatException → Validate JSON format dulu
// 4. Missing key → Provide default value atau make nullable
// 
// ✅ NEXT STEPS:
// 1. Setup json_serializable untuk auto code generation
// 2. Explore freezed untuk immutable classes dengan union types
// 3. Integrate dengan HTTP requests (fetch & parse)
// 4. Implement repository pattern
// 5. Add unit tests untuk parsing methods
// 
// ============================================================================

// ============================================================================
// BONUS: TEMPLATE UNTUK MODEL BARU
// ============================================================================
/*

/// Template untuk membuat model baru dengan manual parsing
class ModelName {
  // 1. Declare properties (gunakan final)
  final int id;
  final String name;
  
  // 2. Constructor dengan named parameters
  ModelName({
    required this.id,
    required this.name,
  });
  
  // 3. Factory constructor fromJson
  factory ModelName.fromJson(Map<String, dynamic> json) {
    return ModelName(
      id: json['id'] as int,
      name: json['name'] as String,
    );
  }
  
  // 4. Method toJson
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
  
  // 5. Override toString (optional tapi recommended)
  @override
  String toString() => 'ModelName(id: $id, name: $name)';
  
  // 6. copyWith method (optional untuk immutable updates)
  ModelName copyWith({
    int? id,
    String? name,
  }) {
    return ModelName(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }
}

*/
// ============================================================================
