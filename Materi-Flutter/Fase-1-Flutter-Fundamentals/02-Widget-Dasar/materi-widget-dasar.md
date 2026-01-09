# Widget Dasar Flutter

## 📋 Daftar Isi

1. [Pengenalan Widget](#pengenalan-widget)
2. [Stateless vs Stateful Widget](#stateless-vs-stateful-widget)
3. [Widget Text](#widget-text)
4. [Widget Container](#widget-container)
5. [Widget Row & Column](#widget-row--column)
6. [Widget Image](#widget-image)
7. [Widget Icon](#widget-icon)
8. [Widget Button](#widget-button)
9. [Widget Scaffold & AppBar](#widget-scaffold--appbar)
10. [Widget Tree & Build Method](#widget-tree--build-method)
11. [Syntax Penting](#syntax-penting)

---

## 🎯 Pengenalan Widget

### Apa itu Widget?

**Widget** adalah building block utama dalam Flutter. **Segala sesuatu di Flutter adalah Widget** - mulai dari button, text, layout, sampai aplikasi itu sendiri.

### Analogi Sederhana:

Bayangkan Widget seperti **LEGO Blocks**:

- Setiap block adalah widget
- Block kecil (Text, Icon) bisa digabungkan
- Block besar (Container, Column) bisa menampung block lain
- Susunan block membentuk struktur aplikasi

### Konsep Penting:

**Widget adalah immutable** - sekali dibuat, property-nya tidak bisa diubah. Untuk update UI, Flutter membuat widget tree baru.

**Contoh Widget Tree:**

```
MaterialApp
└── Scaffold
    ├── AppBar
    │   └── Text("Title")
    └── Body
        └── Column
            ├── Text("Hello")
            ├── Image
            └── Button
```

---

## 🔄 Stateless vs Stateful Widget

### Stateless Widget

**Stateless Widget** adalah widget yang **tidak memiliki state** (data yang bisa berubah). Widget ini **static** dan tidak akan berubah setelah dibuat.

**Karakteristik:**

- ✓ Immutable (tidak berubah)
- ✓ Lebih ringan & cepat
- ✓ Digunakan untuk UI yang static

**Contoh Use Case:**

- Text label
- Icon
- Logo image
- Static layout

**Syntax:**

```dart
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text('Hello Flutter');
  }
}
```

**Penjelasan:**

- `extends StatelessWidget`: Inherit dari StatelessWidget class
- `@override`: Annotation yang menandakan kita override method dari parent class
- `build()`: Method yang dipanggil Flutter untuk render widget
- `BuildContext`: Object yang berisi informasi tentang posisi widget di tree
- `return`: Mengembalikan widget yang akan di-render

### Stateful Widget

**Stateful Widget** adalah widget yang **memiliki state** (data yang bisa berubah). Widget ini **dynamic** dan bisa update tampilan ketika state berubah.

**Karakteristik:**

- ✓ Mutable (bisa berubah)
- ✓ Memiliki State object terpisah
- ✓ Bisa rebuild ketika state berubah

**Contoh Use Case:**

- Counter yang bisa increment
- Form input
- Checkbox/Toggle
- Animated widget

**Syntax:**

```dart
class MyWidget extends StatefulWidget {
  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Text('Counter: $counter');
  }
}
```

**Penjelasan:**

- `extends StatefulWidget`: Inherit dari StatefulWidget class
- `createState()`: Method yang membuat State object
- `State<MyWidget>`: Generic type yang menghubungkan State dengan Widget
- `counter`: Variable yang bisa berubah (state)
- `$counter`: String interpolation untuk embed variable dalam string

### Perbandingan:

| Aspek           | Stateless   | Stateful             |
| --------------- | ----------- | -------------------- |
| **State**       | Tidak punya | Punya                |
| **Rebuild**     | Sekali saja | Bisa berkali-kali    |
| **Performance** | Lebih cepat | Sedikit lebih lambat |
| **Complexity**  | Simple      | Lebih complex        |
| **Use Case**    | Static UI   | Dynamic UI           |

**Analogi:**

- **Stateless** = Poster di dinding (tidak berubah)
- **Stateful** = TV (menampilkan konten yang berubah-ubah)

---

## 📝 Widget Text

### Pengenalan

**Text** widget digunakan untuk menampilkan string/teks di layar.

### Basic Syntax:

```dart
Text('Hello Flutter')
```

### Dengan Styling:

```dart
Text(
  'Hello Flutter',
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.blue,
    letterSpacing: 2.0,
    fontStyle: FontStyle.italic,
  ),
)
```

**Penjelasan Properties:**

- `fontSize`: Ukuran font dalam logical pixels
- `fontWeight`: Ketebalan font (normal, bold, w100-w900)
- `color`: Warna text
- `letterSpacing`: Jarak antar huruf
- `fontStyle`: Style font (normal/italic)

### Text Alignment:

```dart
Text(
  'Centered Text',
  textAlign: TextAlign.center,
)
```

**TextAlign Options:**

- `TextAlign.left` - Rata kiri
- `TextAlign.right` - Rata kanan
- `TextAlign.center` - Rata tengah
- `TextAlign.justify` - Rata kiri-kanan

### Max Lines & Overflow:

```dart
Text(
  'This is a very long text that might overflow...',
  maxLines: 2,
  overflow: TextOverflow.ellipsis,
)
```

**Penjelasan:**

- `maxLines`: Maksimal baris yang ditampilkan
- `overflow`: Behavior ketika text terlalu panjang
  - `TextOverflow.clip` - Potong text
  - `TextOverflow.ellipsis` - Tampilkan "..."
  - `TextOverflow.fade` - Fade out

### Rich Text (Multiple Styles):

```dart
RichText(
  text: TextSpan(
    text: 'Hello ',
    style: TextStyle(color: Colors.black, fontSize: 20),
    children: [
      TextSpan(
        text: 'Flutter',
        style: TextStyle(
          color: Colors.blue,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  ),
)
```

**Use Case:** Text dengan multiple warna/style dalam satu baris.

---

## 📦 Widget Container

### Pengenalan

**Container** adalah widget serbaguna untuk styling, positioning, dan sizing widget lain. Seperti `<div>` di HTML.

### Basic Syntax:

```dart
Container(
  child: Text('Hello'),
)
```

### Dengan Styling Lengkap:

```dart
Container(
  width: 200,
  height: 100,
  padding: EdgeInsets.all(16),
  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  decoration: BoxDecoration(
    color: Colors.blue,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(0.5),
        spreadRadius: 2,
        blurRadius: 5,
        offset: Offset(0, 3),
      ),
    ],
  ),
  child: Center(
    child: Text(
      'Styled Box',
      style: TextStyle(color: Colors.white),
    ),
  ),
)
```

**Penjelasan Properties:**

1. **Size:**

   - `width`: Lebar container (dalam logical pixels)
   - `height`: Tinggi container
   - Jika tidak di-set, ukuran menyesuaikan child

2. **Spacing:**

   - `padding`: Jarak dari border ke child (inside)
   - `margin`: Jarak dari widget lain (outside)

3. **EdgeInsets Options:**

   - `EdgeInsets.all(16)` - Sama semua sisi
   - `EdgeInsets.only(left: 10, top: 20)` - Specify per sisi
   - `EdgeInsets.symmetric(horizontal: 20, vertical: 10)` - Horizontal & vertical
   - `EdgeInsets.fromLTRB(10, 20, 30, 40)` - Left, Top, Right, Bottom

4. **Decoration:**
   - `color`: Warna background (CATATAN: gunakan di `decoration` atau langsung, tidak keduanya)
   - `borderRadius`: Rounded corners
   - `boxShadow`: Efek shadow (bisa multiple)
   - `border`: Border outline
   - `gradient`: Background gradient

### Alignment:

```dart
Container(
  alignment: Alignment.center,
  child: Text('Centered'),
)
```

**Alignment Options:**

- `Alignment.topLeft` / `topCenter` / `topRight`
- `Alignment.centerLeft` / `center` / `centerRight`
- `Alignment.bottomLeft` / `bottomCenter` / `bottomRight`

### Gradient Background:

```dart
Container(
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: [Colors.blue, Colors.purple],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ),
  child: Text('Gradient'),
)
```

**Analogi Container:**
Container seperti **kotak/box** yang bisa kamu custom: ukuran, warna, sudut, shadow, dll.

---

## 📐 Widget Row & Column

### Column (Vertical Layout)

**Column** menyusun children secara **vertikal** (atas ke bawah).

```dart
Column(
  mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('Item 1'),
    Text('Item 2'),
    Text('Item 3'),
  ],
)
```

**Penjelasan Properties:**

1. **mainAxisAlignment** (vertical axis untuk Column):

   - `MainAxisAlignment.start` - Ke atas
   - `MainAxisAlignment.center` - Ke tengah
   - `MainAxisAlignment.end` - Ke bawah
   - `MainAxisAlignment.spaceBetween` - Space di antara items
   - `MainAxisAlignment.spaceAround` - Space di sekitar items
   - `MainAxisAlignment.spaceEvenly` - Space merata

2. **crossAxisAlignment** (horizontal axis untuk Column):
   - `CrossAxisAlignment.start` - Ke kiri
   - `CrossAxisAlignment.center` - Ke tengah
   - `CrossAxisAlignment.end` - Ke kanan
   - `CrossAxisAlignment.stretch` - Full width

### Row (Horizontal Layout)

**Row** menyusun children secara **horizontal** (kiri ke kanan).

```dart
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    Icon(Icons.home),
    Icon(Icons.favorite),
    Icon(Icons.settings),
  ],
)
```

**Untuk Row:**

- **mainAxisAlignment** mengatur horizontal (kiri-kanan)
- **crossAxisAlignment** mengatur vertical (atas-bawah)

### Visualisasi Axis:

```
Column:                  Row:
┌─────────────┐         ┌──────────────────┐
│  Main Axis  │         │                  │
│      ↓      │         │  Main Axis →     │
│   [Item1]   │         │                  │
│   [Item2]   │         │  Cross Axis ↓    │
│   [Item3]   │         │                  │
│             │         │  [I1][I2][I3]    │
│ ← Cross → │         │                  │
└─────────────┘         └──────────────────┘
```

### MainAxisAlignment Visual:

**SpaceBetween:**

```
[Item1]     [Item2]     [Item3]
```

**SpaceAround:**

```
  [Item1]   [Item2]   [Item3]
```

**SpaceEvenly:**

```
   [Item1]   [Item2]   [Item3]
```

### Nested Row & Column:

```dart
Column(
  children: [
    Row(
      children: [
        Icon(Icons.star),
        Text('Rating'),
      ],
    ),
    Text('Description...'),
  ],
)
```

**Use Case:** Complex layout dengan kombinasi vertical & horizontal.

---

## 🖼️ Widget Image

### Pengenalan

**Image** widget digunakan untuk menampilkan gambar dari berbagai sumber.

### 1. Image from Network (Internet):

```dart
Image.network(
  'https://picsum.photos/200/300',
  width: 200,
  height: 300,
  fit: BoxFit.cover,
)
```

**Penjelasan:**

- `Image.network()`: Load image dari URL
- `width` & `height`: Ukuran image
- `fit`: Bagaimana image di-resize

### 2. Image from Assets (Local):

**Setup di pubspec.yaml:**

```yaml
flutter:
  assets:
    - assets/images/
    - assets/images/logo.png
```

**Usage:**

```dart
Image.asset(
  'assets/images/logo.png',
  width: 100,
  height: 100,
)
```

**Penjelasan:**

- `Image.asset()`: Load image dari assets folder
- File harus dideclare di `pubspec.yaml`

### BoxFit Options:

| BoxFit      | Behavior                                   |
| ----------- | ------------------------------------------ |
| `cover`     | Fill container, crop jika perlu            |
| `contain`   | Fit dalam container, maintain aspect ratio |
| `fill`      | Stretch untuk fill container               |
| `fitWidth`  | Width sesuai container                     |
| `fitHeight` | Height sesuai container                    |
| `none`      | Original size                              |
| `scaleDown` | Scale down jika terlalu besar              |

### Visual BoxFit:

```
Original Image: [■■]

cover:          contain:        fill:
┌────────┐     ┌────────┐     ┌────────┐
│■■■■■■■■│     │  ■■    │     │■■■■■■■■│
│■■■■■■■■│     │  ■■    │     │■■■■■■■■│
└────────┘     └────────┘     └────────┘
(cropped)      (maintain)     (stretched)
```

### With Loading & Error:

```dart
Image.network(
  'https://example.com/image.png',
  loadingBuilder: (context, child, loadingProgress) {
    if (loadingProgress == null) return child;
    return Center(
      child: CircularProgressIndicator(
        value: loadingProgress.expectedTotalBytes != null
            ? loadingProgress.cumulativeBytesLoaded /
              loadingProgress.expectedTotalBytes!
            : null,
      ),
    );
  },
  errorBuilder: (context, error, stackTrace) {
    return Icon(Icons.error);
  },
)
```

**Use Case:** Tampilkan loading indicator saat image sedang di-load, dan error icon jika gagal.

### Circular Image (Avatar):

```dart
ClipOval(
  child: Image.network(
    'https://picsum.photos/200',
    width: 100,
    height: 100,
    fit: BoxFit.cover,
  ),
)
```

---

## 🎨 Widget Icon

### Pengenalan

**Icon** widget menampilkan icon dari Material Icons library.

### Basic Syntax:

```dart
Icon(Icons.home)
```

### Dengan Styling:

```dart
Icon(
  Icons.favorite,
  color: Colors.red,
  size: 48,
)
```

**Penjelasan:**

- `Icons.xxx`: Built-in Material icons (1000+ icons)
- `color`: Warna icon
- `size`: Ukuran dalam logical pixels

### Commonly Used Icons:

```dart
Icons.home
Icons.favorite
Icons.settings
Icons.person
Icons.search
Icons.add
Icons.delete
Icons.edit
Icons.close
Icons.check
Icons.arrow_back
Icons.arrow_forward
Icons.menu
Icons.notification
Icons.email
Icons.phone
Icons.location_on
Icons.calendar_today
Icons.camera
Icons.star
```

### Icon with Text:

```dart
Row(
  children: [
    Icon(Icons.star, color: Colors.amber),
    SizedBox(width: 8),
    Text('4.5'),
  ],
)
```

### Icon Button (Clickable):

```dart
IconButton(
  icon: Icon(Icons.favorite),
  color: Colors.red,
  iconSize: 32,
  onPressed: () {
    print('Favorite clicked');
  },
)
```

**Penjelasan:**

- `IconButton`: Icon yang bisa di-click
- `onPressed`: Callback function ketika di-click
- `() {}`: Anonymous function (function tanpa nama)

---

## 🔘 Widget Button

### 1. ElevatedButton (Material Design)

**ElevatedButton** adalah button dengan elevasi (shadow).

```dart
ElevatedButton(
  onPressed: () {
    print('Button pressed');
  },
  child: Text('Click Me'),
)
```

**Dengan Styling:**

```dart
ElevatedButton(
  onPressed: () {
    // Action
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,
    foregroundColor: Colors.white,
    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
    elevation: 5,
  ),
  child: Text('Styled Button'),
)
```

**Penjelasan Properties:**

- `onPressed`: Callback ketika button di-click (required)
- `backgroundColor`: Warna background button
- `foregroundColor`: Warna text/icon
- `padding`: Space inside button
- `shape`: Bentuk button
- `elevation`: Ketinggian shadow

### 2. TextButton (Flat Button)

**TextButton** adalah button tanpa background/elevasi.

```dart
TextButton(
  onPressed: () {
    print('Text button pressed');
  },
  child: Text('Text Button'),
)
```

**Use Case:** Secondary action, link-style button.

### 3. OutlinedButton

**OutlinedButton** adalah button dengan border saja.

```dart
OutlinedButton(
  onPressed: () {
    print('Outlined button pressed');
  },
  child: Text('Outlined'),
)
```

**Use Case:** Alternative action.

### 4. FloatingActionButton (FAB)

**FloatingActionButton** adalah button melayang di atas konten.

```dart
FloatingActionButton(
  onPressed: () {
    print('FAB pressed');
  },
  child: Icon(Icons.add),
  backgroundColor: Colors.blue,
)
```

**Use Case:** Primary action (add, create, dll).

### Button dengan Icon:

```dart
ElevatedButton.icon(
  onPressed: () {},
  icon: Icon(Icons.send),
  label: Text('Send'),
)
```

### Disabled Button:

```dart
ElevatedButton(
  onPressed: null,  // null = disabled
  child: Text('Disabled'),
)
```

**Catatan:** Button dengan `onPressed: null` akan menjadi disabled (tidak bisa di-click).

### Visual Button Types:

```
ElevatedButton:     TextButton:        OutlinedButton:
┌─────────────┐                       ┌─────────────┐
│   CLICK ME  │      CLICK ME        │   CLICK ME  │
└─────────────┘                       └─────────────┘
  (elevated)      (no background)       (bordered)
```

---

## 🏗️ Widget Scaffold & AppBar

### Scaffold

**Scaffold** adalah struktur dasar Material Design app, menyediakan layout framework standar.

```dart
Scaffold(
  appBar: AppBar(
    title: Text('My App'),
  ),
  body: Center(
    child: Text('Content'),
  ),
  floatingActionButton: FloatingActionButton(
    onPressed: () {},
    child: Icon(Icons.add),
  ),
)
```

**Penjelasan Structure:**

```
Scaffold
├── appBar (header)
├── body (main content)
├── floatingActionButton (FAB)
├── drawer (side menu)
├── bottomNavigationBar (bottom nav)
└── backgroundColor
```

### AppBar

**AppBar** adalah header bar di atas aplikasi.

```dart
AppBar(
  title: Text('My App Title'),
  backgroundColor: Colors.blue,
  leading: IconButton(
    icon: Icon(Icons.menu),
    onPressed: () {},
  ),
  actions: [
    IconButton(
      icon: Icon(Icons.search),
      onPressed: () {},
    ),
    IconButton(
      icon: Icon(Icons.settings),
      onPressed: () {},
    ),
  ],
  elevation: 4,
)
```

**Penjelasan Properties:**

- `title`: Widget di tengah AppBar (biasanya Text)
- `backgroundColor`: Warna background
- `leading`: Widget di kiri (biasanya menu icon atau back button)
- `actions`: List widget di kanan (biasanya action icons)
- `elevation`: Shadow/ketinggian AppBar

### Visual AppBar:

```
┌─────────────────────────────────────┐
│ [≡]    My App Title    [🔍] [⚙️]  │
└─────────────────────────────────────┘
  ↑         ↑                ↑
leading   title          actions
```

### Full Scaffold Example:

```dart
Scaffold(
  appBar: AppBar(
    title: Text('Home'),
    centerTitle: true,
  ),
  body: Center(
    child: Text('Welcome!'),
  ),
  floatingActionButton: FloatingActionButton(
    onPressed: () {
      print('FAB pressed');
    },
    child: Icon(Icons.add),
  ),
  floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
  drawer: Drawer(
    child: ListView(
      children: [
        DrawerHeader(
          child: Text('Menu'),
          decoration: BoxDecoration(
            color: Colors.blue,
          ),
        ),
        ListTile(
          leading: Icon(Icons.home),
          title: Text('Home'),
          onTap: () {},
        ),
        ListTile(
          leading: Icon(Icons.settings),
          title: Text('Settings'),
          onTap: () {},
        ),
      ],
    ),
  ),
)
```

---

## 🌳 Widget Tree & Build Method

### Widget Tree

**Widget Tree** adalah struktur hierarki widget dalam aplikasi Flutter.

```dart
MaterialApp
└── Scaffold
    ├── AppBar
    │   └── Text
    └── Body
        └── Column
            ├── Container
            │   └── Text
            ├── Image
            └── ElevatedButton
                └── Text
```

**Konsep:**

- Setiap widget bisa punya child widget
- Parent widget mengontrol child widget
- Tree di-rebuild ketika state berubah

### Build Method

**build()** adalah method yang dipanggil Flutter untuk render widget.

```dart
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text('Title'),
    ),
    body: Center(
      child: Text('Hello'),
    ),
  );
}
```

**Penjelasan:**

- `@override`: Kita override method dari parent class
- `Widget`: Return type (harus return widget)
- `BuildContext context`: Parameter yang berisi info posisi widget
- `return`: Return widget yang akan di-render

### BuildContext

**BuildContext** adalah handle ke lokasi widget di widget tree.

**Use Case:**

- Akses theme data
- Navigate ke screen lain
- Show dialogs/snackbars
- Akses inherited widgets

```dart
// Akses theme
Theme.of(context).primaryColor

// Show snackbar
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text('Message')),
)

// Navigate
Navigator.of(context).push(
  MaterialPageRoute(builder: (context) => NewScreen()),
)
```

### Widget Lifecycle (Stateful):

```
1. createState()     - Buat State object
2. initState()       - Initialize state (sekali)
3. build()           - Build widget (berkali-kali)
4. setState()        - Trigger rebuild
5. dispose()         - Cleanup sebelum destroy
```

---

## 📝 Syntax Penting

### 1. Import Statements

```dart
import 'package:flutter/material.dart';  // Material Design widgets
import 'package:flutter/cupertino.dart'; // iOS-style widgets
import 'dart:async';                     // Async programming
import 'dart:math';                      // Math utilities
```

### 2. Main Function

```dart
void main() {
  runApp(MyApp());
}
```

**Penjelasan:**

- `void main()`: Entry point aplikasi
- `runApp()`: Function Flutter untuk run aplikasi
- `MyApp()`: Root widget aplikasi

### 3. MaterialApp

```dart
MaterialApp(
  title: 'My App',
  theme: ThemeData(
    primarySwatch: Colors.blue,
  ),
  home: HomePage(),
)
```

**Penjelasan:**

- `MaterialApp`: Root widget untuk Material Design app
- `title`: Title aplikasi (tampil di task manager)
- `theme`: Global theme untuk aplikasi
- `home`: Widget yang pertama kali ditampilkan

### 4. Stateless Widget Template

```dart
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
```

### 5. Stateful Widget Template

```dart
class MyWidget extends StatefulWidget {
  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
```

### 6. setState() untuk Update UI

```dart
int counter = 0;

void incrementCounter() {
  setState(() {
    counter++;
  });
}
```

**Penjelasan:**

- `setState()`: Memberitahu Flutter untuk rebuild widget
- Code di dalam `setState()` mengubah state
- Setelah `setState()`, `build()` dipanggil lagi

### 7. Const Constructor (Performance)

```dart
const Text('Hello')       // Const widget (compile-time constant)
Text('Hello')             // Non-const widget
```

**Benefit:** Const widget tidak di-rebuild, lebih efficient.

### 8. Widget Properties

```dart
Container(
  width: 100,
  height: 100,
  color: Colors.blue,
  child: Text('Child'),
)
```

**Pattern:** `propertyName: value,`

### 9. List of Widgets

```dart
Column(
  children: [
    Text('Item 1'),
    Text('Item 2'),
    Text('Item 3'),
  ],
)
```

### 10. Callback Functions

```dart
// Named function
void handlePress() {
  print('Pressed');
}

ElevatedButton(
  onPressed: handlePress,
  child: Text('Click'),
)

// Anonymous function
ElevatedButton(
  onPressed: () {
    print('Pressed');
  },
  child: Text('Click'),
)

// Arrow function (untuk satu statement)
ElevatedButton(
  onPressed: () => print('Pressed'),
  child: Text('Click'),
)
```

### 11. Conditional Widget

```dart
// Ternary operator
isLoggedIn ? Text('Welcome') : Text('Please login')

// If-else dengan function
Widget getWidget() {
  if (isLoggedIn) {
    return Text('Welcome');
  } else {
    return Text('Please login');
  }
}
```

### 12. Loop untuk Generate Widget

```dart
Column(
  children: [
    for (int i = 0; i < 5; i++)
      Text('Item $i'),
  ],
)

// Atau dengan map
Column(
  children: items.map((item) => Text(item)).toList(),
)
```

### 13. Named Parameters vs Positional

```dart
// Positional (urutan penting)
Text('Hello', TextStyle(...))

// Named (urutan bebas, lebih readable)
Container(
  width: 100,
  height: 200,
  color: Colors.blue,
)
```

### 14. Required vs Optional Parameters

```dart
// Optional (bisa null)
Container(
  width: 100,      // Optional
  child: Text(''), // Optional
)

// Required (harus diisi)
Text('Hello')      // String is required
```

### 15. Colors

```dart
// Predefined colors
Colors.red
Colors.blue
Colors.green

// Custom color (ARGB)
Color(0xFF2196F3)     // Hex with alpha
Color.fromRGBO(33, 150, 243, 1.0)  // RGB + opacity
```

---

## 🎓 Konsep-Konsep Penting

### 1. Everything is a Widget

Di Flutter, **segala sesuatu adalah widget**:

- Layout (Row, Column, Container)
- UI component (Text, Button, Image)
- Styling (Padding, Center, Align)
- Bahkan aplikasi itu sendiri (MaterialApp)

### 2. Widget Composition

Flutter menggunakan **composition** bukan inheritance:

```dart
// Good: Composition
Container(
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Text('Hello'),
  ),
)

// Not: Trying to inherit
```

### 3. Immutability

Widgets adalah **immutable** - property-nya tidak bisa diubah setelah dibuat.

```dart
// Wrong: Tidak bisa
Container container = Container(width: 100);
container.width = 200;  // ERROR

// Right: Buat widget baru
Container newContainer = Container(width: 200);
```

### 4. Declarative UI

Flutter menggunakan **declarative UI** - kamu describe UI berdasarkan state, bukan imperative commands.

```dart
// Declarative (Flutter)
Widget build(BuildContext context) {
  return Text(isLoggedIn ? 'Welcome' : 'Login');
}

// vs Imperative (Android Java)
if (isLoggedIn) {
  textView.setText("Welcome");
} else {
  textView.setText("Login");
}
```

### 5. Hot Reload

**Hot Reload** memungkinkan perubahan code langsung terlihat tanpa restart app.

**Works with:**

- UI changes
- Widget property changes
- Add/remove widgets

**Doesn't work with:**

- Change main() function
- Add/remove class fields
- Change enum

### 6. Material Design vs Cupertino

Flutter menyediakan 2 style:

- **Material**: Google's design language (Android-style)
- **Cupertino**: Apple's design language (iOS-style)

```dart
// Material
import 'package:flutter/material.dart';
MaterialApp(...)
ElevatedButton(...)

// Cupertino
import 'package:flutter/cupertino.dart';
CupertinoApp(...)
CupertinoButton(...)
```

---

## 💡 Best Practices

### 1. Use Const Constructors

```dart
// Good
const Text('Hello')
const Icon(Icons.home)

// Less optimal
Text('Hello')
Icon(Icons.home)
```

**Benefit:** Performance optimization, widget tidak di-rebuild.

### 2. Extract Widgets

```dart
// Bad: Nested widgets sulit dibaca
Column(
  children: [
    Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(Icons.star),
          Text('Title'),
        ],
      ),
    ),
  ],
)

// Good: Extract ke widget sendiri
Column(
  children: [
    TitleCard(),
  ],
)

class TitleCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(Icons.star),
          Text('Title'),
        ],
      ),
    );
  }
}
```

### 3. Use SizedBox for Spacing

```dart
// Good
Column(
  children: [
    Text('Item 1'),
    SizedBox(height: 16),
    Text('Item 2'),
  ],
)

// Less optimal
Column(
  children: [
    Text('Item 1'),
    Container(height: 16),
    Text('Item 2'),
  ],
)
```

### 4. Avoid Deeply Nested Widgets

Jika widget tree terlalu dalam (> 5 levels), extract ke widget terpisah.

### 5. Use Theme

```dart
// Good: Use theme
Text(
  'Hello',
  style: Theme.of(context).textTheme.headlineMedium,
)

// Less optimal: Hardcode style
Text(
  'Hello',
  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
)
```

---

## 🎯 Checklist Pembelajaran

- [ ] Memahami konsep Widget
- [ ] Bisa membedakan Stateless vs Stateful Widget
- [ ] Bisa menggunakan Text widget dengan berbagai styling
- [ ] Bisa menggunakan Container untuk layout & styling
- [ ] Memahami Row & Column untuk layout
- [ ] Bisa display Image dari network & assets
- [ ] Bisa menggunakan Icon
- [ ] Bisa membuat berbagai jenis Button
- [ ] Memahami struktur Scaffold & AppBar
- [ ] Memahami Widget Tree dan build method
- [ ] Memahami BuildContext
- [ ] Bisa menggunakan setState() untuk update UI

---

## 📚 Resource Tambahan

1. **Widget Catalog:** [docs.flutter.dev/development/ui/widgets](https://docs.flutter.dev/development/ui/widgets)
2. **Material Icons:** [fonts.google.com/icons](https://fonts.google.com/icons)
3. **Flutter Layout Cheat Sheet:** [medium.com/flutter-community/flutter-layout-cheat-sheet](https://medium.com/flutter-community/flutter-layout-cheat-sheet-5363348d037e)
4. **Widget of the Week (YouTube):** [Flutter YouTube Channel](https://www.youtube.com/playlist?list=PLjxrf2q8roU23XGwz3Km7sQZFTdB996iG)

---

**Next Step: Layouting (Advanced Row/Column, Stack, Expanded, Flexible)! 🚀**
