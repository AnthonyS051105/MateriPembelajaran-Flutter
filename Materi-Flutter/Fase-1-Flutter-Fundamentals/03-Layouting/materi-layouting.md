# Layouting Flutter

## 📋 Daftar Isi

1. [Pengenalan Layouting](#pengenalan-layouting)
2. [Expanded Widget](#expanded-widget)
3. [Flexible Widget](#flexible-widget)
4. [Expanded vs Flexible](#expanded-vs-flexible)
5. [Stack Widget](#stack-widget)
6. [Positioned Widget](#positioned-widget)
7. [Align & Center](#align--center)
8. [AspectRatio & FittedBox](#aspectratio--fittedbox)
9. [Wrap Widget](#wrap-widget)
10. [Spacer Widget](#spacer-widget)
11. [LayoutBuilder](#layoutbuilder)
12. [Best Practices](#best-practices)
13. [Syntax Penting](#syntax-penting)

---

## 🎯 Pengenalan Layouting

### Apa itu Layouting?

**Layouting** adalah proses mengatur posisi dan ukuran widget di layar. Di Flutter, layouting dilakukan dengan menggunakan **Layout Widgets** yang mengontrol bagaimana child widgets ditampilkan.

### Konsep Penting:

**Constraint System** - Flutter menggunakan sistem constraint untuk layout:

1. Parent memberikan **constraint** ke child (min/max width & height)
2. Child memilih **size** sendiri dalam constraint tersebut
3. Parent menempatkan child di posisi tertentu

**Formula:**

```
Constraints go down → Sizes go up → Parent sets position
```

### Analogi Sederhana:

Bayangkan layouting seperti **menyusun barang di rak**:

- **Container** = kotak dengan ukuran tetap
- **Row/Column** = rak horizontal/vertikal
- **Expanded** = barang yang mengisi space kosong
- **Stack** = tumpukan barang (overlap)
- **Positioned** = taruh barang di posisi spesifik

---

## 📏 Expanded Widget

### Pengenalan

**Expanded** adalah widget yang membuat child mengisi **semua space yang tersedia** di dalam Row, Column, atau Flex.

### Basic Syntax:

```dart
Row(
  children: [
    Container(width: 50, color: Colors.red),
    Expanded(
      child: Container(color: Colors.blue),
    ),
    Container(width: 50, color: Colors.green),
  ],
)
```

**Visual:**

```
┌────────────────────────────────┐
│[Red]│    Blue (expanded)   │[Grn]│
└────────────────────────────────┘
```

### Dengan Multiple Expanded:

```dart
Row(
  children: [
    Expanded(
      child: Container(color: Colors.red),
    ),
    Expanded(
      child: Container(color: Colors.blue),
    ),
    Expanded(
      child: Container(color: Colors.green),
    ),
  ],
)
```

**Visual:**

```
┌────────────────────────────────┐
│    Red    │   Blue   │  Green  │
└────────────────────────────────┘
```

**Penjelasan:** Ketiga widget berbagi space secara **equal** (sama rata).

### Flex Property:

**flex** mengontrol **proporsi space** yang diambil widget.

```dart
Row(
  children: [
    Expanded(
      flex: 1,
      child: Container(color: Colors.red),
    ),
    Expanded(
      flex: 2,
      child: Container(color: Colors.blue),
    ),
    Expanded(
      flex: 1,
      child: Container(color: Colors.green),
    ),
  ],
)
```

**Visual:**

```
┌────────────────────────────────┐
│  Red  │     Blue (2x)    │ Grn │
└────────────────────────────────┘
```

**Penjelasan:**

- Total flex = 1 + 2 + 1 = 4
- Red = 1/4 (25%)
- Blue = 2/4 (50%)
- Green = 1/4 (25%)

### Use Cases:

1. **Full width button:**

```dart
Expanded(
  child: ElevatedButton(
    onPressed: () {},
    child: Text('Full Width Button'),
  ),
)
```

2. **Split screen:**

```dart
Column(
  children: [
    Expanded(
      child: Container(color: Colors.red), // Top half
    ),
    Expanded(
      child: Container(color: Colors.blue), // Bottom half
    ),
  ],
)
```

3. **Responsive layout:**

```dart
Row(
  children: [
    Container(width: 100, color: Colors.red), // Fixed sidebar
    Expanded(
      child: Container(color: Colors.blue), // Flexible content
    ),
  ],
)
```

---

## 🔄 Flexible Widget

### Pengenalan

**Flexible** adalah widget yang membuat child **flexible** dalam menggunakan space, tetapi **tidak harus** mengisi semua space tersedia (berbeda dengan Expanded).

### Basic Syntax:

```dart
Row(
  children: [
    Flexible(
      child: Container(
        width: 100,
        color: Colors.red,
      ),
    ),
    Container(width: 50, color: Colors.blue),
  ],
)
```

**Penjelasan:** Red container **bisa** ambil 100px, tapi jika space tidak cukup, akan di-shrink.

### FlexFit Property:

**FlexFit** menentukan bagaimana child fit dalam space:

1. **FlexFit.loose** (default):
   - Child bisa lebih kecil dari space yang tersedia
   - Menggunakan intrinsic size jika muat

```dart
Flexible(
  fit: FlexFit.loose,
  child: Container(width: 100, color: Colors.red),
)
```

2. **FlexFit.tight** (sama dengan Expanded):
   - Child harus mengisi semua space yang tersedia
   - Sama behavior dengan Expanded

```dart
Flexible(
  fit: FlexFit.tight,
  child: Container(color: Colors.red),
)
```

**Note:** `Expanded` sebenarnya adalah `Flexible(fit: FlexFit.tight)`

### Dengan Flex:

```dart
Row(
  children: [
    Flexible(
      flex: 2,
      child: Container(color: Colors.red),
    ),
    Flexible(
      flex: 1,
      child: Container(color: Colors.blue),
    ),
  ],
)
```

### Use Cases:

1. **Responsive text:**

```dart
Flexible(
  child: Text(
    'Long text that should wrap if needed',
    overflow: TextOverflow.ellipsis,
  ),
)
```

2. **Optional space:**

```dart
Row(
  children: [
    Icon(Icons.star),
    Flexible(
      child: Text('Product name that might be long'),
    ),
    Text('\$99'),
  ],
)
```

---

## ⚖️ Expanded vs Flexible

### Perbandingan Detail:

| Aspek                | Expanded             | Flexible                    |
| -------------------- | -------------------- | --------------------------- |
| **FlexFit**          | Always tight         | Loose (default) atau tight  |
| **Size**             | Mengisi semua space  | Bisa lebih kecil dari space |
| **Use Case**         | Fill remaining space | Flexible sizing             |
| **Default Behavior** | Force full size      | Respect child size          |

### Visual Comparison:

**Expanded:**

```dart
Row(
  children: [
    Container(width: 50, color: Colors.red),
    Expanded(
      child: Container(
        width: 100, // Ignored!
        color: Colors.blue,
      ),
    ),
  ],
)
```

```
┌────────────────────────────────┐
│[Red]│  Blue (fills all space)   │
└────────────────────────────────┘
```

**Flexible:**

```dart
Row(
  children: [
    Container(width: 50, color: Colors.red),
    Flexible(
      child: Container(
        width: 100, // Respected if fits
        color: Colors.blue,
      ),
    ),
  ],
)
```

```
┌────────────────────────────────┐
│[Red]│   Blue   │   empty space  │
└────────────────────────────────┘
```

### Kapan Menggunakan?

**Gunakan Expanded jika:**

- Ingin mengisi semua space yang tersedia
- Layout responsive tanpa empty space
- Split screen (equal parts)

**Gunakan Flexible jika:**

- Child punya ukuran preferensi
- Ingin shrink jika space tidak cukup
- Flexible sizing dengan max size

---

## 📚 Stack Widget

### Pengenalan

**Stack** adalah widget yang menyusun children **overlap** (bertumpuk) satu sama lain. Widget di list terakhir berada di **atas**.

### Basic Syntax:

```dart
Stack(
  children: [
    Container(width: 200, height: 200, color: Colors.red),
    Container(width: 150, height: 150, color: Colors.blue),
    Container(width: 100, height: 100, color: Colors.green),
  ],
)
```

**Visual (layer order):**

```
       [Green] ← Top (index 2)
    [Blue]     ← Middle (index 1)
[Red]          ← Bottom (index 0)
```

### Alignment:

```dart
Stack(
  alignment: Alignment.center,
  children: [
    Container(width: 200, height: 200, color: Colors.red),
    Container(width: 100, height: 100, color: Colors.blue),
  ],
)
```

**Penjelasan:** Semua children di-center di dalam Stack.

**Alignment Options:**

- `Alignment.topLeft` / `topCenter` / `topRight`
- `Alignment.centerLeft` / `center` / `centerRight`
- `Alignment.bottomLeft` / `bottomCenter` / `bottomRight`

### Use Cases:

1. **Image with overlay text:**

```dart
Stack(
  children: [
    Image.network('url'),
    Positioned(
      bottom: 16,
      left: 16,
      child: Text(
        'Caption',
        style: TextStyle(color: Colors.white),
      ),
    ),
  ],
)
```

2. **Badge on icon:**

```dart
Stack(
  children: [
    Icon(Icons.notifications, size: 32),
    Positioned(
      right: 0,
      top: 0,
      child: Container(
        padding: EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: Colors.red,
          shape: BoxShape.circle,
        ),
        child: Text('3', style: TextStyle(fontSize: 10)),
      ),
    ),
  ],
)
```

3. **Card with corner badge:**

```dart
Stack(
  children: [
    Container(
      width: 200,
      height: 150,
      color: Colors.blue,
    ),
    Positioned(
      top: 8,
      right: 8,
      child: Container(
        padding: EdgeInsets.all(4),
        color: Colors.red,
        child: Text('NEW'),
      ),
    ),
  ],
)
```

---

## 📍 Positioned Widget

### Pengenalan

**Positioned** adalah widget yang mengontrol **posisi child** di dalam Stack. Hanya bisa digunakan sebagai **direct child dari Stack**.

### Basic Syntax:

```dart
Stack(
  children: [
    Positioned(
      top: 20,
      left: 30,
      child: Container(
        width: 100,
        height: 100,
        color: Colors.red,
      ),
    ),
  ],
)
```

**Penjelasan:**

- `top: 20`: 20px dari atas Stack
- `left: 30`: 30px dari kiri Stack

### Positioning Properties:

```dart
Positioned(
  top: 10,     // Distance from top
  bottom: 10,  // Distance from bottom
  left: 10,    // Distance from left
  right: 10,   // Distance from right
  child: Container(),
)
```

**Note:** Jika set `top` dan `bottom`, height otomatis calculated. Sama untuk `left` dan `right`.

### Positioned.fill:

```dart
Positioned.fill(
  child: Container(color: Colors.red),
)
```

**Penjelasan:** Mengisi seluruh Stack (sama dengan `top: 0, bottom: 0, left: 0, right: 0`).

### Positioned.fill dengan Padding:

```dart
Positioned.fill(
  top: 20,
  bottom: 20,
  left: 20,
  right: 20,
  child: Container(color: Colors.red),
)
```

**Penjelasan:** Fill dengan margin/inset dari edges.

### Visual Examples:

**1. Corner positions:**

```dart
Stack(
  children: [
    // Top Left
    Positioned(
      top: 0,
      left: 0,
      child: Container(width: 50, height: 50, color: Colors.red),
    ),
    // Top Right
    Positioned(
      top: 0,
      right: 0,
      child: Container(width: 50, height: 50, color: Colors.blue),
    ),
    // Bottom Left
    Positioned(
      bottom: 0,
      left: 0,
      child: Container(width: 50, height: 50, color: Colors.green),
    ),
    // Bottom Right
    Positioned(
      bottom: 0,
      right: 0,
      child: Container(width: 50, height: 50, color: Colors.orange),
    ),
  ],
)
```

```
┌─────────────────────────┐
│[Red]           [Blue]   │
│                         │
│                         │
│[Green]        [Orange]  │
└─────────────────────────┘
```

**2. Center with offset:**

```dart
Stack(
  children: [
    Positioned(
      top: 50,
      left: 50,
      child: Container(width: 100, height: 100, color: Colors.blue),
    ),
  ],
)
```

---

## 🎯 Align & Center

### Center Widget

**Center** adalah widget yang meng-center child di parent.

```dart
Center(
  child: Text('Centered Text'),
)
```

**Penjelasan:** Shortcut untuk `Align(alignment: Alignment.center)`

### Align Widget

**Align** adalah widget untuk align child ke posisi tertentu di parent.

```dart
Align(
  alignment: Alignment.topRight,
  child: Icon(Icons.close),
)
```

**Alignment Options:**

- `Alignment.topLeft` = (-1, -1)
- `Alignment.center` = (0, 0)
- `Alignment.bottomRight` = (1, 1)

**Custom Alignment:**

```dart
Align(
  alignment: Alignment(0.5, -0.5),
  // x: 0.5 (between center and right)
  // y: -0.5 (between center and top)
  child: Container(),
)
```

**Coordinate System:**

```
(-1, -1)  (0, -1)  (1, -1)
  TL        TC        TR

(-1,  0)  (0,  0)  (1,  0)
  CL        C         CR

(-1,  1)  (0,  1)  (1,  1)
  BL        BC        BR
```

### Visual Difference:

**Center:**

```
┌─────────────────────────┐
│                         │
│          [Child]        │
│                         │
└─────────────────────────┘
```

**Align (topRight):**

```
┌─────────────────────────┐
│                  [Child]│
│                         │
│                         │
└─────────────────────────┘
```

---

## 📐 AspectRatio & FittedBox

### AspectRatio

**AspectRatio** mempertahankan **aspect ratio** (width:height ratio) child.

```dart
AspectRatio(
  aspectRatio: 16 / 9,
  child: Container(color: Colors.blue),
)
```

**Penjelasan:** Container akan selalu maintain ratio 16:9 (landscape video).

**Common Aspect Ratios:**

- `1 / 1` - Square (1:1)
- `16 / 9` - Widescreen (16:9)
- `4 / 3` - Standard (4:3)
- `3 / 2` - Photo (3:2)

**Use Case:**

```dart
AspectRatio(
  aspectRatio: 1,
  child: Image.network(
    'url',
    fit: BoxFit.cover,
  ),
)
```

**Penjelasan:** Image selalu square meskipun original image tidak square.

### FittedBox

**FittedBox** scale child untuk fit dalam parent sambil maintain aspect ratio.

```dart
FittedBox(
  child: Text(
    'Very Long Text',
    style: TextStyle(fontSize: 50),
  ),
)
```

**Penjelasan:** Text akan di-scale down jika terlalu besar untuk container.

**BoxFit Options:**

- `BoxFit.contain` - Fit dalam parent (maintain ratio)
- `BoxFit.cover` - Cover parent (maintain ratio, bisa crop)
- `BoxFit.fill` - Fill parent (distort ratio)
- `BoxFit.fitWidth` - Fit width
- `BoxFit.fitHeight` - Fit height
- `BoxFit.scaleDown` - Scale down only (never scale up)

**Use Case:**

```dart
Container(
  width: 100,
  height: 100,
  child: FittedBox(
    fit: BoxFit.contain,
    child: Icon(Icons.star, size: 200),
  ),
)
```

**Visual:**

```
Original icon: ★ (200x200)

In 100x100 container with FittedBox:
┌──────────┐
│    ★     │  (scaled to 100x100)
│          │
└──────────┘
```

---

## 🔀 Wrap Widget

### Pengenalan

**Wrap** adalah widget seperti Row/Column, tetapi otomatis **wrap** ke baris/kolom baru jika tidak cukup space.

### Row vs Wrap:

**Row (overflow error):**

```dart
Row(
  children: [
    Chip(label: Text('Tag 1')),
    Chip(label: Text('Tag 2')),
    Chip(label: Text('Tag 3')),
    // ... many more chips (overflow!)
  ],
)
```

**Wrap (auto wrap):**

```dart
Wrap(
  children: [
    Chip(label: Text('Tag 1')),
    Chip(label: Text('Tag 2')),
    Chip(label: Text('Tag 3')),
    // ... many more chips (auto wrap to next line)
  ],
)
```

**Visual:**

```
Row (overflow):
[Tag 1][Tag 2][Tag 3][Tag 4][Tag 5][Ta...  ← overflow!

Wrap (auto wrap):
[Tag 1][Tag 2][Tag 3][Tag 4]
[Tag 5][Tag 6][Tag 7]
```

### Properties:

```dart
Wrap(
  direction: Axis.horizontal,  // or Axis.vertical
  spacing: 8.0,                // Space between items
  runSpacing: 4.0,             // Space between lines
  alignment: WrapAlignment.start,
  children: [...],
)
```

**Penjelasan:**

- `direction`: Horizontal (row-like) atau vertical (column-like)
- `spacing`: Jarak horizontal antar items
- `runSpacing`: Jarak vertical antar lines
- `alignment`: Alignment dalam run (start, center, end, dll)

### Use Cases:

1. **Tags/Chips:**

```dart
Wrap(
  spacing: 8,
  runSpacing: 4,
  children: [
    Chip(label: Text('Flutter')),
    Chip(label: Text('Dart')),
    Chip(label: Text('Mobile')),
    Chip(label: Text('Development')),
  ],
)
```

2. **Action buttons:**

```dart
Wrap(
  spacing: 8,
  children: [
    ElevatedButton(onPressed: () {}, child: Text('Save')),
    ElevatedButton(onPressed: () {}, child: Text('Cancel')),
    ElevatedButton(onPressed: () {}, child: Text('Delete')),
  ],
)
```

3. **Image gallery:**

```dart
Wrap(
  spacing: 4,
  runSpacing: 4,
  children: List.generate(
    20,
    (index) => Container(
      width: 80,
      height: 80,
      color: Colors.blue,
    ),
  ),
)
```

---

## 🚀 Spacer Widget

### Pengenalan

**Spacer** adalah widget yang mengambil **available space** di Row/Column. Sama seperti Expanded dengan empty child.

### Basic Syntax:

```dart
Row(
  children: [
    Text('Left'),
    Spacer(),
    Text('Right'),
  ],
)
```

**Visual:**

```
┌────────────────────────────────┐
│Left            (space)    Right│
└────────────────────────────────┘
```

### Dengan Flex:

```dart
Row(
  children: [
    Text('Start'),
    Spacer(flex: 2),
    Text('Middle'),
    Spacer(flex: 1),
    Text('End'),
  ],
)
```

**Visual:**

```
┌────────────────────────────────┐
│Start    (2x)    Middle (1x) End│
└────────────────────────────────┘
```

### Spacer vs SizedBox:

**SizedBox (fixed space):**

```dart
Row(
  children: [
    Text('Left'),
    SizedBox(width: 20),  // Always 20px
    Text('Right'),
  ],
)
```

**Spacer (flexible space):**

```dart
Row(
  children: [
    Text('Left'),
    Spacer(),  // Takes all available space
    Text('Right'),
  ],
)
```

### Use Cases:

1. **Space between buttons:**

```dart
Row(
  children: [
    ElevatedButton(onPressed: () {}, child: Text('Cancel')),
    Spacer(),
    ElevatedButton(onPressed: () {}, child: Text('Save')),
  ],
)
```

2. **Align to edges:**

```dart
Row(
  children: [
    Icon(Icons.menu),
    Spacer(),
    Icon(Icons.search),
    Icon(Icons.settings),
  ],
)
```

---

## 📊 LayoutBuilder

### Pengenalan

**LayoutBuilder** memberikan informasi **constraint** dari parent, memungkinkan membuat layout responsive.

### Basic Syntax:

```dart
LayoutBuilder(
  builder: (context, constraints) {
    return Container(
      width: constraints.maxWidth * 0.8,
      height: constraints.maxHeight * 0.5,
      color: Colors.blue,
    );
  },
)
```

**Penjelasan:**

- `constraints.maxWidth`: Maximum width dari parent
- `constraints.maxHeight`: Maximum height dari parent
- `constraints.minWidth`: Minimum width
- `constraints.minHeight`: Minimum height

### Responsive Layout:

```dart
LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth > 600) {
      // Tablet/Desktop layout
      return Row(
        children: [
          Expanded(child: Sidebar()),
          Expanded(child: Content()),
        ],
      );
    } else {
      // Mobile layout
      return Column(
        children: [
          Content(),
        ],
      );
    }
  },
)
```

### Use Cases:

1. **Adaptive columns:**

```dart
LayoutBuilder(
  builder: (context, constraints) {
    int columns = constraints.maxWidth > 600 ? 3 : 2;
    return GridView.count(
      crossAxisCount: columns,
      children: [...],
    );
  },
)
```

2. **Dynamic font size:**

```dart
LayoutBuilder(
  builder: (context, constraints) {
    double fontSize = constraints.maxWidth * 0.05;
    return Text(
      'Responsive Text',
      style: TextStyle(fontSize: fontSize),
    );
  },
)
```

3. **Conditional widget:**

```dart
LayoutBuilder(
  builder: (context, constraints) {
    bool showDetails = constraints.maxWidth > 400;
    return Card(
      child: Column(
        children: [
          Text('Title'),
          if (showDetails) Text('Details...'),
        ],
      ),
    );
  },
)
```

---

## ✨ Best Practices

### 1. Gunakan Expanded/Flexible untuk Responsive

**Bad:**

```dart
Row(
  children: [
    Container(width: 300, child: Text('...')),  // Hardcoded width
  ],
)
```

**Good:**

```dart
Row(
  children: [
    Expanded(child: Text('...')),  // Responsive
  ],
)
```

### 2. Hindari Nested Expanded/Flexible

**Bad:**

```dart
Column(
  children: [
    Expanded(
      child: Row(
        children: [
          Expanded(child: Container()),  // ❌ Nested
        ],
      ),
    ),
  ],
)
```

**Good:**

```dart
Column(
  children: [
    Expanded(
      child: Container(),  // ✓ Direct child
    ),
  ],
)
```

### 3. Stack untuk Overlay, Bukan Column/Row

**Bad (for overlay):**

```dart
Column(
  children: [
    Image.network('url'),
    Text('Caption'),  // Below image
  ],
)
```

**Good (for overlay):**

```dart
Stack(
  children: [
    Image.network('url'),
    Positioned(
      bottom: 0,
      child: Text('Caption'),  // On top of image
    ),
  ],
)
```

### 4. Gunakan Spacer untuk Space Distribution

**Bad:**

```dart
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Text('A'),
    Container(width: 50),  // Fixed space
    Text('B'),
  ],
)
```

**Good:**

```dart
Row(
  children: [
    Text('A'),
    Spacer(),  // Flexible space
    Text('B'),
  ],
)
```

### 5. LayoutBuilder untuk Breakpoints

**Good:**

```dart
LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth > 1200) {
      return DesktopLayout();
    } else if (constraints.maxWidth > 600) {
      return TabletLayout();
    } else {
      return MobileLayout();
    }
  },
)
```

### 6. Wrap untuk Auto-wrapping Collections

**Bad (overflow):**

```dart
Row(
  children: tags.map((tag) => Chip(label: Text(tag))).toList(),
)
```

**Good (auto wrap):**

```dart
Wrap(
  spacing: 8,
  children: tags.map((tag) => Chip(label: Text(tag))).toList(),
)
```

---

## 📝 Syntax Penting

### 1. Expanded

```dart
Expanded(
  flex: 1,  // Optional, default: 1
  child: Container(),
)
```

### 2. Flexible

```dart
Flexible(
  flex: 1,  // Optional, default: 1
  fit: FlexFit.loose,  // loose or tight
  child: Container(),
)
```

### 3. Stack

```dart
Stack(
  alignment: Alignment.center,  // Optional
  fit: StackFit.loose,  // loose, expand, passthrough
  clipBehavior: Clip.hardEdge,  // Clip children
  children: [
    // Ordered bottom to top
  ],
)
```

### 4. Positioned

```dart
Positioned(
  top: 10,     // Optional
  bottom: 10,  // Optional
  left: 10,    // Optional
  right: 10,   // Optional
  width: 100,  // Optional (alternative to left+right)
  height: 100, // Optional (alternative to top+bottom)
  child: Container(),
)

// Shortcuts:
Positioned.fill(child: Container())
Positioned.directional(
  textDirection: TextDirection.ltr,
  start: 10,
  end: 10,
  child: Container(),
)
```

### 5. Align

```dart
Align(
  alignment: Alignment.center,
  widthFactor: 2.0,   // Optional: width = child width * factor
  heightFactor: 2.0,  // Optional: height = child height * factor
  child: Container(),
)
```

### 6. AspectRatio

```dart
AspectRatio(
  aspectRatio: 16 / 9,  // width / height
  child: Container(),
)
```

### 7. FittedBox

```dart
FittedBox(
  fit: BoxFit.contain,  // contain, cover, fill, etc.
  alignment: Alignment.center,
  child: Container(),
)
```

### 8. Wrap

```dart
Wrap(
  direction: Axis.horizontal,  // horizontal or vertical
  alignment: WrapAlignment.start,
  spacing: 8.0,      // Main axis spacing
  runSpacing: 4.0,   // Cross axis spacing
  runAlignment: WrapAlignment.start,
  crossAxisAlignment: WrapCrossAlignment.start,
  children: [...],
)
```

### 9. Spacer

```dart
Spacer(
  flex: 1,  // Optional, default: 1
)
```

### 10. LayoutBuilder

```dart
LayoutBuilder(
  builder: (BuildContext context, BoxConstraints constraints) {
    // constraints.maxWidth, maxHeight, minWidth, minHeight
    return Container();
  },
)
```

---

## 🎓 Konsep Tambahan

### 1. MainAxisSize

Untuk Row/Column, `mainAxisSize` mengontrol ukuran di main axis:

```dart
Column(
  mainAxisSize: MainAxisSize.min,  // or max
  children: [...],
)
```

- `MainAxisSize.max` - Take all available space (default)
- `MainAxisSize.min` - Take only necessary space

### 2. CrossAxisAlignment.stretch

Force children untuk stretch di cross axis:

```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    ElevatedButton(
      onPressed: () {},
      child: Text('Full Width'),
    ),
  ],
)
```

### 3. Stack with IndexedStack

**IndexedStack** hanya show satu child at a time (by index):

```dart
IndexedStack(
  index: currentIndex,
  children: [
    Page1(),
    Page2(),
    Page3(),
  ],
)
```

**Use Case:** Bottom navigation tanpa rebuild pages.

### 4. Intrinsic Width/Height

**IntrinsicWidth** membuat children punya width yang sama:

```dart
IntrinsicWidth(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text('Short'),
      Text('Very Long Text Here'),
    ],
  ),
)
```

**Warning:** Expensive, hindari jika mungkin.

### 5. Baseline Alignment

Align children berdasarkan text baseline:

```dart
Row(
  crossAxisAlignment: CrossAxisAlignment.baseline,
  textBaseline: TextBaseline.alphabetic,
  children: [
    Text('Small', style: TextStyle(fontSize: 12)),
    Text('LARGE', style: TextStyle(fontSize: 48)),
  ],
)
```

---

## 🎯 Checklist Pembelajaran

- [ ] Memahami constraint system Flutter
- [ ] Bisa menggunakan Expanded untuk fill space
- [ ] Bisa menggunakan flex untuk proportional sizing
- [ ] Memahami perbedaan Expanded vs Flexible
- [ ] Bisa menggunakan Stack untuk overlap widgets
- [ ] Bisa menggunakan Positioned untuk posisi absolute
- [ ] Bisa menggunakan Align & Center
- [ ] Memahami AspectRatio untuk maintain ratio
- [ ] Bisa menggunakan FittedBox untuk scale content
- [ ] Bisa menggunakan Wrap untuk auto-wrapping
- [ ] Bisa menggunakan Spacer untuk flexible spacing
- [ ] Bisa menggunakan LayoutBuilder untuk responsive layout
- [ ] Memahami best practices layouting

---

## 📚 Resource Tambahan

1. **Understanding Constraints:** [docs.flutter.dev/development/ui/layout/constraints](https://docs.flutter.dev/development/ui/layout/constraints)
2. **Layout Cheat Sheet:** [medium.com/flutter-community/flutter-layout-cheat-sheet](https://medium.com/flutter-community/flutter-layout-cheat-sheet-5363348d037e)
3. **Box Constraints:** [api.flutter.dev/flutter/rendering/BoxConstraints-class.html](https://api.flutter.dev/flutter/rendering/BoxConstraints-class.html)
4. **Stack & Positioned:** [api.flutter.dev/flutter/widgets/Stack-class.html](https://api.flutter.dev/flutter/widgets/Stack-class.html)

---

**Next Step: State Management Dasar (setState, StatefulWidget)! 🚀**
