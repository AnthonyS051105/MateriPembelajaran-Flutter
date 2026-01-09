# JSON Parsing (json_serializable & freezed)

## 📚 Pengenalan JSON Parsing di Flutter

### Apa itu JSON?

**JSON (JavaScript Object Notation)** adalah format data standar yang digunakan untuk pertukaran data antara client (aplikasi kita) dan server. JSON menggunakan struktur key-value yang mirip dengan Map di Dart.

Contoh JSON:

```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john@example.com",
  "age": 25,
  "isActive": true
}
```

### Apa itu JSON Parsing?

**JSON Parsing** adalah proses mengkonversi:

- **JSON → Dart Object** (Deserialization): Saat kita terima data dari API
- **Dart Object → JSON** (Serialization): Saat kita kirim data ke API

### Permisalan Sederhana

Bayangkan JSON seperti **resep makanan** yang ditulis di kertas:

1. **Parsing (JSON → Object)**: Kamu baca resep dari kertas, lalu masak jadi makanan sungguhan yang bisa dimakan
2. **Serialization (Object → JSON)**: Kamu punya makanan, lalu tulis resepnya di kertas agar orang lain bisa bikin yang sama

Di programming:

- **JSON** = resep di kertas (format text yang bisa dikirim lewat internet)
- **Dart Object** = makanan sungguhan (data yang bisa kita pakai di aplikasi)

---

## 🔧 Cara Parsing JSON di Flutter

Ada 3 pendekatan utama:

| Metode                | Kompleksitas | Cocok Untuk                    | Keunggulan                            | Kekurangan                             |
| --------------------- | ------------ | ------------------------------ | ------------------------------------- | -------------------------------------- |
| **Manual Parsing**    | Mudah        | Belajar, data simple           | Tidak butuh package tambahan          | Rawan error, banyak boilerplate        |
| **json_serializable** | Sedang       | Production, data kompleks      | Type-safe, auto-generated             | Perlu build_runner                     |
| **freezed**           | Advanced     | Production, butuh immutability | Immutable, copyWith, pattern matching | Perlu 2 package, learning curve tinggi |

---

## 📖 Metode 1: Manual Parsing (Dasar)

### Konsep Dasar

Manual parsing menggunakan `jsonDecode()` dan `jsonEncode()` dari package `dart:convert`.

### Syntax Penting

```dart
import 'dart:convert';

// JSON String ke Map
String jsonString = '{"name": "John", "age": 25}';
Map<String, dynamic> jsonMap = jsonDecode(jsonString);
print(jsonMap['name']); // John

// Map ke JSON String
Map<String, dynamic> data = {'name': 'John', 'age': 25};
String json = jsonEncode(data);
print(json); // {"name":"John","age":25}
```

### Contoh Lengkap

```dart
class User {
  final int id;
  final String name;
  final String email;

  User({required this.id, required this.name, required this.email});

  // Factory constructor untuk parsing JSON ke Object
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
    );
  }

  // Method untuk convert Object ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
    };
  }
}

// Usage
String jsonString = '{"id": 1, "name": "John", "email": "john@example.com"}';
Map<String, dynamic> jsonMap = jsonDecode(jsonString);
User user = User.fromJson(jsonMap);

// Sebaliknya
String json = jsonEncode(user.toJson());
```

### ✅ Kelebihan Manual Parsing

- Tidak butuh package eksternal
- Simple untuk data sederhana
- Full control atas parsing logic

### ❌ Kekurangan Manual Parsing

- Banyak boilerplate code (repetitive)
- Rawan typo pada key name
- Tidak type-safe (bisa runtime error)
- Susah maintain untuk model kompleks

---

## 📦 Metode 2: json_serializable (Recommended)

### Apa itu json_serializable?

**json_serializable** adalah package code generator yang otomatis membuat `fromJson()` dan `toJson()` untuk kita. Kita cukup tulis model class dengan annotation, lalu package ini generate code-nya.

### Instalasi

Tambahkan di `pubspec.yaml`:

```yaml
dependencies:
  json_annotation: ^4.8.1

dev_dependencies:
  build_runner: ^2.4.6
  json_serializable: ^6.7.1
```

Lalu jalankan:

```bash
flutter pub get
```

### Cara Kerja

1. **Tulis model class** dengan annotation `@JsonSerializable()`
2. **Jalankan build_runner** untuk generate code
3. **Import generated file** dan gunakan

### Syntax & Annotation Penting

#### 1. Basic Setup

```dart
import 'package:json_annotation/json_annotation.dart';

// WAJIB: import generated file (part)
// Nama file: nama_class.g.dart
part 'user.g.dart';

// Annotation untuk class
@JsonSerializable()
class User {
  final int id;
  final String name;

  User({required this.id, required this.name});

  // Factory constructor (WAJIB pakai nama _$UserFromJson)
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  // Method toJson (WAJIB pakai nama _$UserToJson)
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
```

#### 2. Generate Code

Jalankan command ini untuk generate code:

```bash
# One-time build
flutter pub run build_runner build

# Watch mode (auto-generate saat file berubah)
flutter pub run build_runner watch

# Delete old generated files and build
flutter pub run build_runner build --delete-conflicting-outputs
```

#### 3. Field dengan Nama Berbeda (@JsonKey)

Jika nama field di JSON berbeda dengan property di Dart:

```dart
@JsonSerializable()
class User {
  final int id;

  // JSON key: 'user_name', Dart property: 'userName'
  @JsonKey(name: 'user_name')
  final String userName;

  // JSON key: 'email_address', Dart property: 'email'
  @JsonKey(name: 'email_address')
  final String email;

  User({required this.id, required this.userName, required this.email});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
```

#### 4. Field dengan Default Value

```dart
@JsonSerializable()
class User {
  final int id;

  // Jika JSON tidak punya field 'role', gunakan 'user' sebagai default
  @JsonKey(defaultValue: 'user')
  final String role;

  // Jika JSON tidak punya field 'isActive', gunakan true
  @JsonKey(defaultValue: true)
  final bool isActive;

  User({required this.id, required this.role, required this.isActive});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
```

#### 5. Field Nullable

```dart
@JsonSerializable()
class User {
  final int id;

  // Field nullable (bisa null)
  final String? middleName;
  final int? age;

  User({required this.id, this.middleName, this.age});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
```

#### 6. Ignore Field (Tidak Di-serialize)

```dart
@JsonSerializable()
class User {
  final int id;
  final String name;

  // Field ini tidak akan di-serialize/deserialize
  @JsonKey(ignore: true)
  final String temporaryToken;

  User({required this.id, required this.name, required this.temporaryToken});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
```

#### 7. Nested Objects (Object di dalam Object)

```dart
@JsonSerializable()
class Address {
  final String street;
  final String city;

  Address({required this.street, required this.city});

  factory Address.fromJson(Map<String, dynamic> json) => _$AddressFromJson(json);
  Map<String, dynamic> toJson() => _$AddressToJson(this);
}

@JsonSerializable()
class User {
  final int id;
  final String name;

  // Nested object
  final Address address;

  User({required this.id, required this.name, required this.address});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
```

JSON-nya:

```json
{
  "id": 1,
  "name": "John",
  "address": {
    "street": "Main St",
    "city": "New York"
  }
}
```

#### 8. List of Objects

```dart
@JsonSerializable()
class Post {
  final int id;
  final String title;

  // List of String
  final List<String> tags;

  // List of custom objects
  final List<Comment> comments;

  Post({required this.id, required this.title, required this.tags, required this.comments});

  factory Post.fromJson(Map<String, dynamic> json) => _$PostFromJson(json);
  Map<String, dynamic> toJson() => _$PostToJson(this);
}

@JsonSerializable()
class Comment {
  final int id;
  final String text;

  Comment({required this.id, required this.text});

  factory Comment.fromJson(Map<String, dynamic> json) => _$CommentFromJson(json);
  Map<String, dynamic> toJson() => _$CommentToJson(this);
}
```

#### 9. DateTime Handling

```dart
@JsonSerializable()
class User {
  final int id;

  // DateTime otomatis di-parse dari ISO 8601 string
  final DateTime createdAt;

  // Custom format DateTime
  @JsonKey(fromJson: _dateTimeFromTimestamp, toJson: _dateTimeToTimestamp)
  final DateTime updatedAt;

  User({required this.id, required this.createdAt, required this.updatedAt});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);

  // Helper methods untuk custom DateTime parsing
  static DateTime _dateTimeFromTimestamp(int timestamp) {
    return DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
  }

  static int _dateTimeToTimestamp(DateTime dateTime) {
    return dateTime.millisecondsSinceEpoch ~/ 1000;
  }
}
```

#### 10. Enum Handling

```dart
// Enum definition
enum UserRole { admin, user, guest }

@JsonSerializable()
class User {
  final int id;

  // Enum otomatis di-convert string <-> enum
  final UserRole role;

  User({required this.id, required this.role});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
```

JSON:

```json
{
  "id": 1,
  "role": "admin"
}
```

#### 11. Custom Converters

Untuk parsing yang lebih kompleks, buat custom converter:

```dart
// Converter class
class TimestampConverter implements JsonConverter<DateTime, int> {
  const TimestampConverter();

  @override
  DateTime fromJson(int timestamp) {
    return DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
  }

  @override
  int toJson(DateTime dateTime) {
    return dateTime.millisecondsSinceEpoch ~/ 1000;
  }
}

// Usage
@JsonSerializable()
class User {
  final int id;

  @TimestampConverter()
  final DateTime createdAt;

  User({required this.id, required this.createdAt});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
```

---

## 🧊 Metode 3: freezed (Advanced)

### Apa itu freezed?

**freezed** adalah package code generator yang membuat:

- **Immutable classes** (data tidak bisa diubah setelah dibuat)
- **copyWith()** method (untuk membuat copy dengan beberapa field berubah)
- **Pattern matching** (switch case yang type-safe)
- **JSON serialization** (integrasi dengan json_serializable)
- **Union types** (satu class bisa punya multiple states)

### Kapan Pakai freezed?

- ✅ Aplikasi production yang butuh state management kompleks
- ✅ Butuh immutability (data tidak berubah)
- ✅ Butuh copyWith untuk state updates
- ✅ Butuh union types (contoh: Loading, Success, Error states)

### Instalasi

```yaml
dependencies:
  freezed_annotation: ^2.4.1
  json_annotation: ^4.8.1

dev_dependencies:
  build_runner: ^2.4.6
  freezed: ^2.4.5
  json_serializable: ^6.7.1
```

### Syntax Dasar freezed

```dart
import 'package:freezed_annotation/freezed_annotation.dart';

// WAJIB: import generated files
part 'user.freezed.dart';
part 'user.g.dart';

// Annotation untuk class
@freezed
class User with _$User {
  // Factory constructor dengan parameter
  const factory User({
    required int id,
    required String name,
    required String email,
  }) = _User;

  // JSON serialization
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
```

### Fitur-Fitur freezed

#### 1. Immutability & copyWith

```dart
@freezed
class User with _$User {
  const factory User({
    required int id,
    required String name,
    required String email,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

// Usage
User user = User(id: 1, name: 'John', email: 'john@example.com');

// Immutable: tidak bisa user.name = 'Jane'
// Tapi bisa buat copy dengan perubahan
User updatedUser = user.copyWith(name: 'Jane');
// updatedUser.id = 1, updatedUser.name = 'Jane', email tetap sama
```

#### 2. Default Values

```dart
@freezed
class User with _$User {
  const factory User({
    required int id,
    required String name,
    @Default('user') String role,  // Default value
    @Default(true) bool isActive,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
```

#### 3. Nullable Fields

```dart
@freezed
class User with _$User {
  const factory User({
    required int id,
    required String name,
    String? middleName,  // Nullable
    int? age,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
```

#### 4. Union Types (Multiple States)

Ini fitur paling powerful dari freezed - satu class bisa punya multiple variants:

```dart
@freezed
class ApiResponse with _$ApiResponse {
  // State: Loading
  const factory ApiResponse.loading() = _Loading;

  // State: Success dengan data
  const factory ApiResponse.success(List<User> data) = _Success;

  // State: Error dengan message
  const factory ApiResponse.error(String message) = _Error;
}

// Usage
ApiResponse response = ApiResponse.loading();

// Pattern matching untuk handle different states
response.when(
  loading: () => print('Loading...'),
  success: (data) => print('Got ${data.length} users'),
  error: (message) => print('Error: $message'),
);

// Or use map
response.map(
  loading: (_) => CircularProgressIndicator(),
  success: (state) => ListView.builder(...),
  error: (state) => Text(state.message),
);
```

#### 5. Custom Methods (Late Constructor)

```dart
@freezed
class User with _$User {
  // Private constructor (untuk custom methods)
  const User._();

  const factory User({
    required int id,
    required String firstName,
    required String lastName,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  // Custom getter
  String get fullName => '$firstName $lastName';

  // Custom method
  bool isAdmin() => id == 1;
}

// Usage
User user = User(id: 1, firstName: 'John', lastName: 'Doe');
print(user.fullName); // John Doe
print(user.isAdmin()); // true
```

#### 6. JSON Key Annotations

```dart
@freezed
class User with _$User {
  const factory User({
    required int id,
    @JsonKey(name: 'user_name') required String userName,
    @JsonKey(name: 'email_address') required String email,
    @JsonKey(ignore: true) @Default('') String tempToken,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
```

---

## 📊 Perbandingan Ketiga Metode

| Aspek              | Manual             | json_serializable | freezed             |
| ------------------ | ------------------ | ----------------- | ------------------- |
| Boilerplate Code   | Banyak             | Minimal           | Minimal             |
| Type Safety        | ❌ Low             | ✅ High           | ✅ Very High        |
| Immutability       | ❌ Manual          | ❌ Manual         | ✅ Built-in         |
| copyWith()         | ❌ Manual          | ❌ Manual         | ✅ Auto-generated   |
| Union Types        | ❌ Tidak ada       | ❌ Tidak ada      | ✅ Ada              |
| Setup Kompleksitas | Mudah              | Sedang            | Sedang-Tinggi       |
| Performance        | Cepat              | Cepat             | Cepat               |
| Maintenance        | Sulit              | Mudah             | Sangat Mudah        |
| Learning Curve     | Rendah             | Sedang            | Tinggi              |
| Cocok untuk        | Belajar, prototype | Production        | Production, Complex |

---

## 🎯 Best Practices

### 1. Struktur Folder untuk Models

```
lib/
  models/
    user.dart
    user.g.dart          # Generated by json_serializable
    user.freezed.dart    # Generated by freezed
    post.dart
    post.g.dart
    comment.dart
    comment.g.dart
```

### 2. Naming Convention

```dart
// ✅ Good
class User { ... }              // PascalCase untuk class
final String userName;          // camelCase untuk properties
@JsonKey(name: 'user_name')     // snake_case untuk JSON keys

// ❌ Bad
class user { ... }
final String UserName;
@JsonKey(name: 'UserName')
```

### 3. Error Handling pada Parsing

```dart
// ✅ Good: dengan try-catch
User? parseUser(String jsonString) {
  try {
    final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
    return User.fromJson(jsonMap);
  } catch (e) {
    print('Error parsing user: $e');
    return null;
  }
}

// ❌ Bad: tanpa error handling
User parseUser(String jsonString) {
  return User.fromJson(jsonDecode(jsonString));
  // Bisa crash jika JSON invalid
}
```

### 4. Validate Data sebelum Parsing

```dart
factory User.fromJson(Map<String, dynamic> json) {
  // Validate required fields
  if (json['id'] == null || json['name'] == null) {
    throw ArgumentError('Missing required fields');
  }

  return User(
    id: json['id'] as int,
    name: json['name'] as String,
    email: json['email'] as String? ?? 'no-email@example.com',
  );
}
```

### 5. Gunakan Const Constructor (freezed)

```dart
// ✅ Good
@freezed
class User with _$User {
  const factory User({...}) = _User;  // const factory
}

// Benefit: bisa pakai const di UI
const user = User(id: 1, name: 'John');
```

---

## 🧪 Tools untuk Testing JSON

### 1. Online JSON Validators

- **JSONLint**: https://jsonlint.com/
- **JSON Formatter**: https://jsonformatter.org/

### 2. Generate Dart Model dari JSON

- **Quicktype**: https://app.quicktype.io/
- **JSON to Dart**: https://javiercbk.github.io/json_to_dart/

### 3. VS Code Extensions

- **Paste JSON as Code**: Generate model dari JSON di clipboard
- **JSON to Dart Model**: Convert JSON ke Dart class

---

## 🔥 Common Issues & Solutions

### 1. Build Runner Error

**Problem**: `Conflicting outputs considered`

**Solution**:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 2. Missing Generated File

**Problem**: Import error `user.g.dart` tidak ditemukan

**Solution**:

1. Pastikan sudah run `build_runner build`
2. Pastikan ada `part 'user.g.dart';` di file
3. Restart IDE/Editor

### 3. Type Error saat Parsing

**Problem**: `type 'int' is not a subtype of type 'String'`

**Solution**: Gunakan explicit casting:

```dart
// ❌ Bad
final String id = json['id'];

// ✅ Good
final String id = json['id'].toString();
// atau
final int id = json['id'] as int;
```

### 4. Null Safety Issues

**Problem**: `Null check operator used on a null value`

**Solution**: Gunakan nullable atau default value:

```dart
// Option 1: Nullable
final String? name = json['name'] as String?;

// Option 2: Default value
final String name = json['name'] as String? ?? 'Unknown';
```

---

## 📋 Cheat Sheet

### Manual Parsing

```dart
class User {
  final int id;
  final String name;

  User({required this.id, required this.name});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
```

### json_serializable

```dart
import 'package:json_annotation/json_annotation.dart';
part 'user.g.dart';

@JsonSerializable()
class User {
  final int id;
  final String name;

  User({required this.id, required this.name});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}

// Run: flutter pub run build_runner build
```

### freezed

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  const factory User({
    required int id,
    required String name,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

// Run: flutter pub run build_runner build
```

---

## 🎓 Rangkuman

### Kapan Pakai Apa?

1. **Manual Parsing**

   - ✅ Belajar konsep dasar JSON
   - ✅ Prototype cepat
   - ✅ Data sangat sederhana (1-3 fields)
   - ❌ Tidak untuk production

2. **json_serializable**

   - ✅ Production apps
   - ✅ Model dengan banyak fields
   - ✅ Nested objects
   - ✅ Perlu type safety
   - ❌ Tidak butuh immutability/union types

3. **freezed**
   - ✅ Production apps yang kompleks
   - ✅ Butuh immutability
   - ✅ Butuh copyWith
   - ✅ Butuh union types (Loading/Success/Error)
   - ✅ State management dengan Riverpod/Bloc
   - ❌ Overkill untuk apps sederhana

### Key Takeaways

1. ✅ **Selalu gunakan type-safe parsing** (json_serializable atau freezed)
2. ✅ **Jangan hardcode JSON keys** - mudah typo
3. ✅ **Handle null dengan baik** - gunakan nullable atau default values
4. ✅ **Pisahkan model ke file tersendiri** - jangan campur dengan UI
5. ✅ **Test parsing dengan berbagai JSON samples** - edge cases penting
6. ✅ **Gunakan build_runner watch** saat development untuk auto-generate
7. ✅ **Document complex models** - bantu developer lain memahami struktur

---

## 🚀 Langkah Selanjutnya

Setelah menguasai JSON Parsing:

1. **State Management**: Provider, Riverpod, atau Bloc untuk manage parsed data
2. **Repository Pattern**: Abstraction layer antara data source dan UI
3. **Error Handling**: Handle berbagai jenis parsing errors dengan graceful
4. **Caching**: Simpan parsed data di local storage
5. **Testing**: Unit test untuk fromJson/toJson methods

---

**📖 Lihat file `contoh-json-parsing.dart` untuk implementasi lengkap semua metode!**
