# State Management Intermediate (Provider & Riverpod)

## 📚 Pengenalan State Management

### Apa itu State?

**State** adalah data/informasi yang bisa berubah selama aplikasi berjalan dan mempengaruhi tampilan UI. Contoh state:

- Counter value (0, 1, 2, ...)
- Loading status (loading, success, error)
- List data dari API
- User login status
- Theme mode (light/dark)
- Form input values

### Apa itu State Management?

**State Management** adalah cara/teknik untuk mengelola state dalam aplikasi, terutama ketika state perlu:

- **Dibagi** antar banyak widget (shared state)
- **Diakses** dari berbagai tempat
- **Diupdate** dan otomatis refresh UI
- **Persist** (disimpan) selama app lifecycle

### Permisalan Sederhana

Bayangkan aplikasi seperti **restoran**:

1. **setState (Dasar)**

   - Seperti **kasir** yang simpan nota di mejanya sendiri
   - Hanya dia yang bisa lihat dan update nota itu
   - Jika pelayan butuh info, kasir harus kasih tahu manual

2. **Provider/Riverpod (Intermediate)**
   - Seperti **sistem POS** yang terpusat
   - Kasir, pelayan, dapur semua bisa lihat pesanan yang sama
   - Satu orang update pesanan, semua langsung tahu
   - Lebih terorganisir dan scalable

---

## 🔄 Mengapa Butuh State Management?

### Problem dengan setState

Ketika aplikasi sederhana, `setState()` cukup. Tapi saat aplikasi kompleks:

❌ **Problem 1: Prop Drilling**

```dart
// Widget Tree: A → B → C → D
// D butuh data dari A, tapi harus lewat B dan C dulu

Widget A() {
  int counter = 0;
  return B(counter: counter); // Pass ke B
}

Widget B(int counter) {
  return C(counter: counter); // Pass ke C (B tidak pakai counter)
}

Widget C(int counter) {
  return D(counter: counter); // Pass ke D (C tidak pakai counter)
}

Widget D(int counter) {
  return Text('$counter'); // Baru pakai di sini
}
```

❌ **Problem 2: Rebuild Tidak Efisien**

- `setState()` rebuild seluruh widget tree
- Widget yang tidak perlu update ikut rebuild
- Aplikasi jadi lambat

❌ **Problem 3: Logic Tercampur dengan UI**

- Business logic ada di widget
- Sulit untuk test
- Code tidak reusable

✅ **Solution: State Management**

- State terpusat dan bisa diakses dari mana saja
- Hanya widget yang butuh data yang rebuild
- Logic terpisah dari UI
- Mudah untuk test dan maintain

---

## 🎯 Pilihan State Management di Flutter

| Library      | Kompleksitas | Learning Curve | Populer | Cocok Untuk                |
| ------------ | ------------ | -------------- | ------- | -------------------------- |
| **setState** | Sangat Mudah | Rendah         | ✅✅✅  | Belajar, UI sederhana      |
| **Provider** | Mudah        | Sedang         | ✅✅✅  | Production, apps medium    |
| **Riverpod** | Sedang       | Sedang-Tinggi  | ✅✅    | Production, apps kompleks  |
| **Bloc**     | Kompleks     | Tinggi         | ✅✅    | Large apps, strict pattern |
| **GetX**     | Mudah        | Rendah         | ✅      | Rapid development          |
| **Redux**    | Kompleks     | Sangat Tinggi  | ❌      | Background JS/React        |

**Rekomendasi Kami**: Mulai dengan **Provider**, lalu upgrade ke **Riverpod** untuk apps kompleks.

---

## 📦 PROVIDER (Recommended untuk Mulai)

### Apa itu Provider?

**Provider** adalah state management official yang direkomendasi oleh Flutter team. Provider adalah wrapper di atas `InheritedWidget` yang lebih mudah digunakan.

### Instalasi

Tambahkan di `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1
```

Lalu jalankan:

```bash
flutter pub get
```

---

## 📖 Konsep Penting Provider

### 1. ChangeNotifier

`ChangeNotifier` adalah class yang bisa memberitahu listeners ketika ada perubahan.

```dart
import 'package:flutter/foundation.dart';

class CounterNotifier extends ChangeNotifier {
  int _count = 0;

  int get count => _count;

  void increment() {
    _count++;
    notifyListeners(); // Beritahu semua listeners bahwa ada perubahan
  }

  void decrement() {
    _count--;
    notifyListeners();
  }
}
```

**Key Points:**

- Extend `ChangeNotifier`
- Private variable dengan getter (encapsulation)
- `notifyListeners()` untuk trigger rebuild
- Semua business logic ada di sini

### 2. ChangeNotifierProvider

Widget untuk "provide" (menyediakan) state ke widget tree.

```dart
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CounterNotifier(),
      child: MyApp(),
    ),
  );
}
```

**Key Points:**

- Wrap di root atau parent widget
- `create` callback untuk inisialisasi notifier
- Semua child widget bisa akses state ini

### 3. Consumer

Widget untuk "consume" (menggunakan) state dan rebuild saat ada perubahan.

```dart
Consumer<CounterNotifier>(
  builder: (context, notifier, child) {
    return Text('Count: ${notifier.count}');
  },
)
```

**Key Points:**

- `builder` dipanggil setiap kali `notifyListeners()` dipanggil
- Parameter `notifier` berisi state
- Parameter `child` untuk optimization (widget yang tidak rebuild)

### 4. Provider.of

Cara lain untuk akses state, lebih simple tapi rebuild seluruh widget.

```dart
final notifier = Provider.of<CounterNotifier>(context);
Text('Count: ${notifier.count}');
```

### 5. context.watch vs context.read

```dart
// watch() - Rebuild saat state berubah
final count = context.watch<CounterNotifier>().count;

// read() - Tidak rebuild, hanya untuk call method
context.read<CounterNotifier>().increment();
```

**Kapan pakai apa?**

- `watch()` → Di build method untuk tampilkan data
- `read()` → Di event handler (onPressed, onChanged, dll)

---

## 🔥 Jenis-Jenis Provider

### 1. ChangeNotifierProvider

Untuk class yang extend `ChangeNotifier`.

```dart
ChangeNotifierProvider(
  create: (context) => CounterNotifier(),
  child: MyApp(),
)
```

### 2. Provider (Simple Provider)

Untuk value yang tidak berubah atau simple object.

```dart
Provider<String>(
  create: (context) => 'Hello World',
  child: MyApp(),
)
```

### 3. FutureProvider

Untuk data async (Future).

```dart
FutureProvider<User>(
  create: (context) => fetchUser(),
  initialData: User.empty(),
  child: MyApp(),
)
```

### 4. StreamProvider

Untuk data stream.

```dart
StreamProvider<int>(
  create: (context) => counterStream(),
  initialData: 0,
  child: MyApp(),
)
```

### 5. MultiProvider

Untuk provide multiple providers sekaligus.

```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (context) => CounterNotifier()),
    ChangeNotifierProvider(create: (context) => ThemeNotifier()),
    ChangeNotifierProvider(create: (context) => AuthNotifier()),
  ],
  child: MyApp(),
)
```

---

## 💎 RIVERPOD (Improved Provider)

### Apa itu Riverpod?

**Riverpod** adalah rewrite Provider yang lebih powerful dan modern. Dibuat oleh creator Provider yang sama (Remi Rousselet).

### Mengapa Riverpod?

✅ **Kelebihan dibanding Provider:**

1. **Tidak butuh BuildContext** - bisa akses state dari mana saja
2. **Compile-time safety** - error detection lebih baik
3. **Testable** - sangat mudah untuk unit test
4. **No Provider nesting** - tidak perlu wrap berlapis-lapis
5. **Better performance** - optimization lebih baik
6. **Select optimization** - bisa pilih property spesifik untuk watch

### Instalasi

```yaml
dependencies:
  flutter_riverpod: ^2.4.9
```

---

## 📖 Konsep Penting Riverpod

### 1. Provider Types di Riverpod

#### a. Provider (Read-Only)

Untuk data yang tidak berubah.

```dart
final helloWorldProvider = Provider<String>((ref) {
  return 'Hello World';
});
```

#### b. StateProvider (Simple State)

Untuk state sederhana yang bisa berubah.

```dart
final counterProvider = StateProvider<int>((ref) {
  return 0; // Initial value
});

// Usage:
// Read: ref.watch(counterProvider)
// Write: ref.read(counterProvider.notifier).state = 10;
```

#### c. StateNotifierProvider (Complex State)

Untuk state kompleks dengan logic (seperti ChangeNotifier).

```dart
// 1. Buat StateNotifier class
class CounterNotifier extends StateNotifier<int> {
  CounterNotifier() : super(0); // Initial state = 0

  void increment() => state++;
  void decrement() => state--;
}

// 2. Buat provider
final counterProvider = StateNotifierProvider<CounterNotifier, int>((ref) {
  return CounterNotifier();
});
```

#### d. FutureProvider (Async Data)

Untuk data async dari API.

```dart
final userProvider = FutureProvider<User>((ref) async {
  return await fetchUser();
});

// Usage: AsyncValue (loading, data, error)
```

#### e. StreamProvider (Stream Data)

Untuk data stream (real-time).

```dart
final messagesProvider = StreamProvider<List<Message>>((ref) {
  return messageStream();
});
```

### 2. Ref Object

`ref` adalah object untuk interact dengan providers.

```dart
// ref.watch() - Subscribe ke provider (rebuild saat berubah)
final count = ref.watch(counterProvider);

// ref.read() - Baca sekali tanpa subscribe (tidak rebuild)
final count = ref.read(counterProvider);

// ref.listen() - Listen perubahan tanpa rebuild
ref.listen(counterProvider, (previous, next) {
  print('Changed from $previous to $next');
});
```

### 3. ConsumerWidget

Replacement untuk StatelessWidget yang bisa akses ref.

```dart
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);
    return Text('$count');
  }
}
```

### 4. ConsumerStatefulWidget

Replacement untuk StatefulWidget yang bisa akses ref.

```dart
class MyWidget extends ConsumerStatefulWidget {
  @override
  ConsumerState<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends ConsumerState<MyWidget> {
  @override
  Widget build(BuildContext context) {
    final count = ref.watch(counterProvider);
    return Text('$count');
  }
}
```

### 5. Consumer Widget (Alternative)

Untuk akses ref di StatelessWidget biasa.

```dart
Consumer(
  builder: (context, ref, child) {
    final count = ref.watch(counterProvider);
    return Text('$count');
  },
)
```

---

## 🔥 Fitur Advanced Riverpod

### 1. Family Modifier (Parameter Provider)

Provider yang menerima parameter.

```dart
final userProvider = FutureProvider.family<User, int>((ref, userId) async {
  return await fetchUser(userId);
});

// Usage:
ref.watch(userProvider(123)); // userId = 123
```

### 2. AutoDispose Modifier

Provider yang otomatis dispose saat tidak digunakan.

```dart
final counterProvider = StateProvider.autoDispose<int>((ref) {
  return 0;
});

// Kombinasi dengan family
final userProvider = FutureProvider.autoDispose.family<User, int>(
  (ref, userId) async {
    return await fetchUser(userId);
  },
);
```

### 3. Select Optimization

Watch property spesifik, tidak seluruh state.

```dart
// Hanya rebuild jika name berubah
final name = ref.watch(userProvider.select((user) => user.name));

// Tidak rebuild jika property lain (age, email) berubah
```

### 4. Combining Providers

Provider bisa depend on provider lain.

```dart
final configProvider = Provider<Config>((ref) {
  return Config();
});

final apiServiceProvider = Provider<ApiService>((ref) {
  final config = ref.watch(configProvider);
  return ApiService(config);
});
```

### 5. AsyncValue Handling

Handle loading, data, error dengan mudah.

```dart
final userProvider = FutureProvider<User>((ref) async {
  return await fetchUser();
});

// Usage:
final asyncUser = ref.watch(userProvider);

asyncUser.when(
  loading: () => CircularProgressIndicator(),
  data: (user) => Text(user.name),
  error: (error, stack) => Text('Error: $error'),
);

// Or use pattern matching
asyncUser.maybeWhen(
  data: (user) => Text(user.name),
  orElse: () => Text('Loading...'),
);
```

---

## 📊 Perbandingan Provider vs Riverpod

| Aspek               | Provider               | Riverpod                     |
| ------------------- | ---------------------- | ---------------------------- |
| Butuh BuildContext  | ✅ Ya                  | ❌ Tidak                     |
| Compile Safety      | ⚠️ Runtime error       | ✅ Compile-time error        |
| Testing             | ⚠️ Agak sulit          | ✅ Sangat mudah              |
| Provider Nesting    | ⚠️ Perlu wrap berlapis | ✅ Flat, tidak perlu nesting |
| Performance         | ✅ Baik                | ✅ Lebih baik                |
| Select Optimization | ⚠️ Manual              | ✅ Built-in                  |
| Learning Curve      | ✅ Mudah               | ⚠️ Sedang                    |
| Documentation       | ✅ Lengkap             | ✅ Sangat lengkap            |
| Community Support   | ✅✅✅ Sangat besar    | ✅✅ Besar & growing         |
| Cocok untuk         | Apps medium, belajar   | Apps kompleks, production    |

---

## 🎯 Kapan Pakai Apa?

### Gunakan setState jika:

- ✅ State hanya dibutuhkan 1 widget
- ✅ State tidak kompleks (1-2 variables)
- ✅ Belajar Flutter dasar
- ❌ State perlu dibagi ke banyak widget
- ❌ Business logic kompleks

### Gunakan Provider jika:

- ✅ Baru belajar state management
- ✅ Apps medium complexity
- ✅ Team sudah familiar dengan pattern
- ✅ Migrasi dari setState
- ❌ Apps sangat kompleks dengan banyak state
- ❌ Butuh testability tinggi

### Gunakan Riverpod jika:

- ✅ Production apps yang kompleks
- ✅ Butuh testability tinggi
- ✅ Team sudah familiar dengan Provider
- ✅ Performance critical
- ✅ Butuh fitur advanced (family, select, dll)
- ❌ Baru belajar Flutter (terlalu kompleks)
- ❌ Apps sangat sederhana (overkill)

---

## 🏗️ Struktur Folder untuk State Management

### Provider/Riverpod Apps:

```
lib/
  models/
    user.dart
    product.dart
  providers/              # atau notifiers/
    auth_provider.dart
    cart_provider.dart
    products_provider.dart
  screens/
    home_screen.dart
    cart_screen.dart
  widgets/
    product_card.dart
  services/
    api_service.dart
  main.dart
```

---

## 💡 Best Practices

### 1. Separate Business Logic dari UI

❌ **Bad:**

```dart
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        // Business logic di UI
        final response = await http.get(Uri.parse('...'));
        final data = jsonDecode(response.body);
        // Process data...
      },
      child: Text('Fetch'),
    );
  }
}
```

✅ **Good:**

```dart
// Provider/Notifier
class ProductsNotifier extends ChangeNotifier {
  Future<void> fetchProducts() async {
    // Business logic di notifier
    final response = await http.get(Uri.parse('...'));
    final data = jsonDecode(response.body);
    // Process data...
    notifyListeners();
  }
}

// UI
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        context.read<ProductsNotifier>().fetchProducts();
      },
      child: Text('Fetch'),
    );
  }
}
```

### 2. Gunakan Private Variables dengan Getter

✅ **Good:**

```dart
class CounterNotifier extends ChangeNotifier {
  int _count = 0; // Private

  int get count => _count; // Public getter

  void increment() {
    _count++;
    notifyListeners();
  }
}
```

### 3. Jangan Panggil notifyListeners() Terlalu Sering

❌ **Bad:**

```dart
void updateMany() {
  _value1 = 10;
  notifyListeners(); // ❌

  _value2 = 20;
  notifyListeners(); // ❌

  _value3 = 30;
  notifyListeners(); // ❌ 3x rebuild!
}
```

✅ **Good:**

```dart
void updateMany() {
  _value1 = 10;
  _value2 = 20;
  _value3 = 30;
  notifyListeners(); // ✅ 1x rebuild
}
```

### 4. Dispose Resources

```dart
class MyNotifier extends ChangeNotifier {
  StreamSubscription? _subscription;

  void init() {
    _subscription = stream.listen((data) {
      // Handle data
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _subscription?.cancel(); // Clean up
    super.dispose();
  }
}
```

### 5. Gunakan const untuk Widget yang Immutable

```dart
Consumer<CounterNotifier>(
  builder: (context, notifier, child) {
    return Column(
      children: [
        Text('Count: ${notifier.count}'),
        child!, // Child tidak rebuild
      ],
    );
  },
  child: const Text('This never rebuilds'), // const
)
```

### 6. Loading & Error States

```dart
class ProductsNotifier extends ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;
  String? _error;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _products = await apiService.getProducts();
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
```

---

## 🧪 Testing State Management

### Testing Provider

```dart
void main() {
  test('Counter increments', () {
    final notifier = CounterNotifier();

    expect(notifier.count, 0);

    notifier.increment();
    expect(notifier.count, 1);

    notifier.increment();
    expect(notifier.count, 2);
  });
}
```

### Testing Riverpod

```dart
void main() {
  test('Counter increments', () {
    final container = ProviderContainer();

    expect(container.read(counterProvider), 0);

    container.read(counterProvider.notifier).state++;
    expect(container.read(counterProvider), 1);

    container.dispose();
  });
}
```

---

## 🔍 Common Patterns

### 1. Repository Pattern

```dart
// Repository
class UserRepository {
  Future<User> getUser(int id) async {
    // Fetch dari API
  }
}

// Provider
class UserNotifier extends ChangeNotifier {
  final UserRepository _repository;
  User? _user;

  UserNotifier(this._repository);

  User? get user => _user;

  Future<void> loadUser(int id) async {
    _user = await _repository.getUser(id);
    notifyListeners();
  }
}
```

### 2. MVVM Pattern

```dart
// Model
class User {
  final String name;
  final String email;
  User({required this.name, required this.email});
}

// ViewModel (Provider/Riverpod)
class UserViewModel extends ChangeNotifier {
  User? _user;
  User? get user => _user;

  void updateUser(User user) {
    _user = user;
    notifyListeners();
  }
}

// View
class UserView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();
    return Text(vm.user?.name ?? 'No user');
  }
}
```

---

## 📚 Cheat Sheet

### Provider

```dart
// 1. Setup Provider
ChangeNotifierProvider(
  create: (context) => MyNotifier(),
  child: MyApp(),
)

// 2. Access in Widget
// Option A: Consumer
Consumer<MyNotifier>(
  builder: (context, notifier, child) {
    return Text(notifier.value);
  },
)

// Option B: context.watch (rebuild)
final value = context.watch<MyNotifier>().value;

// Option C: context.read (no rebuild)
context.read<MyNotifier>().method();
```

### Riverpod

```dart
// 1. Create Provider
final counterProvider = StateProvider<int>((ref) => 0);

// 2. Setup Root
void main() {
  runApp(
    ProviderScope(
      child: MyApp(),
    ),
  );
}

// 3. Access in Widget
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch (rebuild)
    final count = ref.watch(counterProvider);

    return ElevatedButton(
      // Read (no rebuild)
      onPressed: () => ref.read(counterProvider.notifier).state++,
      child: Text('$count'),
    );
  }
}
```

---

## 🎓 Rangkuman

### Key Takeaways:

1. ✅ **setState** untuk state lokal dan sederhana
2. ✅ **Provider** untuk belajar state management dan apps medium
3. ✅ **Riverpod** untuk production apps yang kompleks
4. ✅ Pisahkan business logic dari UI
5. ✅ Gunakan private variables dengan public getters
6. ✅ Handle loading & error states dengan baik
7. ✅ Test notifier/provider dengan unit tests
8. ✅ Gunakan const dan child optimization
9. ✅ Dispose resources dengan benar
10. ✅ Pilih state management sesuai kebutuhan project

### Provider vs Riverpod - Quick Decision:

**Pilih Provider jika:**

- Baru belajar state management
- Team sudah familiar
- Apps tidak terlalu kompleks
- Dokumentasi Flutter official

**Pilih Riverpod jika:**

- Production apps
- Butuh testability tinggi
- Apps kompleks dengan banyak state
- Performance critical
- Team sudah advanced

---

## 🚀 Langkah Selanjutnya

Setelah menguasai State Management:

1. **Combine dengan HTTP** - Fetch data dari API dan manage dengan Provider/Riverpod
2. **Local Storage** - Persist state dengan SharedPreferences atau Hive
3. **Advanced Patterns** - Repository pattern, MVVM, Clean Architecture
4. **Testing** - Unit test untuk notifiers dan integration test
5. **Optimization** - Select, AutoDispose, Lazy Loading

---

**📖 Lihat file `contoh-state-management-intermediate.dart` untuk implementasi lengkap Provider & Riverpod!**
