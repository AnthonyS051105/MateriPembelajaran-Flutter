# Local Storage (shared_preferences & hive)

## 📚 Pengenalan Local Storage

### Apa itu Local Storage?

**Local Storage** adalah cara menyimpan data secara persisten di perangkat user (lokal), sehingga data tetap ada meskipun aplikasi ditutup atau device direstart.

### Mengapa Butuh Local Storage?

Tanpa local storage, semua data di aplikasi akan hilang saat aplikasi ditutup. Dengan local storage, kita bisa:

- 💾 **Simpan preferences** user (tema, bahasa, settings)
- 🔐 **Simpan auth token** untuk auto-login
- 📝 **Cache data** dari API (offline mode)
- ✅ **Simpan todo list** atau notes
- 🎮 **Simpan game progress**
- 📊 **Simpan data kompleks** (object, list, map)

### Permisalan Sederhana

Bayangkan aplikasi seperti **buku catatan**:

**Tanpa Local Storage:**

- Setiap kali buka aplikasi = buku baru (kosong)
- Tulis catatan, tutup buku = catatan hilang
- Harus tulis ulang setiap kali

**Dengan Local Storage:**

- Buka aplikasi = buka buku yang sama
- Catatan kemarin masih ada
- Bisa tambah catatan baru
- Tutup buku, buka lagi = semua catatan masih ada

---

## 🔧 Pilihan Local Storage di Flutter

| Library                | Tipe Data          | Kompleksitas | Speed        | Size Limit | Use Case                       |
| ---------------------- | ------------------ | ------------ | ------------ | ---------- | ------------------------------ |
| **shared_preferences** | Simple (key-value) | Sangat Mudah | Cepat        | Small      | Settings, preferences, tokens  |
| **Hive**               | Complex (objects)  | Mudah        | Sangat Cepat | Medium     | Objects, lists, cache          |
| **SQLite** (sqflite)   | Relational DB      | Kompleks     | Sedang       | Large      | Structured data, relationships |
| **ObjectBox**          | NoSQL DB           | Sedang       | Sangat Cepat | Large      | High performance apps          |
| **Isar**               | NoSQL DB           | Sedang       | Sangat Cepat | Large      | Modern, like Hive but better   |

**Fokus Materi Ini:**

- **shared_preferences** (Simple key-value storage)
- **Hive** (Fast NoSQL database)

---

## 📦 SHARED PREFERENCES (Simple Storage)

### Apa itu SharedPreferences?

**SharedPreferences** adalah storage sederhana berbasis key-value pair, seperti Map atau Dictionary. Cocok untuk data kecil dan simple seperti settings atau preferences.

### Instalasi

Tambahkan di `pubspec.yaml`:

```yaml
dependencies:
  shared_preferences: ^2.2.2
```

Jalankan:

```bash
flutter pub get
```

---

## 📖 Konsep Penting SharedPreferences

### 1. Key-Value Storage

Data disimpan dalam bentuk pasangan key (String) dan value (tipe data tertentu).

```dart
// Struktur internal (conceptual)
{
  'username': 'john_doe',        // String
  'age': 25,                     // int
  'isDarkMode': true,            // bool
  'price': 99.99,                // double
  'tags': ['flutter', 'dart'],   // List<String>
}
```

### 2. Supported Data Types

SharedPreferences hanya support tipe data simple:

- ✅ `int` - Integer numbers
- ✅ `double` - Decimal numbers
- ✅ `bool` - Boolean (true/false)
- ✅ `String` - Text
- ✅ `List<String>` - List of strings
- ❌ `Object` - Custom objects (harus convert ke JSON string dulu)
- ❌ `List<int>`, `List<Object>` - Tidak support langsung

### 3. Async Operations

Semua operations adalah asynchronous (Future).

```dart
// Get instance (singleton)
final prefs = await SharedPreferences.getInstance();

// Set values
await prefs.setString('username', 'john');
await prefs.setInt('age', 25);
await prefs.setBool('isDarkMode', true);

// Get values
String? username = prefs.getString('username');
int? age = prefs.getInt('age');
bool? isDarkMode = prefs.getBool('isDarkMode');

// Default values jika key tidak ada
String username = prefs.getString('username') ?? 'Guest';
int age = prefs.getInt('age') ?? 0;
```

### 4. Null Safety

Semua getter methods return nullable type. Gunakan null-aware operators:

```dart
// Return null jika key tidak ada
String? username = prefs.getString('username');

// Dengan default value
String username = prefs.getString('username') ?? 'Guest';

// Check if key exists
bool hasUsername = prefs.containsKey('username');
```

---

## 💻 Syntax Penting SharedPreferences

### 1. Get Instance

```dart
import 'package:shared_preferences/shared_preferences.dart';

// Get singleton instance
final SharedPreferences prefs = await SharedPreferences.getInstance();
```

### 2. Save Data (Set)

```dart
// Save String
await prefs.setString('username', 'john_doe');

// Save int
await prefs.setInt('age', 25);
await prefs.setInt('score', 1000);

// Save double
await prefs.setDouble('price', 99.99);

// Save bool
await prefs.setBool('isDarkMode', true);
await prefs.setBool('isLoggedIn', false);

// Save List<String>
await prefs.setStringList('tags', ['flutter', 'dart', 'mobile']);
```

### 3. Read Data (Get)

```dart
// Get String
String? username = prefs.getString('username');
String username = prefs.getString('username') ?? 'Guest'; // with default

// Get int
int? age = prefs.getInt('age');
int age = prefs.getInt('age') ?? 0;

// Get double
double? price = prefs.getDouble('price');
double price = prefs.getDouble('price') ?? 0.0;

// Get bool
bool? isDarkMode = prefs.getBool('isDarkMode');
bool isDarkMode = prefs.getBool('isDarkMode') ?? false;

// Get List<String>
List<String>? tags = prefs.getStringList('tags');
List<String> tags = prefs.getStringList('tags') ?? [];
```

### 4. Check Key Existence

```dart
// Check if key exists
if (prefs.containsKey('username')) {
  print('Username exists');
}

// Get all keys
Set<String> keys = prefs.getKeys();
print('All keys: $keys');
```

### 5. Remove Data

```dart
// Remove single key
await prefs.remove('username');

// Remove multiple keys
await prefs.remove('age');
await prefs.remove('score');

// Clear all data
await prefs.clear(); // ⚠️ Be careful! Deletes everything
```

### 6. Reload Data

```dart
// Reload from disk (refresh data)
await prefs.reload();
```

### 7. Save Complex Objects (via JSON)

SharedPreferences tidak support object langsung, tapi bisa via JSON:

```dart
import 'dart:convert';

// Save object as JSON string
class User {
  String name;
  int age;
  User(this.name, this.age);

  Map<String, dynamic> toJson() => {'name': name, 'age': age};
  factory User.fromJson(Map<String, dynamic> json) =>
    User(json['name'], json['age']);
}

// Save
User user = User('John', 25);
String userJson = jsonEncode(user.toJson());
await prefs.setString('user', userJson);

// Load
String? userJson = prefs.getString('user');
if (userJson != null) {
  Map<String, dynamic> userMap = jsonDecode(userJson);
  User user = User.fromJson(userMap);
}
```

---

## 🗄️ HIVE (Fast NoSQL Database)

### Apa itu Hive?

**Hive** adalah lightweight dan blazing fast key-value database yang ditulis pure Dart. Hive lebih powerful dari SharedPreferences dan bisa menyimpan objects kompleks.

### Keunggulan Hive

✅ **Sangat Cepat** - Lebih cepat dari SQLite
✅ **Type Safe** - Dengan code generation (TypeAdapter)
✅ **Support Objects** - Bisa simpan custom objects langsung
✅ **Cross Platform** - Mobile, Web, Desktop
✅ **Lazy Loading** - Hanya load data yang dibutuhkan
✅ **Encryption** - Built-in encryption support
✅ **No Native Dependencies** - Pure Dart

### Instalasi

```yaml
dependencies:
  hive: ^2.2.3
  hive_flutter: ^1.1.0

dev_dependencies:
  hive_generator: ^2.0.1
  build_runner: ^2.4.6
```

Jalankan:

```bash
flutter pub get
```

---

## 📖 Konsep Penting Hive

### 1. Box

**Box** seperti table di database atau collection. Satu box untuk satu jenis data.

```dart
// Open boxes
Box settingsBox = await Hive.openBox('settings');
Box usersBox = await Hive.openBox('users');
Box todosBox = await Hive.openBox('todos');
```

### 2. Key-Value Storage

Seperti Map, tapi persistent.

```dart
// Save
box.put('username', 'john');
box.put('age', 25);

// Get
String username = box.get('username');
int age = box.get('age', defaultValue: 0);
```

### 3. Type Adapter (untuk Custom Objects)

Untuk simpan custom objects, butuh TypeAdapter.

```dart
@HiveType(typeId: 0)
class Person extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  int age;

  Person(this.name, this.age);
}

// Register adapter
Hive.registerAdapter(PersonAdapter());

// Save object
box.put('person', Person('John', 25));

// Get object
Person person = box.get('person');
```

### 4. Auto-Increment Keys

Hive bisa auto-generate keys (index-based).

```dart
// Add without key (auto-increment)
int key1 = await box.add('First item');   // key = 0
int key2 = await box.add('Second item');  // key = 1
int key3 = await box.add('Third item');   // key = 2

// Get by key
String item = box.get(0); // 'First item'
```

---

## 💻 Syntax Penting Hive

### 1. Initialization

```dart
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  // Initialize Hive
  await Hive.initFlutter();

  // Register adapters if any
  Hive.registerAdapter(PersonAdapter());

  runApp(MyApp());
}
```

### 2. Open & Close Box

```dart
// Open box
Box box = await Hive.openBox('myBox');

// Open box with type
Box<Person> personBox = await Hive.openBox<Person>('persons');

// Close box
await box.close();

// Close all boxes
await Hive.close();

// Delete box from disk
await Hive.deleteBoxFromDisk('myBox');
```

### 3. CRUD Operations

```dart
// CREATE / UPDATE (put)
await box.put('key', 'value');
await box.put('age', 25);
await box.put('user', {'name': 'John', 'age': 25});

// CREATE with auto key (add)
int key = await box.add('value'); // Returns auto-generated key

// READ (get)
String? value = box.get('key');
String value = box.get('key', defaultValue: 'default');

// READ all values
List values = box.values.toList();

// READ all keys
List keys = box.keys.toList();

// UPDATE (put with existing key)
await box.put('key', 'newValue');

// DELETE (delete)
await box.delete('key');

// DELETE all
await box.clear();
```

### 4. Bulk Operations

```dart
// Put multiple
await box.putAll({
  'name': 'John',
  'age': 25,
  'email': 'john@example.com',
});

// Delete multiple
await box.deleteAll(['name', 'age']);
```

### 5. Check Existence

```dart
// Check if key exists
bool exists = box.containsKey('username');

// Get box length
int length = box.length;

// Check if empty
bool isEmpty = box.isEmpty;
bool isNotEmpty = box.isNotEmpty;
```

### 6. Listen to Changes (Stream)

```dart
// Listen to box changes
box.watch().listen((BoxEvent event) {
  print('Key: ${event.key}, Value: ${event.value}');
});

// Listen to specific key
box.watch(key: 'username').listen((BoxEvent event) {
  print('Username changed to: ${event.value}');
});
```

### 7. TypeAdapter untuk Custom Objects

```dart
import 'package:hive/hive.dart';

part 'person.g.dart'; // Generated file

@HiveType(typeId: 0) // Unique ID untuk setiap class
class Person extends HiveObject {
  @HiveField(0) // Field ID (unique per class)
  late String name;

  @HiveField(1)
  late int age;

  @HiveField(2)
  late String? email;

  Person({required this.name, required this.age, this.email});
}

// Generate TypeAdapter:
// flutter pub run build_runner build
```

### 8. Lazy Box (untuk Data Besar)

```dart
// Open lazy box (load on demand)
LazyBox lazyBox = await Hive.openLazyBox('lazyBox');

// Get (async untuk lazy box)
String? value = await lazyBox.get('key');

// Put (sama seperti box biasa)
await lazyBox.put('key', 'value');
```

### 9. Encrypted Box (untuk Data Sensitif)

```dart
import 'package:hive/hive.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

// Generate encryption key
final secureStorage = FlutterSecureStorage();
var encryptionKey = await secureStorage.read(key: 'key');
if (encryptionKey == null) {
  final key = Hive.generateSecureKey();
  await secureStorage.write(
    key: 'key',
    value: base64UrlEncode(key),
  );
}
final key = base64Url.decode(encryptionKey!);

// Open encrypted box
Box encryptedBox = await Hive.openBox(
  'secureBox',
  encryptionCipher: HiveAesCipher(key),
);
```

---

## 📊 Perbandingan SharedPreferences vs Hive

| Aspek            | SharedPreferences     | Hive                         |
| ---------------- | --------------------- | ---------------------------- |
| Complexity       | Sangat Mudah          | Mudah                        |
| Performance      | Cepat                 | Sangat Cepat (10x faster)    |
| Data Types       | Primitives only       | Any type (with adapter)      |
| Max Size         | ~10 KB (recommended)  | ~100 MB (recommended)        |
| Objects Support  | ❌ (via JSON)         | ✅ Native                    |
| Type Safety      | ⚠️ Runtime            | ✅ Compile-time              |
| Queries          | ❌ No                 | ⚠️ Limited                   |
| Encryption       | ❌ No                 | ✅ Yes                       |
| Platform Support | ✅ All                | ✅ All                       |
| Learning Curve   | Sangat Rendah         | Rendah                       |
| Use Case         | Settings, preferences | Objects, cache, complex data |

---

## 🎯 Kapan Pakai Apa?

### Gunakan SharedPreferences jika:

- ✅ Data simple (settings, flags, tokens)
- ✅ Data kecil (<10 KB)
- ✅ Tidak butuh objects kompleks
- ✅ Quick setup tanpa boilerplate
- ✅ Key-value pairs sederhana

**Contoh Use Cases:**

- Theme mode (light/dark)
- Language preference
- Auth token
- User preferences
- First launch flag
- Simple settings

### Gunakan Hive jika:

- ✅ Data kompleks (objects, lists)
- ✅ Data lebih besar (>10 KB)
- ✅ Butuh performance tinggi
- ✅ Butuh type safety
- ✅ Butuh encryption
- ✅ Perlu listen changes (reactive)

**Contoh Use Cases:**

- Todo list app
- Notes app
- Shopping cart
- Cache API responses
- User profiles
- Game data
- Offline mode data

---

## 🏗️ Best Practices

### 1. Singleton Pattern untuk SharedPreferences

```dart
class PreferencesService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get instance {
    if (_prefs == null) {
      throw Exception('Call init() first');
    }
    return _prefs!;
  }
}

// Usage:
await PreferencesService.init();
PreferencesService.instance.setString('key', 'value');
```

### 2. Constants untuk Keys

```dart
class PrefsKeys {
  static const String username = 'username';
  static const String isDarkMode = 'is_dark_mode';
  static const String language = 'language';
  static const String authToken = 'auth_token';
}

// Usage:
prefs.setString(PrefsKeys.username, 'john');
String? username = prefs.getString(PrefsKeys.username);
```

### 3. Extension Methods untuk Convenience

```dart
extension PrefsExtension on SharedPreferences {
  // Save user session
  Future<void> saveUserSession(String token, String userId) async {
    await setString('token', token);
    await setString('userId', userId);
    await setBool('isLoggedIn', true);
  }

  // Clear user session
  Future<void> clearUserSession() async {
    await remove('token');
    await remove('userId');
    await setBool('isLoggedIn', false);
  }

  // Check if logged in
  bool get isLoggedIn => getBool('isLoggedIn') ?? false;
}
```

### 4. Wrapper Class untuk Hive Box

```dart
class HiveService {
  static const String settingsBox = 'settings';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(settingsBox);
  }

  static Box get settings => Hive.box(settingsBox);

  // Helper methods
  static Future<void> saveSetting(String key, dynamic value) async {
    await settings.put(key, value);
  }

  static T? getSetting<T>(String key, {T? defaultValue}) {
    return settings.get(key, defaultValue: defaultValue) as T?;
  }
}
```

### 5. Error Handling

```dart
// SharedPreferences
Future<bool> saveUsername(String username) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    return await prefs.setString('username', username);
  } catch (e) {
    print('Error saving username: $e');
    return false;
  }
}

// Hive
Future<void> saveUser(User user) async {
  try {
    final box = Hive.box('users');
    await box.put('currentUser', user);
  } catch (e) {
    print('Error saving user: $e');
    rethrow;
  }
}
```

### 6. Migration Strategy

```dart
// Ketika struktur data berubah
class PreferencesMigration {
  static Future<void> migrateIfNeeded() async {
    final prefs = await SharedPreferences.getInstance();
    final version = prefs.getInt('prefs_version') ?? 0;

    if (version < 1) {
      // Migration v0 -> v1
      final oldKey = prefs.getString('old_key');
      if (oldKey != null) {
        await prefs.setString('new_key', oldKey);
        await prefs.remove('old_key');
      }
      await prefs.setInt('prefs_version', 1);
    }
  }
}
```

---

## 🧪 Testing Local Storage

### Testing SharedPreferences

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Save and load username', () async {
    // Setup mock
    SharedPreferences.setMockInitialValues({});

    // Get instance
    final prefs = await SharedPreferences.getInstance();

    // Test save
    await prefs.setString('username', 'john');

    // Test load
    final username = prefs.getString('username');
    expect(username, 'john');
  });
}
```

### Testing Hive

```dart
import 'package:hive_test/hive_test.dart';

void main() {
  setUp(() async {
    await setUpTestHive();
  });

  tearDown(() async {
    await tearDownTestHive();
  });

  test('Save and load person', () async {
    final box = await Hive.openBox('test');

    await box.put('person', {'name': 'John', 'age': 25});

    final person = box.get('person');
    expect(person['name'], 'John');
    expect(person['age'], 25);
  });
}
```

---

## 💡 Common Use Cases

### 1. Theme Mode Persistence

```dart
class ThemeService {
  static const String _key = 'theme_mode';

  static Future<void> saveThemeMode(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, isDark);
  }

  static Future<bool> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false; // Default: light mode
  }
}
```

### 2. User Authentication State

```dart
class AuthService {
  static Future<void> login(String token, String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
    await prefs.setString('user_id', userId);
    await prefs.setBool('is_logged_in', true);
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('user_id');
    await prefs.setBool('is_logged_in', false);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('is_logged_in') ?? false;
  }

  static Future<String?> getAuthToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }
}
```

### 3. API Response Caching dengan Hive

```dart
class CacheService {
  static Box get cache => Hive.box('api_cache');

  static Future<void> cacheResponse(String key, dynamic data) async {
    await cache.put(key, {
      'data': data,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
  }

  static dynamic getCachedResponse(String key, {Duration maxAge = const Duration(hours: 1)}) {
    final cached = cache.get(key);
    if (cached == null) return null;

    final timestamp = cached['timestamp'] as int;
    final age = DateTime.now().millisecondsSinceEpoch - timestamp;

    if (age > maxAge.inMilliseconds) {
      // Cache expired
      return null;
    }

    return cached['data'];
  }

  static Future<void> clearCache() async {
    await cache.clear();
  }
}
```

---

## 📚 Cheat Sheet

### SharedPreferences Quick Reference

```dart
// Init
final prefs = await SharedPreferences.getInstance();

// Save
await prefs.setString('key', 'value');
await prefs.setInt('key', 123);
await prefs.setDouble('key', 45.67);
await prefs.setBool('key', true);
await prefs.setStringList('key', ['a', 'b']);

// Load
String? value = prefs.getString('key');
int value = prefs.getInt('key') ?? 0;
double value = prefs.getDouble('key') ?? 0.0;
bool value = prefs.getBool('key') ?? false;
List<String> value = prefs.getStringList('key') ?? [];

// Check & Remove
bool exists = prefs.containsKey('key');
await prefs.remove('key');
await prefs.clear();
```

### Hive Quick Reference

```dart
// Init
await Hive.initFlutter();
Box box = await Hive.openBox('myBox');

// Save
await box.put('key', 'value');
await box.put('age', 25);
await box.put('user', {'name': 'John'});
int key = await box.add('value'); // Auto key

// Load
dynamic value = box.get('key');
String value = box.get('key', defaultValue: 'default');
List allValues = box.values.toList();
List allKeys = box.keys.toList();

// Check & Remove
bool exists = box.containsKey('key');
await box.delete('key');
await box.clear();

// Close
await box.close();
await Hive.close();
```

---

## 🎓 Rangkuman

### Key Takeaways:

1. ✅ **SharedPreferences** untuk data simple (settings, preferences)
2. ✅ **Hive** untuk data kompleks (objects, cache, lists)
3. ✅ Gunakan const untuk keys (avoid typos)
4. ✅ Handle null dengan default values
5. ✅ Error handling untuk I/O operations
6. ✅ Initialize di main() atau splash screen
7. ✅ Test dengan mock/test packages
8. ✅ Gunakan encryption untuk data sensitif
9. ✅ Clear cache/storage saat logout
10. ✅ Consider migration strategy untuk schema changes

### Decision Tree:

```
Butuh simpan data lokal?
├─ Data < 10 KB & simple types?
│  └─ YES → SharedPreferences
└─ NO → Butuh objects/complex data?
   ├─ YES → Hive
   └─ NO → Butuh relational queries?
      └─ YES → SQLite (sqflite)
```

---

## 🚀 Langkah Selanjutnya

Setelah menguasai Local Storage:

1. **Combine dengan State Management** - Sync local storage dengan Provider/Riverpod
2. **Offline-First Architecture** - Cache API responses dengan Hive
3. **Data Encryption** - Secure sensitive data
4. **Migration Strategies** - Handle schema changes
5. **Advanced Hive** - Custom adapters, lazy boxes, compaction

---

**📖 Lihat file `contoh-local-storage.dart` untuk implementasi lengkap SharedPreferences & Hive!**
