# State Management Dasar (setState)

## 📋 Daftar Isi

1. [Pengenalan State Management](#pengenalan-state-management)
2. [State vs Props](#state-vs-props)
3. [StatefulWidget Lifecycle](#statefulwidget-lifecycle)
4. [setState Method](#setstate-method)
5. [State Best Practices](#state-best-practices)
6. [Common Patterns](#common-patterns)
7. [Form & Input State](#form--input-state)
8. [List State Management](#list-state-management)
9. [State Lifting](#state-lifting)
10. [Common Mistakes](#common-mistakes)
11. [Syntax Penting](#syntax-penting)

---

## 🎯 Pengenalan State Management

### Apa itu State?

**State** adalah data yang bisa **berubah** selama aplikasi berjalan. Ketika state berubah, UI perlu **rebuild** untuk menampilkan perubahan tersebut.

### Analogi Sederhana:

Bayangkan state seperti **lampu di rumah**:

- **State**: Status lampu (ON/OFF)
- **setState()**: Saklar untuk mengubah status
- **UI**: Cahaya yang terlihat (berubah sesuai state)

Ketika kamu tekan saklar (setState), status berubah (state), dan cahaya berubah (UI rebuild).

### Tipe Widget Berdasarkan State:

**1. Stateless Widget**

- Tidak punya state
- Immutable (tidak berubah)
- Hanya render data yang diberikan

**2. Stateful Widget**

- Punya state yang bisa berubah
- Mutable (bisa berubah)
- Rebuild ketika state berubah

### Contoh State dalam Aplikasi:

- Counter value
- Toggle switch (ON/OFF)
- Selected tab
- Form input values
- Loading status
- List of items
- User authentication status

---

## 🔄 State vs Props

### State

**State** adalah data **internal** yang dimiliki dan dikelola oleh widget itu sendiri.

```dart
class Counter extends StatefulWidget {
  @override
  _CounterState createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int count = 0;  // State (internal, mutable)

  void increment() {
    setState(() {
      count++;  // Mengubah state
    });
  }
}
```

**Karakteristik State:**

- ✓ Dimiliki oleh widget
- ✓ Bisa diubah (mutable)
- ✓ Private untuk widget
- ✓ Memicu rebuild ketika berubah

### Props (Properties/Parameters)

**Props** adalah data **eksternal** yang diberikan dari parent ke child widget.

```dart
class DisplayText extends StatelessWidget {
  final String text;  // Props (external, immutable)

  const DisplayText({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text);
  }
}

// Usage
DisplayText(text: 'Hello');  // Passing props
```

**Karakteristik Props:**

- ✓ Diberikan dari parent
- ✓ Immutable (tidak bisa diubah)
- ✓ Public (defined di constructor)
- ✓ Read-only

### Perbandingan:

| Aspek          | State          | Props              |
| -------------- | -------------- | ------------------ |
| **Owner**      | Widget itself  | Parent widget      |
| **Mutability** | Mutable        | Immutable          |
| **Scope**      | Private        | Public             |
| **Changes**    | Via setState() | Via parent rebuild |
| **Use Case**   | Internal data  | Configuration      |

### Visual Flow:

```
ParentWidget
├── State: counter = 0
├── Method: increment() { setState(() => counter++) }
└── Child: ChildWidget(count: counter)  ← Props
            └── Display: Text(count)
```

---

## 🔄 StatefulWidget Lifecycle

### Lifecycle Methods

**StatefulWidget** memiliki beberapa lifecycle methods yang dipanggil pada waktu tertentu.

### 1. createState()

```dart
@override
_MyWidgetState createState() => _MyWidgetState();
```

**Kapan dipanggil:** Ketika widget pertama kali dibuat.

**Digunakan untuk:** Membuat State object.

### 2. initState()

```dart
@override
void initState() {
  super.initState();
  // Initialize state, subscribe to streams, etc.
  print('Widget initialized');
}
```

**Kapan dipanggil:** Sekali, setelah State object dibuat.

**Digunakan untuk:**

- Initialize state variables
- Subscribe to streams
- Setup controllers
- Fetch initial data

**⚠️ Catatan:** `context` belum siap sepenuhnya di initState.

### 3. build()

```dart
@override
Widget build(BuildContext context) {
  return Container();
}
```

**Kapan dipanggil:**

- Setelah initState()
- Setiap kali setState() dipanggil
- Setiap kali parent rebuild

**Digunakan untuk:** Render UI.

### 4. setState()

```dart
void updateData() {
  setState(() {
    // Update state variables
    counter++;
  });
}
```

**Kapan dipanggil:** Ketika ingin update state dan rebuild widget.

**Digunakan untuk:** Trigger rebuild dengan state baru.

### 5. didUpdateWidget()

```dart
@override
void didUpdateWidget(MyWidget oldWidget) {
  super.didUpdateWidget(oldWidget);
  // React to widget configuration changes
  if (widget.data != oldWidget.data) {
    // Update state based on new props
  }
}
```

**Kapan dipanggil:** Ketika parent rebuild dengan config baru.

**Digunakan untuk:** React to props changes.

### 6. dispose()

```dart
@override
void dispose() {
  // Clean up resources
  controller.dispose();
  super.dispose();
}
```

**Kapan dipanggil:** Ketika widget dihapus dari tree permanently.

**Digunakan untuk:**

- Dispose controllers
- Cancel subscriptions
- Clean up resources

### Lifecycle Diagram:

```
Widget Created
     ↓
createState()
     ↓
initState()        ← Setup
     ↓
build()            ← Render
     ↓
┌────────────────┐
│  Widget Active │
│                │
│ setState() → build()  ← Update & Re-render
│ didUpdateWidget() → build()  ← Props changed
│                │
└────────────────┘
     ↓
dispose()          ← Cleanup
     ↓
Widget Destroyed
```

---

## 🔧 setState Method

### Cara Menggunakan setState

**setState()** adalah method untuk memberitahu Flutter bahwa state berubah dan UI perlu rebuild.

### Basic Syntax:

```dart
setState(() {
  // Update state variables here
  counter++;
});
```

### Apa yang Terjadi?

1. Code di dalam setState() dijalankan
2. State variables diupdate
3. Flutter mark widget sebagai "dirty"
4. build() method dipanggil ulang
5. UI di-rebuild dengan state baru

### Rules of setState:

**✅ DO:**

```dart
// 1. Update state variables
setState(() {
  counter++;
  isLoading = false;
  selectedItem = item;
});

// 2. Multiple updates
setState(() {
  name = 'John';
  age = 25;
  isActive = true;
});

// 3. Complex calculations
setState(() {
  total = items.fold(0, (sum, item) => sum + item.price);
});
```

**❌ DON'T:**

```dart
// 1. Jangan async di dalam setState
setState(() async {  // ❌ ERROR
  await fetchData();
});

// Do this instead:
await fetchData();
setState(() {
  // Update state
});

// 2. Jangan panggil setState di build()
@override
Widget build(BuildContext context) {
  setState(() {});  // ❌ Infinite loop!
  return Container();
}

// 3. Jangan setState setelah dispose
@override
void dispose() {
  super.dispose();
  setState(() {});  // ❌ ERROR
}
```

### setState dengan Async Operations:

```dart
Future<void> loadData() async {
  // Start loading
  setState(() {
    isLoading = true;
  });

  try {
    // Fetch data
    final data = await fetchFromAPI();

    // Update state with data
    setState(() {
      this.data = data;
      isLoading = false;
    });
  } catch (e) {
    // Handle error
    setState(() {
      error = e.toString();
      isLoading = false;
    });
  }
}
```

### Safe setState (Check if mounted):

```dart
Future<void> loadData() async {
  final data = await fetchFromAPI();

  // Check if widget still in tree
  if (mounted) {
    setState(() {
      this.data = data;
    });
  }
}
```

**Kenapa perlu check `mounted`?**

- Widget bisa sudah di-dispose ketika async operation selesai
- Calling setState setelah dispose akan error
- `mounted` adalah boolean yang menunjukkan apakah State masih dalam tree

---

## ✨ State Best Practices

### 1. Minimal State

Hanya simpan data yang benar-benar perlu di state.

**❌ Bad:**

```dart
class _MyState extends State<MyWidget> {
  String firstName = '';
  String lastName = '';
  String fullName = '';  // ❌ Derived, tidak perlu di state
}
```

**✅ Good:**

```dart
class _MyState extends State<MyWidget> {
  String firstName = '';
  String lastName = '';

  String get fullName => '$firstName $lastName';  // ✓ Computed
}
```

### 2. Immutable State Updates

Gunakan copy untuk update collection.

**❌ Bad:**

```dart
setState(() {
  items.add(newItem);  // ❌ Mutate langsung
});
```

**✅ Good:**

```dart
setState(() {
  items = [...items, newItem];  // ✓ Create new list
});
```

### 3. Group Related State

Gunakan class atau map untuk state yang related.

**❌ Bad:**

```dart
String userName = '';
int userAge = 0;
String userEmail = '';
bool userIsActive = false;
```

**✅ Good:**

```dart
class User {
  final String name;
  final int age;
  final String email;
  final bool isActive;

  User({required this.name, required this.age, required this.email, required this.isActive});
}

User? user;
```

### 4. Initialize State Properly

Gunakan initState untuk setup.

```dart
@override
void initState() {
  super.initState();
  _controller = TextEditingController();
  _loadInitialData();
}

@override
void dispose() {
  _controller.dispose();
  super.dispose();
}
```

### 5. Avoid setState in build()

**❌ Never do this:**

```dart
@override
Widget build(BuildContext context) {
  setState(() {});  // ❌ Infinite loop!
  return Container();
}
```

### 6. Use Const When Possible

```dart
@override
Widget build(BuildContext context) {
  return Column(
    children: [
      const Text('Static Text'),  // ✓ Const
      Text('Dynamic: $counter'),   // Non-const (uses state)
    ],
  );
}
```

---

## 🎨 Common Patterns

### 1. Counter Pattern

```dart
class Counter extends StatefulWidget {
  @override
  _CounterState createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int _count = 0;

  void _increment() {
    setState(() {
      _count++;
    });
  }

  void _decrement() {
    setState(() {
      _count--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Count: $_count'),
        Row(
          children: [
            ElevatedButton(
              onPressed: _decrement,
              child: Text('-'),
            ),
            ElevatedButton(
              onPressed: _increment,
              child: Text('+'),
            ),
          ],
        ),
      ],
    );
  }
}
```

### 2. Toggle Pattern

```dart
class ToggleSwitch extends StatefulWidget {
  @override
  _ToggleSwitchState createState() => _ToggleSwitchState();
}

class _ToggleSwitchState extends State<ToggleSwitch> {
  bool _isOn = false;

  void _toggle() {
    setState(() {
      _isOn = !_isOn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: _isOn,
      onChanged: (value) {
        setState(() {
          _isOn = value;
        });
      },
    );
  }
}
```

### 3. Loading Pattern

```dart
class DataLoader extends StatefulWidget {
  @override
  _DataLoaderState createState() => _DataLoaderState();
}

class _DataLoaderState extends State<DataLoader> {
  bool _isLoading = false;
  String? _data;
  String? _error;

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final data = await fetchData();
      setState(() {
        _data = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return CircularProgressIndicator();
    }

    if (_error != null) {
      return Text('Error: $_error');
    }

    return Text(_data ?? 'No data');
  }
}
```

---

## 📝 Form & Input State

### TextEditingController

**Controller** adalah cara recommended untuk manage form input state.

```dart
class MyForm extends StatefulWidget {
  @override
  _MyFormState createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Listen to changes
    _nameController.addListener(() {
      print('Current value: ${_nameController.text}');
    });
  }

  @override
  void dispose() {
    _nameController.dispose();  // IMPORTANT!
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _nameController,
          decoration: InputDecoration(labelText: 'Name'),
        ),
        ElevatedButton(
          onPressed: () {
            print('Submitted: ${_nameController.text}');
          },
          child: Text('Submit'),
        ),
      ],
    );
  }
}
```

### Form Validation State

```dart
class LoginForm extends StatefulWidget {
  @override
  _LoginFormState createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  String _email = '';
  String _password = '';

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      // Process login
      print('Email: $_email, Password: $_password');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            decoration: InputDecoration(labelText: 'Email'),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter email';
              }
              return null;
            },
            onSaved: (value) => _email = value!,
          ),
          TextFormField(
            decoration: InputDecoration(labelText: 'Password'),
            obscureText: true,
            validator: (value) {
              if (value == null || value.length < 6) {
                return 'Password must be at least 6 characters';
              }
              return null;
            },
            onSaved: (value) => _password = value!,
          ),
          ElevatedButton(
            onPressed: _submit,
            child: Text('Login'),
          ),
        ],
      ),
    );
  }
}
```

---

## 📋 List State Management

### Add, Remove, Update Items

```dart
class TodoList extends StatefulWidget {
  @override
  _TodoListState createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  List<String> _todos = [];

  void _addTodo(String todo) {
    setState(() {
      _todos = [..._todos, todo];  // Create new list
    });
  }

  void _removeTodo(int index) {
    setState(() {
      _todos = [
        ..._todos.sublist(0, index),
        ..._todos.sublist(index + 1),
      ];
    });
  }

  void _updateTodo(int index, String newValue) {
    setState(() {
      _todos = [
        ..._todos.sublist(0, index),
        newValue,
        ..._todos.sublist(index + 1),
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _todos.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(_todos[index]),
          trailing: IconButton(
            icon: Icon(Icons.delete),
            onPressed: () => _removeTodo(index),
          ),
        );
      },
    );
  }
}
```

---

## ⬆️ State Lifting

**State Lifting** adalah pattern dimana state dipindahkan ke parent widget untuk dishare ke multiple children.

### Contoh:

```dart
// Parent holds state
class Parent extends StatefulWidget {
  @override
  _ParentState createState() => _ParentState();
}

class _ParentState extends State<Parent> {
  int _counter = 0;  // State in parent

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DisplayCounter(count: _counter),  // Pass as props
        IncrementButton(onPressed: _increment),  // Pass callback
      ],
    );
  }
}

// Child 1: Display
class DisplayCounter extends StatelessWidget {
  final int count;

  const DisplayCounter({required this.count});

  @override
  Widget build(BuildContext context) {
    return Text('Count: $count');
  }
}

// Child 2: Button
class IncrementButton extends StatelessWidget {
  final VoidCallback onPressed;

  const IncrementButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text('Increment'),
    );
  }
}
```

**Kapan menggunakan State Lifting?**

- State perlu dishare antar siblings
- Parent perlu kontrol state dari children
- Centralized state management

---

## ⚠️ Common Mistakes

### 1. Forgetting setState

**❌ Wrong:**

```dart
void increment() {
  counter++;  // UI tidak update!
}
```

**✅ Correct:**

```dart
void increment() {
  setState(() {
    counter++;
  });
}
```

### 2. Mutating State Directly

**❌ Wrong:**

```dart
setState(() {
  items.add(newItem);  // Mutate langsung
});
```

**✅ Correct:**

```dart
setState(() {
  items = [...items, newItem];  // New list
});
```

### 3. Forgetting to Dispose

**❌ Wrong:**

```dart
class _MyState extends State<MyWidget> {
  final controller = TextEditingController();

  // No dispose! Memory leak!
}
```

**✅ Correct:**

```dart
class _MyState extends State<MyWidget> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
```

### 4. setState After Dispose

**❌ Wrong:**

```dart
Future<void> loadData() async {
  final data = await fetchData();
  setState(() {  // Error if widget disposed!
    this.data = data;
  });
}
```

**✅ Correct:**

```dart
Future<void> loadData() async {
  final data = await fetchData();
  if (mounted) {
    setState(() {
      this.data = data;
    });
  }
}
```

### 5. Complex Logic in setState

**❌ Wrong:**

```dart
setState(() {
  // Heavy computation
  for (int i = 0; i < 1000000; i++) {
    // ...
  }
  result = computed;
});
```

**✅ Correct:**

```dart
// Do computation outside
for (int i = 0; i < 1000000; i++) {
  // ...
}

setState(() {
  result = computed;  // Only update state
});
```

---

## 📝 Syntax Penting

### 1. StatefulWidget Template

```dart
class MyWidget extends StatefulWidget {
  const MyWidget({Key? key}) : super(key: key);

  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  // State variables
  int _counter = 0;

  // Lifecycle methods
  @override
  void initState() {
    super.initState();
    // Initialize
  }

  @override
  void dispose() {
    // Cleanup
    super.dispose();
  }

  // Update method
  void _updateState() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
```

### 2. setState Syntax

```dart
// Basic
setState(() {
  variable = newValue;
});

// Multiple updates
setState(() {
  var1 = value1;
  var2 = value2;
});

// With calculation
setState(() {
  total = items.fold(0, (sum, item) => sum + item);
});
```

### 3. Controller Pattern

```dart
final _controller = TextEditingController();

@override
void initState() {
  super.initState();
  _controller.addListener(_onTextChanged);
}

void _onTextChanged() {
  setState(() {
    // React to changes
  });
}

@override
void dispose() {
  _controller.dispose();
  super.dispose();
}
```

### 4. Async setState

```dart
Future<void> loadData() async {
  setState(() => isLoading = true);

  try {
    final data = await fetchData();
    if (mounted) {
      setState(() {
        this.data = data;
        isLoading = false;
      });
    }
  } catch (e) {
    if (mounted) {
      setState(() {
        error = e.toString();
        isLoading = false;
      });
    }
  }
}
```

### 5. Callback Pattern

```dart
// Define callback type
typedef OnChanged = void Function(String value);

// Pass callback from parent
MyWidget(
  onChanged: (value) {
    setState(() {
      this.value = value;
    });
  },
)

// Use in child
final OnChanged onChanged;

void _handleChange(String value) {
  onChanged(value);  // Call parent's callback
}
```

---

## 🎯 Checklist Pembelajaran

- [ ] Memahami perbedaan State vs Props
- [ ] Memahami StatefulWidget lifecycle
- [ ] Bisa menggunakan setState untuk update UI
- [ ] Memahami kapan menggunakan initState & dispose
- [ ] Bisa manage form state dengan TextEditingController
- [ ] Bisa manage list state (add, remove, update)
- [ ] Memahami state lifting pattern
- [ ] Bisa handle async operations dengan setState
- [ ] Memahami common mistakes dan cara menghindarinya
- [ ] Bisa implement counter, toggle, loading patterns

---

## 📚 Resource Tambahan

1. **State Management:** [docs.flutter.dev/development/data-and-backend/state-mgmt](https://docs.flutter.dev/development/data-and-backend/state-mgmt)
2. **StatefulWidget:** [api.flutter.dev/flutter/widgets/StatefulWidget-class.html](https://api.flutter.dev/flutter/widgets/StatefulWidget-class.html)
3. **setState:** [api.flutter.dev/flutter/widgets/State/setState.html](https://api.flutter.dev/flutter/widgets/State/setState.html)
4. **TextEditingController:** [api.flutter.dev/flutter/widgets/TextEditingController-class.html](https://api.flutter.dev/flutter/widgets/TextEditingController-class.html)

---

**Next Step: Navigasi (Navigator, Routes, Passing Data)! 🚀**
