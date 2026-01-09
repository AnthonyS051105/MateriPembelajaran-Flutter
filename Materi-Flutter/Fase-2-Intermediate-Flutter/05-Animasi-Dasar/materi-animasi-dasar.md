# Animasi Dasar Flutter

## 📚 DAFTAR ISI LENGKAP

### **BAGIAN 1: Konsep Dasar Animasi**

1.1. Apa itu Animasi di Flutter?  
1.2. Kenapa Animasi Penting?  
1.3. Jenis-jenis Animasi di Flutter  
1.4. Animation Framework Overview  
1.5. 60 FPS dan Performance

### **BAGIAN 2: AnimationController**

2.1. Apa itu AnimationController?  
2.2. Cara Membuat AnimationController  
2.3. Properties dan Methods  
2.4. Lifecycle Management  
2.5. Multiple Controllers  
2.6. Best Practices

### **BAGIAN 3: Tween (In-Between)**

3.1. Konsep Tween  
3.2. Built-in Tweens

- Tween<double>
- ColorTween
- SizeTween
- AlignmentTween
- DecorationTween  
  3.3. Custom Tween  
  3.4. TweenSequence  
  3.5. Chaining Tweens

### **BAGIAN 4: Curves (Easing)**

4.1. Apa itu Curves?  
4.2. Built-in Curves  
4.3. Curves Comparison  
4.4. CurvedAnimation  
4.5. Custom Curves

### **BAGIAN 5: Implicit Animations** ⭐

5.1. Apa itu Implicit Animations?  
5.2. AnimatedContainer  
5.3. AnimatedOpacity  
5.4. AnimatedPositioned  
5.5. AnimatedAlign  
5.6. AnimatedPadding  
5.7. AnimatedDefaultTextStyle  
5.8. AnimatedCrossFade  
5.9. AnimatedSwitcher  
5.10. TweenAnimationBuilder

### **BAGIAN 6: Explicit Animations** ⭐

6.1. Apa itu Explicit Animations?  
6.2. AnimatedBuilder  
6.3. FadeTransition  
6.4. ScaleTransition  
6.5. SlideTransition  
6.6. RotationTransition  
6.7. PositionedTransition  
6.8. Custom Transitions

### **BAGIAN 7: Hero Animations**

7.1. Apa itu Hero Animation?  
7.2. Cara Implementasi  
7.3. Custom Flight  
7.4. Best Practices

### **BAGIAN 8: Advanced Topics**

8.1. Staggered Animations  
8.2. Physics-Based Animations  
8.3. AnimatedList  
8.4. AnimatedSize  
8.5. Performance Optimization

### **BAGIAN 9: Best Practices & Tips**

9.1. Kapan Pakai Implicit vs Explicit  
9.2. Performance Tips  
9.3. Common Mistakes  
9.4. Testing Animations  
9.5. Cheat Sheet

---

## 📖 BAGIAN 1: Konsep Dasar Animasi

### 1.1. Apa itu Animasi di Flutter?

Animasi adalah **perubahan visual secara bertahap** dari satu state ke state lain dalam periode waktu tertentu.

**Permisalan:**
Bayangkan kamu punya bola yang ada di posisi kiri layar, dan ingin memindahkannya ke kanan:

- **Tanpa animasi:** Bola langsung "teleport" dari kiri ke kanan (instant)
- **Dengan animasi:** Bola bergerak smooth dari kiri ke kanan dalam 1 detik

```dart
// Tanpa animasi
setState(() {
  position = 300; // Langsung jump
});

// Dengan animasi
// Position berubah dari 0 → 50 → 100 → 150 → ... → 300
// Secara bertahap dalam 1 detik (60 frame)
```

### 1.2. Kenapa Animasi Penting?

1. **User Experience** ✨

   - Membuat aplikasi terasa smooth dan responsive
   - Memberikan feedback visual ke user
   - Membuat transisi terasa natural

2. **User Guidance** 🎯

   - Mengarahkan perhatian user
   - Menunjukkan hubungan antar elemen
   - Menjelaskan perubahan state

3. **Professionalism** 💼
   - App terlihat lebih polished
   - Meningkatkan perceived performance
   - Stand out dari kompetitor

**Example:**

```
Login Button Animation:
1. User tap button
2. Button scale down sedikit (feedback)
3. Loading spinner muncul dengan fade in
4. Jika sukses, checkmark muncul dengan scale + rotate
5. Navigate ke home dengan slide transition

Tanpa animasi = Terasa robotic dan abrupt
Dengan animasi = Terasa smooth dan intentional
```

### 1.3. Jenis-jenis Animasi di Flutter

Flutter memiliki 2 kategori utama animasi:

#### **A. Implicit Animations** (Mudah, Otomatis)

Widget yang **otomatis** meng-animate perubahan property.

**Karakteristik:**

- ✅ Sangat mudah digunakan
- ✅ Tidak perlu AnimationController
- ✅ Good for simple animations
- ⚠️ Less control

**Example:**

```dart
AnimatedContainer(
  duration: Duration(seconds: 1),
  width: _isExpanded ? 200 : 100,
  height: _isExpanded ? 200 : 100,
  color: _isExpanded ? Colors.blue : Colors.red,
  // Otomatis animate perubahan width, height, color!
)
```

#### **B. Explicit Animations** (Advanced, Manual Control)

Animasi yang kamu **control manual** menggunakan AnimationController.

**Karakteristik:**

- ✅ Full control
- ✅ Complex animations
- ✅ Reusable
- ⚠️ Lebih kompleks

**Example:**

```dart
AnimationController controller = AnimationController(
  duration: Duration(seconds: 2),
  vsync: this,
);

Animation<double> animation = Tween<double>(
  begin: 0,
  end: 300,
).animate(controller);

controller.forward(); // Start animation
```

**Perbandingan:**

| Aspect     | Implicit          | Explicit          |
| ---------- | ----------------- | ----------------- |
| Complexity | ⭐ Easy           | ⭐⭐⭐ Complex    |
| Control    | Limited           | Full control      |
| Use Case   | Simple changes    | Complex sequences |
| Code       | Minimal           | More code         |
| Example    | AnimatedContainer | AnimatedBuilder   |

### 1.4. Animation Framework Overview

Flutter animation framework terdiri dari beberapa komponen utama:

```
┌─────────────────────────────────────────────────┐
│                ANIMATION FRAMEWORK              │
├─────────────────────────────────────────────────┤
│                                                 │
│  ┌──────────────────────────────────────┐      │
│  │   AnimationController               │      │
│  │   - Controls timing                  │      │
│  │   - forward(), reverse(), repeat()   │      │
│  └──────────────────────────────────────┘      │
│                     │                           │
│                     ▼                           │
│  ┌──────────────────────────────────────┐      │
│  │   Tween                              │      │
│  │   - Defines range (begin → end)      │      │
│  │   - Tween<double>, ColorTween, etc   │      │
│  └──────────────────────────────────────┘      │
│                     │                           │
│                     ▼                           │
│  ┌──────────────────────────────────────┐      │
│  │   Curve                              │      │
│  │   - Defines easing                   │      │
│  │   - linear, easeIn, bounceOut, etc   │      │
│  └──────────────────────────────────────┘      │
│                     │                           │
│                     ▼                           │
│  ┌──────────────────────────────────────┐      │
│  │   Animation<T>                       │      │
│  │   - Current value                    │      │
│  │   - Listeners                        │      │
│  └──────────────────────────────────────┘      │
│                     │                           │
│                     ▼                           │
│  ┌──────────────────────────────────────┐      │
│  │   Widget                             │      │
│  │   - AnimatedBuilder, Transitions     │      │
│  │   - Rebuilds on animation changes    │      │
│  └──────────────────────────────────────┘      │
│                                                 │
└─────────────────────────────────────────────────┘
```

**Workflow:**

```
1. AnimationController → Mengatur waktu (0.0 → 1.0)
2. Tween → Mapping nilai (0.0 → 100, atau Colors.red → Colors.blue)
3. Curve → Easing (linear, easeIn, bounceOut)
4. Animation → Hasil akhir yang bisa digunakan
5. Widget → UI yang di-rebuild
```

### 1.5. 60 FPS dan Performance

Flutter merender animasi pada **60 FPS** (Frame Per Second).

**Apa artinya?**

- Dalam 1 detik, Flutter menggambar ulang layar 60 kali
- 1 frame = 1/60 detik ≈ 16.67 ms
- Setiap frame, animation value di-update

**Example:**

```dart
// Animasi 1 detik dari 0 → 100
Duration: 1 second
FPS: 60

Frame progression:
Frame 1:  value = 0.0     (0 ms)
Frame 2:  value = 1.67    (16.67 ms)
Frame 3:  value = 3.33    (33.33 ms)
...
Frame 60: value = 100.0   (1000 ms)
```

**Performance Tips:**

```dart
✅ DO:
- Use const constructors where possible
- Minimize widget rebuilds
- Use RepaintBoundary for complex animations
- Profile with DevTools

❌ DON'T:
- Heavy computation in build()
- Animate too many widgets simultaneously
- Ignore jank warnings
```

---

## 📖 BAGIAN 2: AnimationController

### 2.1. Apa itu AnimationController?

**AnimationController** adalah objek yang **mengontrol waktu** (timing) dari animasi.

**Permisalan:**
Bayangkan AnimationController seperti **stopwatch** yang:

- Dimulai dari 0.0
- Berjalan sampai 1.0
- Bisa di-play, pause, reverse, repeat
- Mengupdate nilai setiap frame (60x per detik)

```dart
// AnimationController menghasilkan nilai dari 0.0 → 1.0
// Dalam duration yang ditentukan

Duration: 2 seconds
FPS: 60

Time:   0s    0.5s   1.0s   1.5s   2.0s
Value:  0.0 → 0.25 → 0.5 → 0.75 → 1.0
```

**Karakteristik:**

- ✅ Nilai output: **0.0 - 1.0** (normalized)
- ✅ Kontrol manual: `forward()`, `reverse()`, `repeat()`
- ✅ Listen perubahan: `addListener()`, `addStatusListener()`
- ⚠️ Harus **dispose()** untuk avoid memory leak

### 2.2. Cara Membuat AnimationController

#### **Step 1: Extends dengan SingleTickerProviderStateMixin**

```dart
class _MyWidgetState extends State<MyWidget>
    with SingleTickerProviderStateMixin {
  // ✅ SingleTickerProviderStateMixin required untuk vsync
}
```

**Kenapa perlu mixin?**

- `vsync` parameter butuh `TickerProvider`
- Mixin ini menyediakan ticker untuk sync dengan frame rate
- Otomatis pause animasi saat widget tidak visible (performance!)

**Multiple controllers?** Gunakan `TickerProviderStateMixin`:

```dart
class _MyWidgetState extends State<MyWidget>
    with TickerProviderStateMixin {
  // Untuk 2+ AnimationController
}
```

#### **Step 2: Declare Controller**

```dart
class _MyWidgetState extends State<MyWidget>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    // Buat AnimationController
    _controller = AnimationController(
      duration: const Duration(seconds: 2),  // Durasi animasi
      vsync: this,                           // Untuk sync dengan frame
    );
  }
}
```

#### **Step 3: Dispose Controller**

```dart
@override
void dispose() {
  _controller.dispose();  // ⚠️ WAJIB! Prevent memory leak
  super.dispose();
}
```

**Complete Example:**

```dart
class MyAnimatedWidget extends StatefulWidget {
  const MyAnimatedWidget({super.key});

  @override
  State<MyAnimatedWidget> createState() => _MyAnimatedWidgetState();
}

class _MyAnimatedWidgetState extends State<MyAnimatedWidget>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(); // Your animated widget here
  }
}
```

### 2.3. Properties dan Methods

#### **A. Properties (Read)**

```dart
// Current value (0.0 - 1.0)
double value = _controller.value;

// Animation status
AnimationStatus status = _controller.status;
// - AnimationStatus.dismissed  → value = 0.0
// - AnimationStatus.forward    → animating forward
// - AnimationStatus.reverse    → animating backward
// - AnimationStatus.completed  → value = 1.0

// Duration
Duration duration = _controller.duration!;

// Lower and upper bounds
double lowerBound = _controller.lowerBound; // default: 0.0
double upperBound = _controller.upperBound; // default: 1.0

// Is animating?
bool isAnimating = _controller.isAnimating;
```

#### **B. Control Methods**

```dart
// ══════════════════════════════════════════════════════
// FORWARD: Animate dari current value → upperBound (1.0)
// ══════════════════════════════════════════════════════
TickerFuture future = _controller.forward();

// Dengan callback saat selesai
_controller.forward().then((_) {
  print('Animation completed!');
});

// Dari value tertentu
_controller.forward(from: 0.5); // Start dari 0.5

// ══════════════════════════════════════════════════════
// REVERSE: Animate dari current value → lowerBound (0.0)
// ══════════════════════════════════════════════════════
_controller.reverse();

// Dari value tertentu
_controller.reverse(from: 1.0); // Start dari 1.0

// ══════════════════════════════════════════════════════
// REPEAT: Animate berulang-ulang
// ══════════════════════════════════════════════════════
_controller.repeat();

// Repeat dengan reverse (bounce effect)
_controller.repeat(reverse: true);
// 0.0 → 1.0 → 0.0 → 1.0 → 0.0 ...

// Repeat limited times
_controller.repeat(
  reverse: true,
  min: 0.2,    // Start dari 0.2
  max: 0.8,    // End di 0.8
  period: Duration(seconds: 1),
);

// ══════════════════════════════════════════════════════
// STOP: Stop animasi
// ══════════════════════════════════════════════════════
_controller.stop();

// ══════════════════════════════════════════════════════
// RESET: Reset ke lowerBound (0.0)
// ══════════════════════════════════════════════════════
_controller.reset();

// ══════════════════════════════════════════════════════
// ANIMATETO: Animate ke value tertentu
// ══════════════════════════════════════════════════════
_controller.animateTo(
  0.5,  // Target value
  duration: Duration(milliseconds: 500),
  curve: Curves.easeInOut,
);

// ══════════════════════════════════════════════════════
// ANIMATEBACK: Animate kembali ke value tertentu
// ══════════════════════════════════════════════════════
_controller.animateBack(
  0.2,  // Target value
  duration: Duration(milliseconds: 300),
);
```

#### **C. Listeners**

```dart
// ══════════════════════════════════════════════════════
// VALUE LISTENER: Called setiap frame (60x per detik)
// ══════════════════════════════════════════════════════
_controller.addListener(() {
  print('Current value: ${_controller.value}');
  setState(() {}); // Rebuild UI
});

// Remove listener
_controller.removeListener(listenerFunction);

// ══════════════════════════════════════════════════════
// STATUS LISTENER: Called saat status berubah
// ══════════════════════════════════════════════════════
_controller.addStatusListener((status) {
  if (status == AnimationStatus.completed) {
    print('Animation completed!');
    _controller.reverse(); // Auto reverse
  } else if (status == AnimationStatus.dismissed) {
    print('Animation dismissed!');
    _controller.forward(); // Auto forward
  }
});

// Remove status listener
_controller.removeStatusListener(statusListenerFunction);
```

**Example: Auto-Repeat dengan Status Listener**

```dart
@override
void initState() {
  super.initState();

  _controller = AnimationController(
    duration: const Duration(seconds: 1),
    vsync: this,
  );

  // Auto repeat with reverse
  _controller.addStatusListener((status) {
    if (status == AnimationStatus.completed) {
      _controller.reverse();
    } else if (status == AnimationStatus.dismissed) {
      _controller.forward();
    }
  });

  // Start animation
  _controller.forward();
}
```

### 2.4. Lifecycle Management

```dart
class _MyWidgetState extends State<MyWidget>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    // 1️⃣ CREATE controller
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    // 2️⃣ ADD listeners (optional)
    _controller.addListener(() {
      setState(() {}); // Rebuild on every frame
    });

    // 3️⃣ START animation (optional)
    _controller.forward();
  }

  @override
  void dispose() {
    // 4️⃣ DISPOSE controller (MANDATORY!)
    _controller.dispose();
    super.dispose();
  }
}
```

**Common Patterns:**

```dart
// Pattern 1: Start on button press
ElevatedButton(
  onPressed: () {
    _controller.forward();
  },
  child: Text('Animate'),
)

// Pattern 2: Toggle animation
void _toggleAnimation() {
  if (_controller.status == AnimationStatus.completed) {
    _controller.reverse();
  } else {
    _controller.forward();
  }
}

// Pattern 3: Repeat forever
@override
void initState() {
  super.initState();
  _controller = AnimationController(
    duration: Duration(seconds: 2),
    vsync: this,
  )..repeat(); // Start repeating immediately
}
```

### 2.5. Multiple Controllers

Untuk animasi kompleks dengan multiple timing:

```dart
class _MyWidgetState extends State<MyWidget>
    with TickerProviderStateMixin {  // ⚠️ Bukan Single!

  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _rotateController;

  @override
  void initState() {
    super.initState();

    // Fade animation: 1 second
    _fadeController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    // Slide animation: 1.5 seconds
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Rotate animation: 2 seconds
    _rotateController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    // Start all together
    _fadeController.forward();
    _slideController.forward();
    _rotateController.forward();
  }

  @override
  void dispose() {
    // Dispose all controllers
    _fadeController.dispose();
    _slideController.dispose();
    _rotateController.dispose();
    super.dispose();
  }
}
```

**Staggered Animation Example:**

```dart
void _startStaggeredAnimation() async {
  // Start animations dengan delay
  _fadeController.forward();

  await Future.delayed(Duration(milliseconds: 200));
  _slideController.forward();

  await Future.delayed(Duration(milliseconds: 200));
  _rotateController.forward();
}
```

### 2.6. Best Practices

#### ✅ **DO's**

```dart
// ✅ Always dispose
@override
void dispose() {
  _controller.dispose();
  super.dispose();
}

// ✅ Use cascade operator untuk chaining
_controller = AnimationController(
  duration: Duration(seconds: 2),
  vsync: this,
)..repeat()  // Langsung repeat setelah create
 ..addListener(() => setState(() {}));

// ✅ Check isDisposed sebelum use (jika async)
if (!_controller.isAnimating && mounted) {
  _controller.forward();
}

// ✅ Use late untuk non-nullable
late AnimationController _controller;

// ✅ Set meaningful durations
_controller = AnimationController(
  duration: const Duration(milliseconds: 300), // Short & snappy
  vsync: this,
);
```

#### ❌ **DON'T's**

```dart
// ❌ Lupa dispose
@override
void dispose() {
  // Missing: _controller.dispose();
  super.dispose();
}

// ❌ Create controller di build()
@override
Widget build(BuildContext context) {
  // ❌ BAD! Will create new controller every rebuild
  final controller = AnimationController(...);
  return Container();
}

// ❌ Hardcode vsync
AnimationController(
  vsync: this,  // ❌ Tanpa mixin
);

// ❌ Forget to call setState() in listener
_controller.addListener(() {
  // ❌ UI won't update!
  print(_controller.value);
});
```

#### 🎯 **Performance Tips**

```dart
// 1. Use const where possible
_controller = AnimationController(
  duration: const Duration(seconds: 2),  // ✅ const
  vsync: this,
);

// 2. Remove listeners when not needed
@override
void dispose() {
  _controller.removeListener(_onAnimationUpdate);
  _controller.dispose();
  super.dispose();
}

// 3. Avoid setState() on every frame if possible
// Use AnimatedBuilder instead (will cover later)

// 4. Set appropriate lowerBound/upperBound
_controller = AnimationController(
  lowerBound: 0.2,  // Start dari 0.2
  upperBound: 0.8,  // End di 0.8
  vsync: this,
);
```

#### 📋 **Cheat Sheet: Common Patterns**

```dart
// Pattern 1: Simple fade in
_controller = AnimationController(
  duration: Duration(milliseconds: 300),
  vsync: this,
)..forward();

// Pattern 2: Bounce effect
_controller = AnimationController(
  duration: Duration(seconds: 1),
  vsync: this,
)..repeat(reverse: true);

// Pattern 3: Pulse effect
_controller = AnimationController(
  duration: Duration(milliseconds: 1500),
  lowerBound: 0.8,
  upperBound: 1.0,
  vsync: this,
)..repeat(reverse: true);

// Pattern 4: One-shot animation
_controller.forward().then((_) {
  // Animation completed
  Navigator.pop(context);
});

// Pattern 5: Toggle on tap
void _handleTap() {
  if (_controller.isCompleted) {
    _controller.reverse();
  } else {
    _controller.forward();
  }
}
```

---

## 📖 BAGIAN 3: Tween (In-Between)

### 3.1. Konsep Tween

**Tween** adalah singkatan dari **"in-between"** - objek yang melakukan **interpolasi** antara dua nilai.

**Permisalan:**
Bayangkan kamu punya:

- Start point: 0
- End point: 100
- AnimationController value: 0.5 (50%)

Tween akan calculate nilai tengah: **50**

```dart
AnimationController: 0.0 → 0.25 → 0.5 → 0.75 → 1.0
Tween(0, 100):       0   →  25  → 50  →  75  → 100
```

**Kenapa perlu Tween?**

- AnimationController hanya output **0.0 - 1.0**
- Tween convert ke **range yang kita butuhkan**
- Bisa interpolate any type: double, Color, Size, Offset, dll

**Formula:**

```
output = begin + (end - begin) × controller.value

Example:
begin = 0, end = 100, controller.value = 0.3
output = 0 + (100 - 0) × 0.3 = 30
```

### 3.2. Built-in Tweens

Flutter menyediakan banyak built-in Tween untuk berbagai tipe data.

#### **A. Tween\<double\>** (Paling umum)

Interpolasi antara dua angka.

```dart
// Create controller
final controller = AnimationController(
  duration: Duration(seconds: 2),
  vsync: this,
);

// Create Tween<double>
final Animation<double> animation = Tween<double>(
  begin: 0.0,
  end: 300.0,
).animate(controller);

// Use in widget
Container(
  width: animation.value,  // 0.0 → 300.0
  height: animation.value,
  color: Colors.blue,
)
```

**Common use cases:**

```dart
// Width/Height
Tween<double>(begin: 50, end: 200)

// Opacity
Tween<double>(begin: 0.0, end: 1.0)

// Rotation (radians)
Tween<double>(begin: 0, end: 2 * pi)

// Scale
Tween<double>(begin: 0.5, end: 1.5)

// Position
Tween<double>(begin: -100, end: 100)
```

#### **B. ColorTween**

Interpolasi antara dua warna.

```dart
final Animation<Color?> colorAnimation = ColorTween(
  begin: Colors.red,
  end: Colors.blue,
).animate(controller);

// Controller value progression:
// 0.0  → Colors.red
// 0.25 → Colors.red + 25% towards blue (purple-ish)
// 0.5  → Purple
// 0.75 → Blue-ish
// 1.0  → Colors.blue

// Use in widget
Container(
  color: colorAnimation.value,
)
```

**Example: Rainbow animation**

```dart
// Can't chain colors directly, but can create sequence
final colorAnimation = TweenSequence<Color?>([
  TweenSequenceItem(
    tween: ColorTween(begin: Colors.red, end: Colors.orange),
    weight: 1,
  ),
  TweenSequenceItem(
    tween: ColorTween(begin: Colors.orange, end: Colors.yellow),
    weight: 1,
  ),
  TweenSequenceItem(
    tween: ColorTween(begin: Colors.yellow, end: Colors.green),
    weight: 1,
  ),
  TweenSequenceItem(
    tween: ColorTween(begin: Colors.green, end: Colors.blue),
    weight: 1,
  ),
]).animate(controller);
```

#### **C. SizeTween**

Interpolasi antara dua Size objects.

```dart
final Animation<Size?> sizeAnimation = SizeTween(
  begin: Size(100, 100),
  end: Size(300, 200),
).animate(controller);

// Use in widget
Container(
  width: sizeAnimation.value!.width,   // 100 → 300
  height: sizeAnimation.value!.height, // 100 → 200
)
```

#### **D. AlignmentTween**

Interpolasi antara dua Alignment.

```dart
final Animation<Alignment?> alignAnimation = AlignmentTween(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
).animate(controller);

// Use in widget
Align(
  alignment: alignAnimation.value!,
  child: Container(
    width: 50,
    height: 50,
    color: Colors.blue,
  ),
)
```

**Common alignments:**

```dart
AlignmentTween(
  begin: Alignment.centerLeft,   // Kiri
  end: Alignment.centerRight,    // Kanan
)

AlignmentTween(
  begin: Alignment.topCenter,    // Atas
  end: Alignment.bottomCenter,   // Bawah
)

AlignmentTween(
  begin: Alignment(-1, -1),      // Custom: top-left
  end: Alignment(1, 1),          // Custom: bottom-right
)
```

#### **E. DecorationTween**

Interpolasi antara dua BoxDecoration.

```dart
final Animation<Decoration?> decorationAnimation = DecorationTween(
  begin: BoxDecoration(
    color: Colors.blue,
    borderRadius: BorderRadius.circular(0),
    boxShadow: [],
  ),
  end: BoxDecoration(
    color: Colors.red,
    borderRadius: BorderRadius.circular(50),
    boxShadow: [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 10,
        offset: Offset(0, 5),
      ),
    ],
  ),
).animate(controller);

// Use in DecoratedBox
DecoratedBox(
  decoration: decorationAnimation.value!,
  child: Container(width: 100, height: 100),
)
```

#### **F. Offset Tween (Position)**

```dart
final Animation<Offset> offsetAnimation = Tween<Offset>(
  begin: Offset.zero,        // (0, 0)
  end: Offset(1.0, 0.0),     // (1.0, 0.0) = slide right
).animate(controller);

// Use with SlideTransition
SlideTransition(
  position: offsetAnimation,
  child: Container(
    width: 100,
    height: 100,
    color: Colors.blue,
  ),
)
```

**Common offsets:**

```dart
// Slide from left
Tween<Offset>(begin: Offset(-1, 0), end: Offset.zero)

// Slide from right
Tween<Offset>(begin: Offset(1, 0), end: Offset.zero)

// Slide from top
Tween<Offset>(begin: Offset(0, -1), end: Offset.zero)

// Slide from bottom
Tween<Offset>(begin: Offset(0, 1), end: Offset.zero)
```

#### **G. BorderRadiusTween**

```dart
final Animation<BorderRadius?> borderAnimation = BorderRadiusTween(
  begin: BorderRadius.circular(0),
  end: BorderRadius.circular(50),
).animate(controller);

// Container with square → circle
Container(
  width: 100,
  height: 100,
  decoration: BoxDecoration(
    color: Colors.blue,
    borderRadius: borderAnimation.value,
  ),
)
```

#### **H. EdgeInsetsTween**

```dart
final Animation<EdgeInsets?> paddingAnimation = EdgeInsetsTween(
  begin: EdgeInsets.all(8),
  end: EdgeInsets.all(32),
).animate(controller);

// Animated padding
Padding(
  padding: paddingAnimation.value!,
  child: Container(color: Colors.blue),
)
```

#### **📋 Tween Quick Reference**

| Tween Type          | Begin/End Type | Use Case                          |
| ------------------- | -------------- | --------------------------------- |
| `Tween<double>`     | double         | Size, position, opacity, rotation |
| `ColorTween`        | Color          | Background, text, border colors   |
| `SizeTween`         | Size           | Width & height together           |
| `AlignmentTween`    | Alignment      | Position within container         |
| `DecorationTween`   | BoxDecoration  | Complex decoration changes        |
| `Tween<Offset>`     | Offset         | Slide transitions                 |
| `BorderRadiusTween` | BorderRadius   | Shape morphing                    |
| `EdgeInsetsTween`   | EdgeInsets     | Padding, margin                   |
| `TextStyleTween`    | TextStyle      | Font size, weight, color          |
| `Matrix4Tween`      | Matrix4        | 3D transforms                     |

### 3.3. Custom Tween

Anda bisa membuat Tween sendiri untuk tipe data apapun!

**Structure:**

```dart
class MyTween<T> extends Tween<T> {
  MyTween({required T begin, required T end})
      : super(begin: begin, end: end);

  @override
  T lerp(double t) {
    // t adalah controller value (0.0 - 1.0)
    // Return interpolated value
  }
}
```

**Example 1: IntTween**

```dart
class IntTween extends Tween<int> {
  IntTween({required int begin, required int end})
      : super(begin: begin, end: end);

  @override
  int lerp(double t) {
    // Linear interpolation
    return (begin! + (end! - begin!) * t).round();
  }
}

// Usage
final counterAnimation = IntTween(
  begin: 0,
  end: 100,
).animate(controller);

// Display integer counter
Text('${counterAnimation.value}'); // 0, 1, 2, ..., 100
```

**Example 2: FontWeightTween**

```dart
class FontWeightTween extends Tween<FontWeight> {
  FontWeightTween({required FontWeight begin, required FontWeight end})
      : super(begin: begin, end: end);

  @override
  FontWeight lerp(double t) {
    // Convert FontWeight to int (100-900)
    final beginValue = begin!.index * 100 + 100;
    final endValue = end!.index * 100 + 100;

    // Interpolate
    final value = (beginValue + (endValue - beginValue) * t).round();

    // Convert back to FontWeight
    return FontWeight.values[(value ~/ 100) - 1];
  }
}

// Usage
final fontWeightAnimation = FontWeightTween(
  begin: FontWeight.w300,
  end: FontWeight.w900,
).animate(controller);

Text(
  'Animated Text',
  style: TextStyle(fontWeight: fontWeightAnimation.value),
)
```

**Example 3: PointTween (Custom class)**

```dart
class Point {
  final double x;
  final double y;

  Point(this.x, this.y);
}

class PointTween extends Tween<Point> {
  PointTween({required Point begin, required Point end})
      : super(begin: begin, end: end);

  @override
  Point lerp(double t) {
    return Point(
      begin!.x + (end!.x - begin!.x) * t,
      begin!.y + (end!.y - begin!.y) * t,
    );
  }
}

// Usage
final pointAnimation = PointTween(
  begin: Point(0, 0),
  end: Point(300, 200),
).animate(controller);

// Move object along path
Positioned(
  left: pointAnimation.value.x,
  top: pointAnimation.value.y,
  child: Container(width: 50, height: 50, color: Colors.blue),
)
```

### 3.4. TweenSequence

**TweenSequence** memungkinkan kamu membuat **sequence of tweens** - animasi multi-stage.

**Example: Traffic Light**

```dart
final colorAnimation = TweenSequence<Color?>([
  // Stage 1: Red (0.0 - 0.33)
  TweenSequenceItem(
    tween: ColorTween(begin: Colors.red, end: Colors.red),
    weight: 1,
  ),
  // Stage 2: Yellow (0.33 - 0.66)
  TweenSequenceItem(
    tween: ColorTween(begin: Colors.yellow, end: Colors.yellow),
    weight: 1,
  ),
  // Stage 3: Green (0.66 - 1.0)
  TweenSequenceItem(
    tween: ColorTween(begin: Colors.green, end: Colors.green),
    weight: 1,
  ),
]).animate(controller);

// Total weight = 3
// Each stage gets 1/3 of animation time
```

**Example: Bounce Animation**

```dart
final bounceAnimation = TweenSequence<double>([
  // Stage 1: Rise (0.0 - 0.4)
  TweenSequenceItem(
    tween: Tween<double>(begin: 0, end: -100),
    weight: 2,
  ),
  // Stage 2: Fall (0.4 - 0.8)
  TweenSequenceItem(
    tween: Tween<double>(begin: -100, end: 0),
    weight: 2,
  ),
  // Stage 3: Small bounce (0.8 - 0.9)
  TweenSequenceItem(
    tween: Tween<double>(begin: 0, end: -30),
    weight: 0.5,
  ),
  // Stage 4: Settle (0.9 - 1.0)
  TweenSequenceItem(
    tween: Tween<double>(begin: -30, end: 0),
    weight: 0.5,
  ),
]).animate(controller);

// Use for transform
Transform.translate(
  offset: Offset(0, bounceAnimation.value),
  child: Container(width: 50, height: 50, color: Colors.blue),
)
```

**Weight calculation:**

```dart
TweenSequence([
  TweenSequenceItem(tween: ..., weight: 2),  // 40% (2/5)
  TweenSequenceItem(tween: ..., weight: 3),  // 60% (3/5)
]);

Total weight = 2 + 3 = 5
Item 1: 2/5 = 0.4 → covers 0.0 - 0.4
Item 2: 3/5 = 0.6 → covers 0.4 - 1.0
```

### 3.5. Chaining Tweens

#### **Method 1: With CurvedAnimation**

```dart
// Step 1: Create controller
final controller = AnimationController(
  duration: Duration(seconds: 2),
  vsync: this,
);

// Step 2: Add curve
final curvedAnimation = CurvedAnimation(
  parent: controller,
  curve: Curves.easeInOut,
);

// Step 3: Apply tween
final sizeAnimation = Tween<double>(
  begin: 50,
  end: 200,
).animate(curvedAnimation);

// Result: Tween → Curve → Controller
```

**Shorthand dengan .chain():**

```dart
final sizeAnimation = Tween<double>(
  begin: 50,
  end: 200,
).chain(CurveTween(curve: Curves.easeInOut))
 .animate(controller);
```

#### **Method 2: Multiple Transformations**

```dart
// Create base animation
final Animation<double> animation = controller;

// Add curve
final curvedAnimation = CurvedAnimation(
  parent: animation,
  curve: Curves.elasticOut,
);

// Add tween
final sizeAnimation = Tween<double>(
  begin: 0,
  end: 200,
).animate(curvedAnimation);

// Add another transformation
final offsetAnimation = Tween<Offset>(
  begin: Offset(-1, 0),
  end: Offset.zero,
).animate(curvedAnimation);

// Now you have 2 synchronized animations!
```

#### **Method 3: Interval-based (Staggered)**

```dart
// Different animations with different intervals
final fadeAnimation = Tween<double>(
  begin: 0.0,
  end: 1.0,
).animate(
  CurvedAnimation(
    parent: controller,
    curve: Interval(0.0, 0.3, curve: Curves.easeIn),
    // Fade happens in first 30% of animation
  ),
);

final scaleAnimation = Tween<double>(
  begin: 0.0,
  end: 1.0,
).animate(
  CurvedAnimation(
    parent: controller,
    curve: Interval(0.3, 0.7, curve: Curves.elasticOut),
    // Scale happens from 30% - 70%
  ),
);

final slideAnimation = Tween<Offset>(
  begin: Offset(0, 1),
  end: Offset.zero,
).animate(
  CurvedAnimation(
    parent: controller,
    curve: Interval(0.5, 1.0, curve: Curves.decelerate),
    // Slide happens from 50% - 100%
  ),
);

// All driven by 1 controller, but staggered!
```

### 3.6. Best Practices

#### ✅ **DO's**

```dart
// ✅ Use appropriate tween type
ColorTween(begin: Colors.red, end: Colors.blue)  // For colors
Tween<double>(begin: 0, end: 100)                // For numbers

// ✅ Null safety handling
final animation = ColorTween(
  begin: Colors.red,
  end: Colors.blue,
).animate(controller);

// ColorTween returns Color?, so use ! or ??
Container(
  color: animation.value ?? Colors.red,
)

// ✅ Reuse tweens when possible
final sizeTween = Tween<double>(begin: 50, end: 200);
final widthAnimation = sizeTween.animate(controller1);
final heightAnimation = sizeTween.animate(controller2);

// ✅ Use TweenSequence for multi-stage
TweenSequence<double>([
  TweenSequenceItem(tween: Tween(begin: 0, end: 100), weight: 1),
  TweenSequenceItem(tween: Tween(begin: 100, end: 50), weight: 1),
])
```

#### ❌ **DON'T's**

```dart
// ❌ Don't create tween in build()
@override
Widget build(BuildContext context) {
  // ❌ BAD: Created every rebuild
  final animation = Tween<double>(begin: 0, end: 100).animate(controller);
  return Container();
}

// ✅ GOOD: Create in initState
@override
void initState() {
  super.initState();
  animation = Tween<double>(begin: 0, end: 100).animate(controller);
}

// ❌ Don't forget null check
Container(
  color: colorAnimation.value, // ❌ Might be null
)

// ✅ GOOD: Handle nulls
Container(
  color: colorAnimation.value ?? Colors.transparent,
)

// ❌ Don't mix incompatible types
DecorationTween(
  begin: BoxDecoration(color: Colors.red),
  end: ShapeDecoration(shape: CircleBorder()), // ❌ Different types
)
```

#### 🎯 **Common Patterns**

```dart
// Pattern 1: Fade in
Tween<double>(begin: 0.0, end: 1.0)

// Pattern 2: Slide from left
Tween<Offset>(begin: Offset(-1, 0), end: Offset.zero)

// Pattern 3: Scale up
Tween<double>(begin: 0.0, end: 1.0)

// Pattern 4: Color transition
ColorTween(begin: Colors.blue, end: Colors.red)

// Pattern 5: Rotate
Tween<double>(begin: 0, end: 2 * pi)

// Pattern 6: Expand width
Tween<double>(begin: 0, end: MediaQuery.of(context).size.width)

// Pattern 7: Counter animation
IntTween(begin: 0, end: 100)
```

---

## 📖 BAGIAN 4: Curves (Easing)

### 4.1. Apa itu Curves?

**Curves** (atau **easing**) mengontrol **kecepatan** animasi sepanjang waktu.

**Permisalan:**
Bayangkan kamu mengendarai mobil:

- **Linear:** Kecepatan konstan dari start sampai finish
- **EaseIn:** Mulai pelan, makin lama makin cepat
- **EaseOut:** Mulai cepat, makin lama makin pelan
- **EaseInOut:** Mulai pelan, cepat di tengah, pelan lagi di akhir

```dart
Linear:      ————————————————  (Constant speed)
EaseIn:      ————————————————→ (Accelerate)
EaseOut:     →———————————————  (Decelerate)
EaseInOut:   ————→————————————  (Smooth)
```

**Tanpa Curves:**

```dart
Animation<double> animation = Tween<double>(
  begin: 0,
  end: 100,
).animate(controller);
// Linear progression: 0 → 25 → 50 → 75 → 100
```

**Dengan Curves:**

```dart
Animation<double> animation = Tween<double>(
  begin: 0,
  end: 100,
).animate(
  CurvedAnimation(
    parent: controller,
    curve: Curves.easeInOut,
  ),
);
// Smooth progression: 0 → 10 → 50 → 90 → 100
```

### 4.2. Built-in Curves

Flutter menyediakan **40+ built-in curves**.

#### **A. Linear**

```dart
Curves.linear
```

Kecepatan konstan. Tidak ada easing.

**Use case:** Progress bars, loading indicators

#### **B. Ease Family**

```dart
// Ease In: Slow start, fast end
Curves.easeIn
Curves.easeInSine
Curves.easeInQuad
Curves.easeInCubic
Curves.easeInQuart
Curves.easeInQuint
Curves.easeInExpo
Curves.easeInCirc
Curves.easeInBack

// Ease Out: Fast start, slow end
Curves.easeOut
Curves.easeOutSine
Curves.easeOutQuad
Curves.easeOutCubic
Curves.easeOutQuart
Curves.easeOutQuint
Curves.easeOutExpo
Curves.easeOutCirc
Curves.easeOutBack

// Ease In Out: Slow start, fast middle, slow end
Curves.easeInOut
Curves.easeInOutSine
Curves.easeInOutQuad
Curves.easeInOutCubic
Curves.easeInOutQuart
Curves.easeInOutQuint
Curves.easeInOutExpo
Curves.easeInOutCirc
Curves.easeInOutBack
```

**Use case:** Natural-feeling movements

#### **C. Bounce**

```dart
Curves.bounceIn      // Bounce at start
Curves.bounceOut     // Bounce at end
Curves.bounceInOut   // Bounce at both ends
```

**Use case:** Playful animations, button press

#### **D. Elastic**

```dart
Curves.elasticIn      // Spring-like at start
Curves.elasticOut     // Spring-like at end (MOST COMMON)
Curves.elasticInOut   // Spring-like at both ends
```

**Use case:** Attention-grabbing, energetic animations

#### **E. Decelerate/Accelerate**

```dart
Curves.decelerate     // Slow down towards end
Curves.fastOutSlowIn  // Material Design standard
Curves.slowMiddle     // Slow in middle
```

**Use case:** Material Design transitions

#### **F. Overshoot**

```dart
Curves.anticipate     // Back up before going forward
Curves.overshoot      // Go past target then come back
```

**Use case:** Emphasized motion

#### **📊 Curves Visual Guide**

```
Time: 0% ────────────→ 100%

LINEAR:
Value: 0% ────────────→ 100%
       ┌─────────────┐
       │            /│
       │           / │
       │          /  │
       │         /   │
       │        /    │
       │       /     │
       │      /      │
       │     /       │
       │    /        │
       └───┘─────────┘

EASE_IN:
Value: 0% ────────────→ 100%
       ┌─────────────┐
       │           ┌─│
       │          / │
       │         /  │
       │        /   │
       │       /    │
       │      /     │
       │     /      │
       │    /       │
       │___/        │
       └────────────┘

EASE_OUT:
Value: 0% ────────────→ 100%
       ┌─────────────┐
       │        ___  │
       │      /     \│
       │     /       │
       │    /        │
       │   /         │
       │  /          │
       │ /           │
       │/            │
       └─────────────┘

EASE_IN_OUT:
Value: 0% ────────────→ 100%
       ┌─────────────┐
       │      ___    │
       │    /     \  │
       │   /       \ │
       │  /         \│
       │ /           │
       │/            │
       └─────────────┘

BOUNCE_OUT:
Value: 0% ────────────→ 100%
       ┌─────────────┐
       │    /\_/\    │
       │   /      \  │
       │  /        \_│
       │ /           │
       │/            │
       └─────────────┘

ELASTIC_OUT:
Value: 0% ────────────→ 100%
       ┌─────────────┐
       │  /\/\/\_    │
       │ /       \   │
       │/         \  │
       │           \_│
       └─────────────┘
```

### 4.3. Curves Comparison

#### **Common Curves Recommendation:**

| Curve           | Feel         | Use Case               | Example         |
| --------------- | ------------ | ---------------------- | --------------- |
| `linear`        | Robotic      | Progress, loading      | Loading bar     |
| `easeIn`        | Accelerating | Entry animations       | Slide in        |
| `easeOut`       | Decelerating | Exit animations        | Slide out       |
| `easeInOut`     | Natural      | Standard animations    | Modal popup     |
| `fastOutSlowIn` | Material     | Material transitions   | Page navigation |
| `bounceOut`     | Playful      | Attention-grabbing     | Button press    |
| `elasticOut`    | Springy      | Energetic              | Icon pop        |
| `decelerate`    | Settling     | Objects coming to rest | Drag release    |

#### **Intensity Variants:**

```dart
// Subtle → Aggressive
Curves.easeIn       // Mild
Curves.easeInQuad   // Medium
Curves.easeInCubic  // Strong
Curves.easeInQuart  // Very strong
Curves.easeInQuint  // Extreme
```

### 4.4. CurvedAnimation

**CurvedAnimation** menggabungkan AnimationController dengan Curve.

```dart
// Step 1: Create controller
final controller = AnimationController(
  duration: Duration(seconds: 1),
  vsync: this,
);

// Step 2: Apply curve
final curvedAnimation = CurvedAnimation(
  parent: controller,
  curve: Curves.easeInOut,
);

// Step 3: Use with tween
final sizeAnimation = Tween<double>(
  begin: 50,
  end: 200,
).animate(curvedAnimation);

// Or directly use curvedAnimation
Container(
  width: 50 + (curvedAnimation.value * 150),
)
```

**With different curves for forward/reverse:**

```dart
final curvedAnimation = CurvedAnimation(
  parent: controller,
  curve: Curves.easeIn,        // Forward: ease in
  reverseCurve: Curves.easeOut, // Reverse: ease out
);
```

**Example: Door opening/closing**

```dart
CurvedAnimation(
  parent: controller,
  curve: Curves.easeOut,        // Open door: fast → slow
  reverseCurve: Curves.easeIn,  // Close door: slow → fast
)
```

### 4.5. Custom Curves

Anda bisa membuat custom curve!

**Method 1: Cubic class**

```dart
// Define custom cubic bezier curve
final customCurve = Cubic(0.25, 0.1, 0.25, 1.0);

// Use it
CurvedAnimation(
  parent: controller,
  curve: customCurve,
)
```

**Method 2: Extend Curve class**

```dart
class ShakeCurve extends Curve {
  @override
  double transform(double t) {
    // t is 0.0 - 1.0
    // Return transformed value

    // Example: Sine wave for shake effect
    return sin(t * 10 * pi) * (1 - t);
  }
}

// Usage
CurvedAnimation(
  parent: controller,
  curve: ShakeCurve(),
)
```

**Example: Custom bounce**

```dart
class CustomBounceCurve extends Curve {
  @override
  double transform(double t) {
    if (t < 0.5) {
      // First half: normal
      return t * 2;
    } else {
      // Second half: bounce
      final bounceT = (t - 0.5) * 2;
      return 1.0 + (sin(bounceT * pi * 2) * 0.1 * (1 - bounceT));
    }
  }
}
```

**Method 3: Threshold/Sawtooth curves**

```dart
class SawtoothCurve extends Curve {
  final int count;

  SawtoothCurve(this.count);

  @override
  double transform(double t) {
    // Repeat curve multiple times
    return (t * count) % 1.0;
  }
}

// Usage: Blinking effect
CurvedAnimation(
  parent: controller,
  curve: SawtoothCurve(3), // Blink 3 times
)
```

### 4.6. Interval Curves

**Interval** memungkinkan animasi hanya terjadi pada **porsi tertentu** dari timeline.

```dart
// Animate only during first 50% of controller
CurvedAnimation(
  parent: controller,
  curve: Interval(
    0.0,   // Start at 0%
    0.5,   // End at 50%
    curve: Curves.easeIn,
  ),
)

// Rest of time (50% - 100%): stays at end value
```

**Example: Staggered animations**

```dart
// Controller: 0.0 → 1.0 (1 second)

// Fade: happens 0.0 - 0.3 (first 300ms)
final fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
  CurvedAnimation(
    parent: controller,
    curve: Interval(0.0, 0.3, curve: Curves.easeIn),
  ),
);

// Scale: happens 0.2 - 0.6 (200ms - 600ms)
final scaleAnimation = Tween<double>(begin: 0, end: 1).animate(
  CurvedAnimation(
    parent: controller,
    curve: Interval(0.2, 0.6, curve: Curves.elasticOut),
  ),
);

// Slide: happens 0.4 - 1.0 (400ms - 1000ms)
final slideAnimation = Tween<Offset>(
  begin: Offset(0, 1),
  end: Offset.zero,
).animate(
  CurvedAnimation(
    parent: controller,
    curve: Interval(0.4, 1.0, curve: Curves.decelerate),
  ),
);

// Timeline visualization:
// 0ms ────────────────────→ 1000ms
// Fade:  ████──────────────  (0-300ms)
// Scale: ──████████────────  (200-600ms)
// Slide: ────────████████  (400-1000ms)
```

### 4.7. Best Practices

#### ✅ **DO's**

```dart
// ✅ Use Material Design curves for standard transitions
Curves.fastOutSlowIn  // Google recommended
Curves.easeInOut      // Universal standard

// ✅ Match curve to animation type
// Entry: easeOut (fast start)
// Exit: easeIn (fast end)
// In-place: easeInOut (smooth)

// ✅ Use subtle curves for frequent animations
Curves.easeInOut      // For UI feedback
Curves.linear         // For progress indicators

// ✅ Use exaggerated curves for emphasis
Curves.elasticOut     // For attention
Curves.bounceOut      // For playfulness

// ✅ Combine curves with intervals for complex sequences
Interval(0.0, 0.5, curve: Curves.easeIn)
```

#### ❌ **DON'T's**

```dart
// ❌ Don't overuse elastic/bounce
// Can feel amateurish if overused

// ❌ Don't use bounceIn
// Usually looks weird, use bounceOut instead

// ❌ Don't mix incompatible curves
CurvedAnimation(
  curve: Curves.bounceOut,
  reverseCurve: Curves.linear, // ❌ Inconsistent feel
)

// ✅ BETTER:
CurvedAnimation(
  curve: Curves.bounceOut,
  reverseCurve: Curves.bounceIn, // Consistent
)
```

#### 🎯 **Quick Selection Guide**

```dart
// Question: What feeling do you want?

// Natural & smooth → Curves.easeInOut
// Google Material → Curves.fastOutSlowIn
// Energetic → Curves.elasticOut
// Playful → Curves.bounceOut
// Gentle → Curves.easeOut
// Aggressive → Curves.easeInCubic
// Robotic → Curves.linear
// Emphasized → Curves.anticipate
```

---

_Materi akan dilanjutkan dengan Bagian 5: Implicit Animations..._

---

## � BAGIAN 5: Implicit Animations ⭐

### 5.1. Apa itu Implicit Animations?

**Implicit Animations** adalah widget yang **otomatis** meng-animate perubahan property tanpa perlu AnimationController.

**Permisalan:**
Bayangkan kamu punya remote control dengan 1 tombol:

- **Tanpa animation:** TV langsung nyala (instant)
- **Implicit animation:** TV fade in smooth (otomatis)

```dart
// Tanpa animation
Container(
  width: _isExpanded ? 200 : 100,
  color: _isExpanded ? Colors.blue : Colors.red,
)
// Change: Langsung jump

// Dengan Implicit Animation
AnimatedContainer(
  duration: Duration(seconds: 1),
  width: _isExpanded ? 200 : 100,
  color: _isExpanded ? Colors.blue : Colors.red,
)
// Change: Smooth transition otomatis!
```

**Karakteristik:**

- ✅ **Super mudah** - hanya ganti widget name + tambah duration
- ✅ **Otomatis** - tidak perlu controller atau listener
- ✅ **Deklaratif** - cukup ubah nilai, animasi handle sendiri
- ⚠️ Less control dibanding Explicit Animations

**Kapan pakai Implicit?**

- Simple property changes
- One-off animations
- Prototype cepat
- UI feedback sederhana

### 5.2. AnimatedContainer

**Widget paling versatile** untuk animasi - bisa animate hampir semua property Container.

#### **Basic Usage**

```dart
class _MyWidgetState extends State<MyWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      // ⚠️ WAJIB: duration
      duration: Duration(milliseconds: 500),

      // ⚠️ Optional: curve
      curve: Curves.easeInOut,

      // Properties yang bisa di-animate:
      width: _isExpanded ? 200 : 100,
      height: _isExpanded ? 200 : 100,
      color: _isExpanded ? Colors.blue : Colors.red,

      // Tap untuk toggle
      child: GestureDetector(
        onTap: () {
          setState(() {
            _isExpanded = !_isExpanded;
          });
        },
        child: Center(child: Text('Tap me')),
      ),
    );
  }
}
```

#### **Animatable Properties**

```dart
AnimatedContainer(
  duration: Duration(seconds: 1),

  // Size
  width: 200,
  height: 150,
  constraints: BoxConstraints(maxWidth: 300),

  // Colors
  color: Colors.blue,

  // Decoration
  decoration: BoxDecoration(
    color: Colors.red,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 10,
        offset: Offset(0, 5),
      ),
    ],
    gradient: LinearGradient(
      colors: [Colors.blue, Colors.purple],
    ),
  ),

  // Alignment
  alignment: Alignment.center,

  // Padding & Margin
  padding: EdgeInsets.all(16),
  margin: EdgeInsets.all(8),

  // Transform
  transform: Matrix4.rotationZ(0.1),

  child: Text('Animated!'),
)
```

#### **Example 1: Card Expansion**

```dart
class ExpandableCard extends StatefulWidget {
  @override
  _ExpandableCardState createState() => _ExpandableCardState();
}

class _ExpandableCardState extends State<ExpandableCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _isExpanded = !_isExpanded),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,

        width: double.infinity,
        height: _isExpanded ? 300 : 100,

        decoration: BoxDecoration(
          color: _isExpanded ? Colors.blue : Colors.grey,
          borderRadius: BorderRadius.circular(_isExpanded ? 20 : 10),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: _isExpanded ? 15 : 5,
              offset: Offset(0, _isExpanded ? 10 : 2),
            ),
          ],
        ),

        padding: EdgeInsets.all(_isExpanded ? 24 : 16),

        child: _isExpanded
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Expanded Content', style: TextStyle(fontSize: 24)),
                  SizedBox(height: 16),
                  Text('Lorem ipsum dolor sit amet...'),
                ],
              )
            : Text('Tap to expand', style: TextStyle(fontSize: 16)),
      ),
    );
  }
}
```

#### **Example 2: Color Morphing Button**

```dart
class ColorMorphButton extends StatefulWidget {
  @override
  _ColorMorphButtonState createState() => _ColorMorphButtonState();
}

class _ColorMorphButtonState extends State<ColorMorphButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),

      child: AnimatedContainer(
        duration: Duration(milliseconds: 150),
        curve: Curves.easeInOut,

        width: _isPressed ? 180 : 200,
        height: _isPressed ? 45 : 50,

        decoration: BoxDecoration(
          color: _isPressed ? Colors.blue[700] : Colors.blue,
          borderRadius: BorderRadius.circular(25),
          boxShadow: _isPressed
              ? []
              : [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.5),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
        ),

        child: Center(
          child: Text(
            'Press Me',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
```

#### **onEnd Callback**

```dart
AnimatedContainer(
  duration: Duration(seconds: 1),
  width: _width,
  height: _height,

  // Called saat animasi selesai
  onEnd: () {
    print('Animation completed!');
    // Do something after animation
    setState(() {
      // Trigger next animation
    });
  },

  child: Text('Animated'),
)
```

### 5.3. AnimatedOpacity

Animate opacity (transparency) dari widget.

#### **Basic Usage**

```dart
class FadeWidget extends StatefulWidget {
  @override
  _FadeWidgetState createState() => _FadeWidgetState();
}

class _FadeWidgetState extends State<FadeWidget> {
  bool _isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedOpacity(
          opacity: _isVisible ? 1.0 : 0.0,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,

          child: Container(
            width: 200,
            height: 200,
            color: Colors.blue,
            child: Center(child: Text('Fade Me')),
          ),
        ),

        SizedBox(height: 20),

        ElevatedButton(
          onPressed: () {
            setState(() {
              _isVisible = !_isVisible;
            });
          },
          child: Text(_isVisible ? 'Hide' : 'Show'),
        ),
      ],
    );
  }
}
```

#### **Example: Loading Overlay**

```dart
class LoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final Widget child;

  const LoadingOverlay({
    required this.isLoading,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,

        // Animated overlay
        AnimatedOpacity(
          opacity: isLoading ? 1.0 : 0.0,
          duration: Duration(milliseconds: 300),

          child: Container(
            color: Colors.black54,
            child: Center(
              child: CircularProgressIndicator(),
            ),
          ),
        ),
      ],
    );
  }
}

// Usage
LoadingOverlay(
  isLoading: _isLoading,
  child: YourContentWidget(),
)
```

#### **onEnd Callback**

```dart
AnimatedOpacity(
  opacity: _opacity,
  duration: Duration(milliseconds: 500),

  onEnd: () {
    // Called when fade completes
    if (_opacity == 0.0) {
      // Fully hidden - dapat remove dari tree
      setState(() {
        _shouldRender = false;
      });
    }
  },

  child: Text('Fading...'),
)
```

### 5.4. AnimatedPositioned

Animate position dalam **Stack**.

#### **Basic Usage**

```dart
class MovingBox extends StatefulWidget {
  @override
  _MovingBoxState createState() => _MovingBoxState();
}

class _MovingBoxState extends State<MovingBox> {
  bool _isTopLeft = true;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AnimatedPositioned(
          // Position properties
          top: _isTopLeft ? 0 : 200,
          left: _isTopLeft ? 0 : 200,

          // Or use right/bottom
          // right: _isTopLeft ? null : 0,
          // bottom: _isTopLeft ? null : 0,

          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,

          child: GestureDetector(
            onTap: () => setState(() => _isTopLeft = !_isTopLeft),
            child: Container(
              width: 100,
              height: 100,
              color: Colors.blue,
              child: Center(child: Text('Tap')),
            ),
          ),
        ),
      ],
    );
  }
}
```

#### **Example: Sliding Panel**

```dart
class SlidingPanel extends StatefulWidget {
  @override
  _SlidingPanelState createState() => _SlidingPanelState();
}

class _SlidingPanelState extends State<SlidingPanel> {
  bool _isOpen = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Main content
        Container(
          color: Colors.grey[200],
          child: Center(child: Text('Main Content')),
        ),

        // Sliding panel from bottom
        AnimatedPositioned(
          bottom: _isOpen ? 0 : -300,
          left: 0,
          right: 0,
          height: 300,

          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,

          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                ),
              ],
            ),
            child: Column(
              children: [
                // Handle
                GestureDetector(
                  onTap: () => setState(() => _isOpen = !_isOpen),
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),

                // Panel content
                Expanded(
                  child: Center(child: Text('Panel Content')),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
```

#### **Example: Floating Action Button Menu**

```dart
class FABMenu extends StatefulWidget {
  @override
  _FABMenuState createState() => _FABMenuState();
}

class _FABMenuState extends State<FABMenu> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Main FAB
        AnimatedPositioned(
          bottom: 16,
          right: 16,
          duration: Duration(milliseconds: 200),

          child: FloatingActionButton(
            onPressed: () => setState(() => _isExpanded = !_isExpanded),
            child: Icon(_isExpanded ? Icons.close : Icons.add),
          ),
        ),

        // Menu item 1
        AnimatedPositioned(
          bottom: _isExpanded ? 90 : 16,
          right: 16,
          duration: Duration(milliseconds: 200),
          curve: Curves.easeOut,

          child: AnimatedOpacity(
            opacity: _isExpanded ? 1.0 : 0.0,
            duration: Duration(milliseconds: 200),

            child: FloatingActionButton(
              mini: true,
              onPressed: () {},
              child: Icon(Icons.photo),
            ),
          ),
        ),

        // Menu item 2
        AnimatedPositioned(
          bottom: _isExpanded ? 150 : 16,
          right: 16,
          duration: Duration(milliseconds: 200),
          curve: Curves.easeOut,

          child: AnimatedOpacity(
            opacity: _isExpanded ? 1.0 : 0.0,
            duration: Duration(milliseconds: 200),

            child: FloatingActionButton(
              mini: true,
              onPressed: () {},
              child: Icon(Icons.video_library),
            ),
          ),
        ),
      ],
    );
  }
}
```

### 5.5. AnimatedAlign

Animate alignment dari child dalam container.

#### **Basic Usage**

```dart
class AlignAnimation extends StatefulWidget {
  @override
  _AlignAnimationState createState() => _AlignAnimationState();
}

class _AlignAnimationState extends State<AlignAnimation> {
  Alignment _alignment = Alignment.topLeft;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 300,
      color: Colors.grey[200],

      child: AnimatedAlign(
        alignment: _alignment,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,

        child: GestureDetector(
          onTap: _changeAlignment,
          child: Container(
            width: 50,
            height: 50,
            color: Colors.blue,
          ),
        ),
      ),
    );
  }

  void _changeAlignment() {
    setState(() {
      // Cycle through alignments
      if (_alignment == Alignment.topLeft) {
        _alignment = Alignment.topRight;
      } else if (_alignment == Alignment.topRight) {
        _alignment = Alignment.bottomRight;
      } else if (_alignment == Alignment.bottomRight) {
        _alignment = Alignment.bottomLeft;
      } else {
        _alignment = Alignment.topLeft;
      }
    });
  }
}
```

#### **Example: Toggle Switch**

```dart
class AnimatedToggle extends StatefulWidget {
  @override
  _AnimatedToggleState createState() => _AnimatedToggleState();
}

class _AnimatedToggleState extends State<AnimatedToggle> {
  bool _isOn = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _isOn = !_isOn),

      child: Container(
        width: 60,
        height: 30,
        decoration: BoxDecoration(
          color: _isOn ? Colors.green : Colors.grey,
          borderRadius: BorderRadius.circular(15),
        ),

        child: AnimatedAlign(
          alignment: _isOn ? Alignment.centerRight : Alignment.centerLeft,
          duration: Duration(milliseconds: 200),
          curve: Curves.easeInOut,

          child: Container(
            width: 26,
            height: 26,
            margin: EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
```

### 5.6. AnimatedPadding

Animate padding dari widget.

#### **Basic Usage**

```dart
class PaddingAnimation extends StatefulWidget {
  @override
  _PaddingAnimationState createState() => _PaddingAnimationState();
}

class _PaddingAnimationState extends State<PaddingAnimation> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedPadding(
      padding: _isExpanded
          ? EdgeInsets.all(50)
          : EdgeInsets.all(8),

      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,

      child: GestureDetector(
        onTap: () => setState(() => _isExpanded = !_isExpanded),
        child: Container(
          color: Colors.blue,
          child: Center(child: Text('Tap me')),
        ),
      ),
    );
  }
}
```

#### **Example: Breathing Button**

```dart
class BreathingButton extends StatefulWidget {
  @override
  _BreathingButtonState createState() => _BreathingButtonState();
}

class _BreathingButtonState extends State<BreathingButton> {
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    // Auto-toggle for breathing effect
    Future.doWhile(() async {
      await Future.delayed(Duration(seconds: 1));
      if (mounted) {
        setState(() => _isExpanded = !_isExpanded);
        return true;
      }
      return false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(30),
      ),

      child: AnimatedPadding(
        padding: _isExpanded
            ? EdgeInsets.all(20)
            : EdgeInsets.all(12),

        duration: Duration(milliseconds: 800),
        curve: Curves.easeInOut,

        child: Container(
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Text(
            'Breathing',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
```

### 5.7. AnimatedDefaultTextStyle

Animate text style changes.

#### **Basic Usage**

```dart
class TextStyleAnimation extends StatefulWidget {
  @override
  _TextStyleAnimationState createState() => _TextStyleAnimationState();
}

class _TextStyleAnimationState extends State<TextStyleAnimation> {
  bool _isHighlighted = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _isHighlighted = !_isHighlighted),

      child: AnimatedDefaultTextStyle(
        style: TextStyle(
          fontSize: _isHighlighted ? 32 : 20,
          fontWeight: _isHighlighted ? FontWeight.bold : FontWeight.normal,
          color: _isHighlighted ? Colors.blue : Colors.black,
        ),

        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,

        child: Text('Tap to animate text style'),
      ),
    );
  }
}
```

#### **Example: Emphasis Animation**

```dart
class EmphasisText extends StatefulWidget {
  @override
  _EmphasisTextState createState() => _EmphasisTextState();
}

class _EmphasisTextState extends State<EmphasisText> {
  bool _isEmphasized = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedDefaultTextStyle(
      style: TextStyle(
        fontSize: _isEmphasized ? 48 : 24,
        fontWeight: _isEmphasized ? FontWeight.w900 : FontWeight.w400,
        color: _isEmphasized ? Colors.red : Colors.grey[700],
        letterSpacing: _isEmphasized ? 2.0 : 0.0,
      ),

      duration: Duration(milliseconds: 400),
      curve: Curves.elasticOut,

      child: GestureDetector(
        onTap: () => setState(() => _isEmphasized = !_isEmphasized),
        child: Text('IMPORTANT!'),
      ),
    );
  }
}
```

### 5.8. AnimatedCrossFade

Animate crossfade antara dua child widgets.

#### **Basic Usage**

```dart
class CrossFadeDemo extends StatefulWidget {
  @override
  _CrossFadeDemoState createState() => _CrossFadeDemoState();
}

class _CrossFadeDemoState extends State<CrossFadeDemo> {
  bool _showFirst = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedCrossFade(
          // First child
          firstChild: Container(
            width: 200,
            height: 200,
            color: Colors.blue,
            child: Center(child: Text('First Widget')),
          ),

          // Second child
          secondChild: Container(
            width: 150,
            height: 150,
            color: Colors.red,
            child: Center(child: Text('Second Widget')),
          ),

          // Which to show?
          crossFadeState: _showFirst
              ? CrossFadeState.showFirst
              : CrossFadeState.showSecond,

          duration: Duration(milliseconds: 500),

          // Optional: Custom curves
          firstCurve: Curves.easeIn,
          secondCurve: Curves.easeOut,

          // Optional: Custom sizing
          sizeCurve: Curves.easeInOut,
        ),

        SizedBox(height: 20),

        ElevatedButton(
          onPressed: () => setState(() => _showFirst = !_showFirst),
          child: Text('Toggle'),
        ),
      ],
    );
  }
}
```

#### **Example: Like Button**

```dart
class LikeButton extends StatefulWidget {
  @override
  _LikeButtonState createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _isLiked = !_isLiked),

      child: AnimatedCrossFade(
        firstChild: Icon(
          Icons.favorite_border,
          size: 48,
          color: Colors.grey,
        ),

        secondChild: Icon(
          Icons.favorite,
          size: 48,
          color: Colors.red,
        ),

        crossFadeState: _isLiked
            ? CrossFadeState.showSecond
            : CrossFadeState.showFirst,

        duration: Duration(milliseconds: 200),
      ),
    );
  }
}
```

#### **Example: Content Switcher**

```dart
class ContentSwitcher extends StatefulWidget {
  @override
  _ContentSwitcherState createState() => _ContentSwitcherState();
}

class _ContentSwitcherState extends State<ContentSwitcher> {
  bool _showLogin = true;

  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(
      // Login form
      firstChild: Column(
        children: [
          TextField(decoration: InputDecoration(labelText: 'Email')),
          TextField(decoration: InputDecoration(labelText: 'Password')),
          ElevatedButton(onPressed: () {}, child: Text('Login')),
          TextButton(
            onPressed: () => setState(() => _showLogin = false),
            child: Text('Need an account? Register'),
          ),
        ],
      ),

      // Register form
      secondChild: Column(
        children: [
          TextField(decoration: InputDecoration(labelText: 'Name')),
          TextField(decoration: InputDecoration(labelText: 'Email')),
          TextField(decoration: InputDecoration(labelText: 'Password')),
          ElevatedButton(onPressed: () {}, child: Text('Register')),
          TextButton(
            onPressed: () => setState(() => _showLogin = true),
            child: Text('Have an account? Login'),
          ),
        ],
      ),

      crossFadeState: _showLogin
          ? CrossFadeState.showFirst
          : CrossFadeState.showSecond,

      duration: Duration(milliseconds: 300),
    );
  }
}
```

### 5.9. AnimatedSwitcher

Animate ketika child widget berubah (by key or type).

#### **Basic Usage**

```dart
class SwitcherDemo extends StatefulWidget {
  @override
  _SwitcherDemoState createState() => _SwitcherDemoState();
}

class _SwitcherDemoState extends State<SwitcherDemo> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedSwitcher(
          duration: Duration(milliseconds: 300),

          // Optional: Custom transition
          transitionBuilder: (child, animation) {
            return ScaleTransition(
              scale: animation,
              child: child,
            );
          },

          // Child with unique key
          child: Text(
            '$_counter',
            key: ValueKey<int>(_counter), // ⚠️ PENTING: unique key
            style: TextStyle(fontSize: 72),
          ),
        ),

        SizedBox(height: 20),

        ElevatedButton(
          onPressed: () => setState(() => _counter++),
          child: Text('Increment'),
        ),
      ],
    );
  }
}
```

#### **Custom Transitions**

```dart
// Fade Transition (default)
AnimatedSwitcher(
  duration: Duration(milliseconds: 300),
  transitionBuilder: (child, animation) {
    return FadeTransition(
      opacity: animation,
      child: child,
    );
  },
  child: widget,
)

// Scale Transition
AnimatedSwitcher(
  duration: Duration(milliseconds: 300),
  transitionBuilder: (child, animation) {
    return ScaleTransition(
      scale: animation,
      child: child,
    );
  },
  child: widget,
)

// Slide Transition
AnimatedSwitcher(
  duration: Duration(milliseconds: 300),
  transitionBuilder: (child, animation) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: Offset(1, 0),
        end: Offset.zero,
      ).animate(animation),
      child: child,
    );
  },
  child: widget,
)

// Rotation Transition
AnimatedSwitcher(
  duration: Duration(milliseconds: 300),
  transitionBuilder: (child, animation) {
    return RotationTransition(
      turns: animation,
      child: child,
    );
  },
  child: widget,
)
```

#### **Example: Image Carousel**

```dart
class ImageCarousel extends StatefulWidget {
  @override
  _ImageCarouselState createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  int _currentIndex = 0;
  final List<String> _images = [
    'assets/image1.jpg',
    'assets/image2.jpg',
    'assets/image3.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedSwitcher(
          duration: Duration(milliseconds: 500),

          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: Offset(0.3, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },

          child: Image.asset(
            _images[_currentIndex],
            key: ValueKey<int>(_currentIndex),
            width: 300,
            height: 200,
            fit: BoxFit.cover,
          ),
        ),

        SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () {
                setState(() {
                  _currentIndex = (_currentIndex - 1) % _images.length;
                  if (_currentIndex < 0) _currentIndex = _images.length - 1;
                });
              },
            ),
            Text('${_currentIndex + 1} / ${_images.length}'),
            IconButton(
              icon: Icon(Icons.arrow_forward),
              onPressed: () {
                setState(() {
                  _currentIndex = (_currentIndex + 1) % _images.length;
                });
              },
            ),
          ],
        ),
      ],
    );
  }
}
```

### 5.10. TweenAnimationBuilder

**Most flexible** implicit animation - bisa animate nilai apapun!

#### **Basic Usage**

```dart
class TweenBuilderDemo extends StatefulWidget {
  @override
  _TweenBuilderDemoState createState() => _TweenBuilderDemoState();
}

class _TweenBuilderDemoState extends State<TweenBuilderDemo> {
  double _targetValue = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TweenAnimationBuilder<double>(
          // Target value
          tween: Tween<double>(begin: 0, end: _targetValue),

          duration: Duration(seconds: 1),
          curve: Curves.easeInOut,

          // Builder dipanggil setiap frame
          builder: (context, value, child) {
            return Column(
              children: [
                // Use animated value
                Container(
                  width: value,
                  height: 50,
                  color: Colors.blue,
                ),

                SizedBox(height: 10),

                Text(
                  'Width: ${value.toStringAsFixed(0)}',
                  style: TextStyle(fontSize: 18),
                ),

                // child parameter (static widget)
                if (child != null) child,
              ],
            );
          },

          // Optional: static child (not rebuilt)
          child: Text('Static child'),
        ),

        SizedBox(height: 20),

        ElevatedButton(
          onPressed: () {
            setState(() {
              _targetValue = _targetValue == 0 ? 200 : 0;
            });
          },
          child: Text('Toggle'),
        ),
      ],
    );
  }
}
```

#### **Example: Counter Animation**

```dart
class AnimatedCounter extends StatefulWidget {
  final int value;

  const AnimatedCounter({required this.value});

  @override
  _AnimatedCounterState createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter> {
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: widget.value),
      duration: Duration(seconds: 2),
      curve: Curves.easeOut,

      builder: (context, value, child) {
        return Text(
          '$value',
          style: TextStyle(
            fontSize: 72,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        );
      },
    );
  }
}

// Usage
AnimatedCounter(value: 1000)
```

#### **Example: Progress Circle**

```dart
class ProgressCircle extends StatelessWidget {
  final double progress; // 0.0 - 1.0

  const ProgressCircle({required this.progress});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: progress),
      duration: Duration(milliseconds: 1500),
      curve: Curves.easeInOut,

      builder: (context, value, child) {
        return SizedBox(
          width: 200,
          height: 200,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Progress indicator
              SizedBox(
                width: 180,
                height: 180,
                child: CircularProgressIndicator(
                  value: value,
                  strokeWidth: 12,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation(Colors.blue),
                ),
              ),

              // Percentage text
              Text(
                '${(value * 100).toStringAsFixed(0)}%',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Usage
ProgressCircle(progress: 0.75) // 75%
```

#### **Example: Color Transition**

```dart
class ColorTransition extends StatefulWidget {
  @override
  _ColorTransitionState createState() => _ColorTransitionState();
}

class _ColorTransitionState extends State<ColorTransition> {
  Color _targetColor = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TweenAnimationBuilder<Color?>(
          tween: ColorTween(begin: Colors.white, end: _targetColor),
          duration: Duration(seconds: 1),
          curve: Curves.easeInOut,

          builder: (context, color, child) {
            return Container(
              width: 200,
              height: 200,
              color: color,
              child: child,
            );
          },

          child: Center(
            child: Text(
              'Color',
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
          ),
        ),

        SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _colorButton(Colors.blue),
            _colorButton(Colors.red),
            _colorButton(Colors.green),
            _colorButton(Colors.purple),
          ],
        ),
      ],
    );
  }

  Widget _colorButton(Color color) {
    return Padding(
      padding: EdgeInsets.all(4),
      child: GestureDetector(
        onTap: () => setState(() => _targetColor = color),
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
        ),
      ),
    );
  }
}
```

### 5.11. Best Practices

#### ✅ **DO's**

```dart
// ✅ Use appropriate duration
AnimatedContainer(
  duration: Duration(milliseconds: 200), // Short for feedback
  duration: Duration(milliseconds: 500), // Medium for transitions
  duration: Duration(seconds: 1),       // Long for emphasis
)

// ✅ Add curves for natural motion
AnimatedContainer(
  curve: Curves.easeInOut, // Smooth
)

// ✅ Use unique keys for AnimatedSwitcher
AnimatedSwitcher(
  child: Text(
    '$value',
    key: ValueKey<int>(value), // ⚠️ WAJIB
  ),
)

// ✅ Combine multiple implicit animations
AnimatedContainer(
  width: _width,
  height: _height,
  child: AnimatedOpacity(
    opacity: _opacity,
    duration: Duration(milliseconds: 300),
    child: Text('Combined'),
  ),
)

// ✅ Use TweenAnimationBuilder for custom animations
TweenAnimationBuilder<double>(
  tween: Tween(begin: 0, end: targetValue),
  builder: (context, value, child) {
    // Custom animation logic
  },
)
```

#### ❌ **DON'T's**

```dart
// ❌ Don't forget duration
AnimatedContainer(
  width: 200,
  // ❌ Missing duration - will error!
)

// ❌ Don't use too long duration for frequent interactions
AnimatedContainer(
  duration: Duration(seconds: 5), // ❌ Too slow!
)

// ❌ Don't forget key in AnimatedSwitcher
AnimatedSwitcher(
  child: Text('$value'), // ❌ No key - won't animate!
)

// ❌ Don't animate too many properties at once
AnimatedContainer(
  // Animating 10+ properties simultaneously
  // ❌ Might feel overwhelming
)
```

#### 🎯 **Quick Selection Guide**

```dart
// Size/Color/Decoration → AnimatedContainer
// Visibility → AnimatedOpacity
// Position in Stack → AnimatedPositioned
// Alignment → AnimatedAlign
// Spacing → AnimatedPadding
// Text style → AnimatedDefaultTextStyle
// Switch between 2 widgets → AnimatedCrossFade
// Change widget with animation → AnimatedSwitcher
// Custom animation → TweenAnimationBuilder
```

---

## 📖 BAGIAN 6: Explicit Animations ⭐

### 6.1. Apa itu Explicit Animations?

**Explicit Animations** adalah animasi yang dikontrol **manual** menggunakan **AnimationController**.

**Permisalan:**

- **Implicit:** Mobil otomatis - tekan gas, mobil jalan sendiri
- **Explicit:** Manual transmission - kamu kontrol gear, clutch, rpm sendiri

```dart
// Implicit (Otomatis)
AnimatedContainer(
  duration: Duration(seconds: 1),
  width: _isExpanded ? 200 : 100,
  // Flutter handle animasi otomatis
)

// Explicit (Manual Control)
AnimatedBuilder(
  animation: _controller,
  builder: (context, child) {
    return Container(
      width: 100 + (_controller.value * 100),
      // Kamu control animasi manual
    );
  },
)
```

**Karakteristik:**

- ✅ **Full control** - kontrol penuh atas animasi
- ✅ **Reusable** - animation bisa digunakan multiple widgets
- ✅ **Complex sequences** - bisa buat animasi kompleks
- ✅ **Performance** - lebih efisien untuk animasi kompleks
- ⚠️ Lebih kompleks - butuh AnimationController

**Kapan pakai Explicit?**

- Complex animations
- Multiple synchronized animations
- Need precise control
- Custom timing/sequences
- Performance-critical animations

### 6.2. AnimatedBuilder

**AnimatedBuilder** adalah widget paling umum untuk explicit animations. Rebuild hanya widget yang perlu di-animate.

#### **Basic Usage**

```dart
class ExplicitAnimationDemo extends StatefulWidget {
  @override
  _ExplicitAnimationDemoState createState() => _ExplicitAnimationDemoState();
}

class _ExplicitAnimationDemoState extends State<ExplicitAnimationDemo>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // 1. Create controller
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    // 2. Create animation with tween
    _animation = Tween<double>(
      begin: 0,
      end: 300,
    ).animate(_controller);

    // 3. Start animation
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,

      // Builder dipanggil setiap frame
      builder: (context, child) {
        return Container(
          width: _animation.value,  // Use animated value
          height: _animation.value,
          color: Colors.blue,
          child: child,  // Static child
        );
      },

      // Optional: Static child (not rebuilt every frame)
      child: Center(
        child: Text(
          'Animated',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
```

#### **Why use AnimatedBuilder?**

**Performance Comparison:**

```dart
// ❌ BAD: Rebuild entire widget tree setiap frame
class BadAnimation extends StatefulWidget {
  @override
  _BadAnimationState createState() => _BadAnimationState();
}

class _BadAnimationState extends State<BadAnimation>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    // ❌ setState dipanggil 60x per detik!
    _controller.addListener(() {
      setState(() {}); // Rebuild EVERYTHING!
    });

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    // ❌ Entire widget tree rebuilt every frame
    return Column(
      children: [
        ExpensiveWidget1(),  // Rebuilt unnecessarily
        ExpensiveWidget2(),  // Rebuilt unnecessarily
        Container(
          width: _controller.value * 300,
          height: 100,
          color: Colors.blue,
        ),
        ExpensiveWidget3(),  // Rebuilt unnecessarily
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

// ✅ GOOD: Only rebuild animated widget
class GoodAnimation extends StatefulWidget {
  @override
  _GoodAnimationState createState() => _GoodAnimationState();
}

class _GoodAnimationState extends State<GoodAnimation>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..forward();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ExpensiveWidget1(),  // ✅ Not rebuilt
        ExpensiveWidget2(),  // ✅ Not rebuilt

        // ✅ Only this AnimatedBuilder rebuilt
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Container(
              width: _controller.value * 300,
              height: 100,
              color: Colors.blue,
            );
          },
        ),

        ExpensiveWidget3(),  // ✅ Not rebuilt
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

#### **Example 1: Rotating Logo**

```dart
class RotatingLogo extends StatefulWidget {
  @override
  _RotatingLogoState createState() => _RotatingLogoState();
}

class _RotatingLogoState extends State<RotatingLogo>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat(); // Repeat forever
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.rotate(
          angle: _controller.value * 2 * pi,  // 0 to 2π
          child: child,
        );
      },
      child: FlutterLogo(size: 100),
    );
  }
}
```

#### **Example 2: Multiple Properties**

```dart
class ComplexAnimation extends StatefulWidget {
  @override
  _ComplexAnimationState createState() => _ComplexAnimationState();
}

class _ComplexAnimationState extends State<ComplexAnimation>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _sizeAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    // Multiple animations from same controller
    _sizeAnimation = Tween<double>(begin: 50, end: 200).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _colorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.red,
    ).animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacityAnimation.value,
          child: Container(
            width: _sizeAnimation.value,
            height: _sizeAnimation.value,
            decoration: BoxDecoration(
              color: _colorAnimation.value,
              shape: BoxShape.circle,
            ),
            child: child,
          ),
        );
      },
      child: Center(
        child: Icon(Icons.star, color: Colors.white, size: 50),
      ),
    );
  }
}
```

#### **Example 3: Custom Progress Indicator**

```dart
class CustomProgressIndicator extends StatefulWidget {
  @override
  _CustomProgressIndicatorState createState() =>
      _CustomProgressIndicatorState();
}

class _CustomProgressIndicatorState extends State<CustomProgressIndicator>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          size: Size(200, 200),
          painter: CircleProgressPainter(
            progress: _controller.value,
          ),
        );
      },
    );
  }
}

class CircleProgressPainter extends CustomPainter {
  final double progress;

  CircleProgressPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Background circle
    final bgPaint = Paint()
      ..color = Colors.grey[300]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10;
    canvas.drawCircle(center, radius, bgPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,  // Start from top
      2 * pi * progress,  // Sweep angle
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(CircleProgressPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
```

### 6.3. FadeTransition

Animate opacity dengan **performance optimization**.

#### **Basic Usage**

```dart
class FadeTransitionDemo extends StatefulWidget {
  @override
  _FadeTransitionDemoState createState() => _FadeTransitionDemoState();
}

class _FadeTransitionDemoState extends State<FadeTransitionDemo>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: Container(
        width: 200,
        height: 200,
        color: Colors.blue,
        child: Center(child: Text('Fade In')),
      ),
    );
  }
}
```

#### **FadeTransition vs AnimatedOpacity**

```dart
// FadeTransition: Better performance
// - Uses RenderObject directly
// - No setState() needed
// - Recommended for animations
FadeTransition(
  opacity: _animation,
  child: MyWidget(),
)

// AnimatedOpacity: Easier to use
// - For simple implicit animations
// - Auto-managed
AnimatedOpacity(
  opacity: _isVisible ? 1.0 : 0.0,
  duration: Duration(milliseconds: 500),
  child: MyWidget(),
)
```

#### **Example: Staggered Fade In**

```dart
class StaggeredFadeIn extends StatefulWidget {
  @override
  _StaggeredFadeInState createState() => _StaggeredFadeInState();
}

class _StaggeredFadeInState extends State<StaggeredFadeIn>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    // Create staggered animations
    _animations = List.generate(5, (index) {
      final start = index * 0.1;
      final end = start + 0.5;

      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      );
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        return FadeTransition(
          opacity: _animations[index],
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Container(
              width: 300,
              height: 50,
              color: Colors.blue,
              child: Center(child: Text('Item ${index + 1}')),
            ),
          ),
        );
      }),
    );
  }
}
```

### 6.4. ScaleTransition

Animate scale (size) dari widget.

#### **Basic Usage**

```dart
class ScaleTransitionDemo extends StatefulWidget {
  @override
  _ScaleTransitionDemoState createState() => _ScaleTransitionDemoState();
}

class _ScaleTransitionDemoState extends State<ScaleTransitionDemo>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,

      // Optional: Change scale origin
      alignment: Alignment.center,  // Default
      // alignment: Alignment.topLeft,

      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.blue,
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.star, color: Colors.white, size: 80),
      ),
    );
  }
}
```

#### **Example: Pulse Effect**

```dart
class PulseEffect extends StatefulWidget {
  @override
  _PulseEffectState createState() => _PulseEffectState();
}

class _PulseEffectState extends State<PulseEffect>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: 0.8,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.blue,
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.favorite, color: Colors.white, size: 50),
      ),
    );
  }
}
```

#### **Example: Pop-up Dialog**

```dart
class PopupDialog extends StatefulWidget {
  @override
  _PopupDialogState createState() => _PopupDialogState();
}

class _PopupDialogState extends State<PopupDialog>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          color: Colors.black54,
          child: Center(
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                width: 300,
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 64),
                    SizedBox(height: 16),
                    Text(
                      'Success!',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text('Your action was completed successfully.'),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('OK'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Usage
showDialog(
  context: context,
  builder: (context) => PopupDialog(),
);
```

### 6.5. SlideTransition

Animate position (slide) dari widget.

#### **Basic Usage**

```dart
class SlideTransitionDemo extends StatefulWidget {
  @override
  _SlideTransitionDemoState createState() => _SlideTransitionDemoState();
}

class _SlideTransitionDemoState extends State<SlideTransitionDemo>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );

    _animation = Tween<Offset>(
      begin: Offset(-1, 0),  // Start from left (off-screen)
      end: Offset.zero,      // End at normal position
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _animation,
      child: Container(
        width: 300,
        height: 100,
        color: Colors.blue,
        child: Center(child: Text('Slide In')),
      ),
    );
  }
}
```

#### **Common Slide Directions**

```dart
// Slide from left
Tween<Offset>(begin: Offset(-1, 0), end: Offset.zero)

// Slide from right
Tween<Offset>(begin: Offset(1, 0), end: Offset.zero)

// Slide from top
Tween<Offset>(begin: Offset(0, -1), end: Offset.zero)

// Slide from bottom
Tween<Offset>(begin: Offset(0, 1), end: Offset.zero)

// Slide diagonal
Tween<Offset>(begin: Offset(-1, -1), end: Offset.zero)
```

#### **Example: Page Transition**

```dart
class SlidePageRoute extends PageRouteBuilder {
  final Widget page;

  SlidePageRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);  // Start from right
            const end = Offset.zero;
            const curve = Curves.easeInOut;

            var tween = Tween(begin: begin, end: end).chain(
              CurveTween(curve: curve),
            );

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
          transitionDuration: Duration(milliseconds: 300),
        );
}

// Usage
Navigator.push(
  context,
  SlidePageRoute(page: NextPage()),
);
```

#### **Example: Drawer-like Slide**

```dart
class SlideDrawer extends StatefulWidget {
  @override
  _SlideDrawerState createState() => _SlideDrawerState();
}

class _SlideDrawerState extends State<SlideDrawer>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset(-1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 0.5,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isOpen = !_isOpen;
      if (_isOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Main content
        Container(
          color: Colors.white,
          child: Center(
            child: ElevatedButton(
              onPressed: _toggle,
              child: Text('Toggle Drawer'),
            ),
          ),
        ),

        // Overlay
        if (_isOpen)
          GestureDetector(
            onTap: _toggle,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                color: Colors.black,
              ),
            ),
          ),

        // Drawer
        SlideTransition(
          position: _slideAnimation,
          child: Container(
            width: 250,
            color: Colors.blue,
            child: Column(
              children: [
                SizedBox(height: 50),
                ListTile(
                  leading: Icon(Icons.home, color: Colors.white),
                  title: Text('Home', style: TextStyle(color: Colors.white)),
                  onTap: _toggle,
                ),
                ListTile(
                  leading: Icon(Icons.settings, color: Colors.white),
                  title: Text('Settings', style: TextStyle(color: Colors.white)),
                  onTap: _toggle,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
```

### 6.6. RotationTransition

Animate rotation dari widget.

#### **Basic Usage**

```dart
class RotationTransitionDemo extends StatefulWidget {
  @override
  _RotationTransitionDemoState createState() => _RotationTransitionDemoState();
}

class _RotationTransitionDemoState extends State<RotationTransitionDemo>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,  // 1.0 = full rotation (360°)
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _controller.repeat();  // Repeat forever
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _animation,

      // Optional: Change rotation origin
      alignment: Alignment.center,  // Default

      child: Icon(Icons.refresh, size: 100, color: Colors.blue),
    );
  }
}
```

#### **Rotation Values**

```dart
// Quarter turn (90°)
Tween<double>(begin: 0, end: 0.25)

// Half turn (180°)
Tween<double>(begin: 0, end: 0.5)

// Full turn (360°)
Tween<double>(begin: 0, end: 1.0)

// Multiple turns
Tween<double>(begin: 0, end: 3.0)  // 3 full rotations

// Reverse rotation
Tween<double>(begin: 0, end: -1.0)  // Counter-clockwise
```

#### **Example: Loading Spinner**

```dart
class CustomSpinner extends StatefulWidget {
  @override
  _CustomSpinnerState createState() => _CustomSpinnerState();
}

class _CustomSpinnerState extends State<CustomSpinner>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blue, width: 4),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Container(
          margin: EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: Colors.blue,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.topCenter,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
```

#### **Example: Flip Card**

```dart
class FlipCard extends StatefulWidget {
  @override
  _FlipCardState createState() => _FlipCardState();
}

class _FlipCardState extends State<FlipCard>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;
  bool _showFront = true;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 0.5).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flip() {
    if (_showFront) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    _showFront = !_showFront;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _flip,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final angle = _animation.value * pi;
          final transform = Matrix4.identity()
            ..setEntry(3, 2, 0.001)  // Perspective
            ..rotateY(angle);

          return Transform(
            transform: transform,
            alignment: Alignment.center,
            child: angle < pi / 2
                ? _buildFront()
                : Transform(
                    transform: Matrix4.rotationY(pi),
                    alignment: Alignment.center,
                    child: _buildBack(),
                  ),
          );
        },
      ),
    );
  }

  Widget _buildFront() {
    return Container(
      width: 200,
      height: 300,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Text(
          'Front',
          style: TextStyle(color: Colors.white, fontSize: 32),
        ),
      ),
    );
  }

  Widget _buildBack() {
    return Container(
      width: 200,
      height: 300,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Text(
          'Back',
          style: TextStyle(color: Colors.white, fontSize: 32),
        ),
      ),
    );
  }
}
```

### 6.7. PositionedTransition

Animate position dalam Stack (explicit version dari AnimatedPositioned).

#### **Basic Usage**

```dart
class PositionedTransitionDemo extends StatefulWidget {
  @override
  _PositionedTransitionDemoState createState() =>
      _PositionedTransitionDemoState();
}

class _PositionedTransitionDemoState extends State<PositionedTransitionDemo>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<RelativeRect> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _animation = RelativeRectTween(
      begin: RelativeRect.fromLTRB(0, 0, 0, 0),     // Top-left
      end: RelativeRect.fromLTRB(200, 200, 0, 0),   // Bottom-right
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      height: 400,
      color: Colors.grey[200],
      child: Stack(
        children: [
          PositionedTransition(
            rect: _animation,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
```

### 6.8. Custom Transitions

Anda bisa membuat transition widget sendiri!

#### **Example: Custom Blur Transition**

```dart
class BlurTransition extends StatelessWidget {
  final Animation<double> animation;
  final Widget child;

  const BlurTransition({
    required this.animation,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final blur = 10.0 * (1 - animation.value);
        return BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: blur,
            sigmaY: blur,
          ),
          child: child,
        );
      },
      child: child,
    );
  }
}
```

#### **Example: Combined Transition**

```dart
class EnterTransition extends StatelessWidget {
  final Animation<double> animation;
  final Widget child;

  const EnterTransition({
    required this.animation,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    // Multiple transitions combined
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: Offset(0, 0.5),
          end: Offset.zero,
        ).animate(animation),
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.8, end: 1.0).animate(animation),
          child: child,
        ),
      ),
    );
  }
}

// Usage
class MyWidget extends StatefulWidget {
  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EnterTransition(
      animation: _controller,
      child: Container(
        width: 200,
        height: 200,
        color: Colors.blue,
        child: Center(child: Text('Animated')),
      ),
    );
  }
}
```

### 6.9. Best Practices

#### ✅ **DO's**

```dart
// ✅ Use const child in AnimatedBuilder
AnimatedBuilder(
  animation: _controller,
  builder: (context, child) {
    return Transform.rotate(
      angle: _controller.value * 2 * pi,
      child: child,  // ✅ Reuse child
    );
  },
  child: const FlutterLogo(size: 100),  // ✅ const
)

// ✅ Prefer *Transition widgets over AnimatedBuilder
// More optimized
FadeTransition(opacity: _animation, child: widget)
// vs
AnimatedBuilder(
  animation: _animation,
  builder: (_, child) => Opacity(opacity: _animation.value, child: child),
  child: widget,
)

// ✅ Dispose controllers
@override
void dispose() {
  _controller.dispose();
  super.dispose();
}

// ✅ Use curves for natural motion
CurvedAnimation(
  parent: _controller,
  curve: Curves.easeInOut,
)
```

#### ❌ **DON'T's**

```dart
// ❌ Don't rebuild everything
_controller.addListener(() {
  setState(() {}); // ❌ Rebuilds entire tree
});

// ✅ Use AnimatedBuilder instead
AnimatedBuilder(
  animation: _controller,
  builder: (context, child) {
    // Only this rebuilds
  },
)

// ❌ Don't forget vsync
AnimationController(
  duration: Duration(seconds: 1),
  // ❌ Missing vsync
)

// ❌ Don't create controller in build()
@override
Widget build(BuildContext context) {
  final controller = AnimationController(...); // ❌ BAD
}
```

#### 🎯 **Performance Tips**

```dart
// 1. Use RepaintBoundary for complex animations
RepaintBoundary(
  child: AnimatedBuilder(
    animation: _controller,
    builder: (context, child) {
      return ComplexAnimatedWidget();
    },
  ),
)

// 2. Reuse animations
final _animation = Tween<double>(begin: 0, end: 1).animate(_controller);

// 3. Use const widgets when possible
AnimatedBuilder(
  animation: _controller,
  child: const ExpensiveWidget(),  // ✅ Not rebuilt
  builder: (context, child) {
    return Transform.scale(
      scale: _controller.value,
      child: child,
    );
  },
)
```

#### 📋 **Quick Selection Guide**

```dart
// Opacity → FadeTransition
// Scale → ScaleTransition
// Slide → SlideTransition
// Rotation → RotationTransition
// Position in Stack → PositionedTransition
// Multiple properties → AnimatedBuilder
// Custom → AnimatedBuilder + Custom logic
```

---

## 📖 BAGIAN 7: Hero Animations

### 7.1. Apa itu Hero Animation?

**Hero Animation** adalah animasi **transisi antar halaman** yang membuat widget "terbang" dari satu halaman ke halaman lain.

**Permisalan:**
Bayangkan kamu klik thumbnail foto di galeri, foto tersebut "terbang" membesar ke halaman detail - itu Hero animation!

```dart
// Page 1: Thumbnail
Hero(
  tag: 'photo-1',
  child: Image.asset('photo.jpg', width: 100),
)

// Navigate to Page 2

// Page 2: Full size
Hero(
  tag: 'photo-1',  // Same tag!
  child: Image.asset('photo.jpg', width: 400),
)

// Flutter otomatis animate transisi!
```

**Karakteristik:**

- ✅ **Otomatis** - Flutter handle animasi
- ✅ **Smooth** - Transisi halaman jadi natural
- ✅ **Easy** - Hanya perlu wrap dengan Hero widget
- ⚠️ Harus punya **tag yang sama** di kedua halaman

**Use Cases:**

- Photo gallery → Detail view
- Product list → Product detail
- Profile avatar → Profile page
- Card → Expanded view

### 7.2. Basic Implementation

#### **Simple Hero Animation**

```dart
// ========================================
// PAGE 1: LIST PAGE
// ========================================
class ListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gallery')),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: 12,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(index: index),
                ),
              );
            },
            child: Hero(
              tag: 'photo-$index',  // ⚠️ Unique tag
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.primaries[index % Colors.primaries.length],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Icon(Icons.image, size: 50, color: Colors.white),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ========================================
// PAGE 2: DETAIL PAGE
// ========================================
class DetailPage extends StatelessWidget {
  final int index;

  const DetailPage({required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Photo $index')),
      body: Center(
        child: Hero(
          tag: 'photo-$index',  // ⚠️ Same tag as ListPage!
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              color: Colors.primaries[index % Colors.primaries.length],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Icon(Icons.image, size: 150, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
```

#### **How It Works**

```
1. User taps widget with Hero tag 'photo-1'
2. Navigator.push() triggered
3. Flutter finds Hero with tag 'photo-1' on new page
4. Flutter animates widget from old position → new position
5. Animates size, shape, position automatically
```

### 7.3. Hero with Images

**Common use case: Image gallery**

```dart
// ========================================
// LIST PAGE
// ========================================
class ImageGallery extends StatelessWidget {
  final List<String> images = [
    'assets/photo1.jpg',
    'assets/photo2.jpg',
    'assets/photo3.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gallery')),
      body: GridView.builder(
        padding: EdgeInsets.all(8),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: images.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ImageDetail(
                    imageUrl: images[index],
                    tag: 'image-$index',
                  ),
                ),
              );
            },
            child: Hero(
              tag: 'image-$index',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  images[index],
                  fit: BoxFit.cover,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ========================================
// DETAIL PAGE
// ========================================
class ImageDetail extends StatelessWidget {
  final String imageUrl;
  final String tag;

  const ImageDetail({
    required this.imageUrl,
    required this.tag,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Center(
          child: Hero(
            tag: tag,
            child: Image.asset(
              imageUrl,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
```

### 7.4. Custom Hero Flight

Anda bisa customize transisi Hero dengan **createRectTween** dan **flightShuttleBuilder**.

#### **Custom Flight Path**

```dart
class CustomHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'custom-hero',

      // Custom flight path
      createRectTween: (begin, end) {
        return MaterialRectArcTween(begin: begin, end: end);
      },

      child: Container(
        width: 100,
        height: 100,
        color: Colors.blue,
      ),
    );
  }
}
```

#### **Custom Flight Widget**

```dart
class CustomFlightHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'flight-hero',

      // Custom widget during flight
      flightShuttleBuilder: (
        flightContext,
        animation,
        flightDirection,
        fromHeroContext,
        toHeroContext,
      ) {
        // Return widget to show during animation
        return Material(
          color: Colors.transparent,
          child: RotationTransition(
            turns: animation,
            child: ScaleTransition(
              scale: animation,
              child: toHeroContext.widget,
            ),
          ),
        );
      },

      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.blue,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
```

### 7.5. Advanced Examples

#### **Example 1: Product Card → Product Detail**

```dart
// ========================================
// PRODUCT LIST
// ========================================
class ProductList extends StatelessWidget {
  final List<Product> products = [
    Product(id: '1', name: 'Laptop', price: '\$999', image: 'laptop.jpg'),
    Product(id: '2', name: 'Phone', price: '\$699', image: 'phone.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Products')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductCard(product: product);
        },
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetail(product: product),
          ),
        );
      },
      child: Card(
        margin: EdgeInsets.all(8),
        child: Row(
          children: [
            // Hero for image
            Hero(
              tag: 'product-image-${product.id}',
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(product.image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero for title
                  Hero(
                    tag: 'product-title-${product.id}',
                    child: Material(
                      color: Colors.transparent,
                      child: Text(
                        product.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    product.price,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ========================================
// PRODUCT DETAIL
// ========================================
class ProductDetail extends StatelessWidget {
  final Product product;

  const ProductDetail({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product Detail')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero for image (full width)
          Hero(
            tag: 'product-image-${product.id}',
            child: Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(product.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero for title (larger)
                Hero(
                  tag: 'product-title-${product.id}',
                  child: Material(
                    color: Colors.transparent,
                    child: Text(
                      product.name,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 16),

                Text(
                  product.price,
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 24),

                Text(
                  'Product description goes here...',
                  style: TextStyle(fontSize: 16),
                ),

                SizedBox(height: 24),

                ElevatedButton(
                  onPressed: () {},
                  child: Text('Add to Cart'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Product {
  final String id;
  final String name;
  final String price;
  final String image;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
  });
}
```

#### **Example 2: Avatar → Profile Page**

```dart
// ========================================
// HOME PAGE WITH AVATAR
// ========================================
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProfilePage()),
              );
            },
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Hero(
                tag: 'profile-avatar',
                child: CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage('assets/avatar.jpg'),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Center(child: Text('Home Content')),
    );
  }
}

// ========================================
// PROFILE PAGE
// ========================================
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Column(
        children: [
          SizedBox(height: 32),

          // Hero avatar (larger)
          Hero(
            tag: 'profile-avatar',
            child: CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage('assets/avatar.jpg'),
            ),
          ),

          SizedBox(height: 24),

          Text(
            'John Doe',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 8),

          Text(
            'john.doe@example.com',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),

          SizedBox(height: 32),

          ListTile(
            leading: Icon(Icons.person),
            title: Text('Edit Profile'),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),
        ],
      ),
    );
  }
}
```

### 7.6. Best Practices

#### ✅ **DO's**

```dart
// ✅ Use unique tags
Hero(tag: 'user-${user.id}', child: avatar)

// ✅ Wrap text with Material for proper animation
Hero(
  tag: 'title',
  child: Material(
    color: Colors.transparent,
    child: Text('Title'),
  ),
)

// ✅ Same widget type on both pages
// Page 1: Image
Hero(tag: 'photo', child: Image.asset('photo.jpg'))
// Page 2: Image (same type)
Hero(tag: 'photo', child: Image.asset('photo.jpg'))

// ✅ Handle different border radius
Hero(
  tag: 'card',
  child: ClipRRect(
    borderRadius: BorderRadius.circular(radius),
    child: child,
  ),
)
```

#### ❌ **DON'T's**

```dart
// ❌ Don't use duplicate tags
Hero(tag: 'photo', child: Image1)
Hero(tag: 'photo', child: Image2)  // ❌ Same tag!

// ❌ Don't animate text without Material
Hero(
  tag: 'text',
  child: Text('Hello'),  // ❌ Will have artifacts
)

// ✅ GOOD: Wrap with Material
Hero(
  tag: 'text',
  child: Material(
    color: Colors.transparent,
    child: Text('Hello'),
  ),
)

// ❌ Don't use different widget types
// Page 1: Container
Hero(tag: 'item', child: Container(...))
// Page 2: Image (different type!)
Hero(tag: 'item', child: Image(...))  // ❌ Won't animate smoothly
```

#### 🎯 **Tips**

```dart
// Tip 1: Radial Hero (for FAB)
Hero(
  tag: 'fab',
  child: FloatingActionButton(
    onPressed: () {},
    child: Icon(Icons.add),
  ),
)

// Tip 2: Custom duration
// Use page route with custom duration
MaterialPageRoute(
  builder: (_) => NextPage(),
  // Hero animation inherits from page transition
)

// Tip 3: Disable Hero animation
Navigator.push(
  context,
  PageRouteBuilder(
    pageBuilder: (_, __, ___) => NextPage(),
    transitionDuration: Duration.zero,  // No animation
  ),
);
```

---

## 📖 BAGIAN 8: Advanced Topics

### 8.1. Staggered Animations

**Staggered animations** adalah animasi multiple elemen dengan **delay bertahap**.

**Permisalan:**
List items yang muncul satu per satu dengan delay kecil - seperti efek "waterfall".

#### **Implementation**

```dart
class StaggeredList extends StatefulWidget {
  @override
  _StaggeredListState createState() => _StaggeredListState();
}

class _StaggeredListState extends State<StaggeredList>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  final List<Interval> _intervals = [];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    // Create intervals for 5 items
    for (int i = 0; i < 5; i++) {
      final start = i * 0.1;
      final end = start + 0.5;
      _intervals.add(Interval(start, end, curve: Curves.easeOut));
    }

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Staggered Animation')),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final interval = _intervals[index];
              final value = interval.transform(_controller.value);

              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 50 * (1 - value)),
                  child: Card(
                    margin: EdgeInsets.all(16),
                    child: ListTile(
                      leading: CircleAvatar(child: Text('${index + 1}')),
                      title: Text('Item ${index + 1}'),
                      subtitle: Text('Staggered animation'),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _controller.reset();
          _controller.forward();
        },
        child: Icon(Icons.replay),
      ),
    );
  }
}
```

#### **Staggered with Multiple Properties**

```dart
class ComplexStagger extends StatefulWidget {
  @override
  _ComplexStaggerState createState() => _ComplexStaggerState();
}

class _ComplexStaggerState extends State<ComplexStagger>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late List<Animation<double>> _fadeAnimations;
  late List<Animation<double>> _slideAnimations;
  late List<Animation<double>> _scaleAnimations;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 2000),
      vsync: this,
    );

    const itemCount = 4;
    _fadeAnimations = [];
    _slideAnimations = [];
    _scaleAnimations = [];

    for (int i = 0; i < itemCount; i++) {
      final delay = i * 0.1;

      // Fade
      _fadeAnimations.add(
        Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Interval(delay, delay + 0.3, curve: Curves.easeIn),
          ),
        ),
      );

      // Slide
      _slideAnimations.add(
        Tween<double>(begin: 50, end: 0).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Interval(delay, delay + 0.4, curve: Curves.easeOut),
          ),
        ),
      );

      // Scale
      _scaleAnimations.add(
        Tween<double>(begin: 0.8, end: 1.0).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Interval(delay, delay + 0.3, curve: Curves.elasticOut),
          ),
        ),
      );
    }

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, (index) {
            return AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Opacity(
                  opacity: _fadeAnimations[index].value,
                  child: Transform.translate(
                    offset: Offset(0, _slideAnimations[index].value),
                    child: Transform.scale(
                      scale: _scaleAnimations[index].value,
                      child: Container(
                        margin: EdgeInsets.all(8),
                        width: 200,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.primaries[index % Colors.primaries.length],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            'Item ${index + 1}',
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
```

### 8.2. Physics-Based Animations

Animasi dengan **simulasi fisika** - seperti spring, gravity, friction.

#### **Spring Simulation**

```dart
class SpringAnimation extends StatefulWidget {
  @override
  _SpringAnimationState createState() => _SpringAnimationState();
}

class _SpringAnimationState extends State<SpringAnimation>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    // Spring simulation
    final spring = SpringSimulation(
      SpringDescription(
        mass: 1,
        stiffness: 100,
        damping: 10,
      ),
      0.0,  // Start
      1.0,  // End
      0.0,  // Initial velocity
    );

    _animation = _controller.drive(
      Tween<double>(begin: 0, end: 300),
    );

    _controller.animateWith(spring);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Spring Animation')),
      body: Center(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Container(
              width: _animation.value,
              height: _animation.value,
              decoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _controller.reset();
          _controller.animateWith(
            SpringSimulation(
              SpringDescription(mass: 1, stiffness: 100, damping: 10),
              0.0,
              1.0,
              0.0,
            ),
          );
        },
        child: Icon(Icons.replay),
      ),
    );
  }
}
```

### 8.3. AnimatedList

**AnimatedList** untuk animate **insert/remove items** dari list.

#### **Basic Usage**

```dart
class AnimatedListDemo extends StatefulWidget {
  @override
  _AnimatedListDemoState createState() => _AnimatedListDemoState();
}

class _AnimatedListDemoState extends State<AnimatedListDemo> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<String> _items = ['Item 1', 'Item 2', 'Item 3'];

  void _addItem() {
    final index = _items.length;
    _items.insert(index, 'Item ${index + 1}');
    _listKey.currentState?.insertItem(index);
  }

  void _removeItem(int index) {
    final removedItem = _items[index];
    _items.removeAt(index);

    _listKey.currentState?.removeItem(
      index,
      (context, animation) => _buildItem(removedItem, animation),
    );
  }

  Widget _buildItem(String item, Animation<double> animation) {
    return SizeTransition(
      sizeFactor: animation,
      child: Card(
        margin: EdgeInsets.all(8),
        child: ListTile(
          title: Text(item),
          trailing: IconButton(
            icon: Icon(Icons.delete),
            onPressed: () {
              final index = _items.indexOf(item);
              if (index != -1) _removeItem(index);
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AnimatedList')),
      body: AnimatedList(
        key: _listKey,
        initialItemCount: _items.length,
        itemBuilder: (context, index, animation) {
          return _buildItem(_items[index], animation);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addItem,
        child: Icon(Icons.add),
      ),
    );
  }
}
```

### 8.4. Performance Optimization

#### **RepaintBoundary**

```dart
// Isolate expensive repaints
RepaintBoundary(
  child: AnimatedBuilder(
    animation: _controller,
    builder: (context, child) {
      return CustomPaint(
        painter: ComplexPainter(_controller.value),
      );
    },
  ),
)
```

#### **Reduce Widget Rebuilds**

```dart
// ❌ BAD: Entire widget rebuilt every frame
class BadPerformance extends StatefulWidget {
  @override
  _BadPerformanceState createState() => _BadPerformanceState();
}

class _BadPerformanceState extends State<BadPerformance>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _controller.addListener(() {
      setState(() {});  // ❌ Rebuilds everything!
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ExpensiveWidget1(),  // ❌ Rebuilt every frame
        Container(
          width: _controller.value * 300,
          height: 100,
          color: Colors.blue,
        ),
        ExpensiveWidget2(),  // ❌ Rebuilt every frame
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

// ✅ GOOD: Only animated widget rebuilt
class GoodPerformance extends StatefulWidget {
  @override
  _GoodPerformanceState createState() => _GoodPerformanceState();
}

class _GoodPerformanceState extends State<GoodPerformance>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ExpensiveWidget1(),  // ✅ const - never rebuilt

        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Container(
              width: _controller.value * 300,
              height: 100,
              color: Colors.blue,
            );
          },
        ),

        const ExpensiveWidget2(),  // ✅ const - never rebuilt
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class ExpensiveWidget1 extends StatelessWidget {
  const ExpensiveWidget1({super.key});

  @override
  Widget build(BuildContext context) {
    // Expensive build logic
    return Container(height: 100, color: Colors.red);
  }
}

class ExpensiveWidget2 extends StatelessWidget {
  const ExpensiveWidget2({super.key});

  @override
  Widget build(BuildContext context) {
    // Expensive build logic
    return Container(height: 100, color: Colors.green);
  }
}
```

---

## 📖 BAGIAN 9: Best Practices & Tips

### 9.1. Kapan Pakai Implicit vs Explicit?

```dart
// ══════════════════════════════════════════════════════
// USE IMPLICIT WHEN:
// ══════════════════════════════════════════════════════

// 1. Simple property changes
AnimatedContainer(
  duration: Duration(milliseconds: 300),
  width: _isExpanded ? 200 : 100,
)

// 2. One-off animations
AnimatedOpacity(
  opacity: _isVisible ? 1.0 : 0.0,
  duration: Duration(milliseconds: 500),
)

// 3. Prototyping quickly
AnimatedAlign(
  alignment: _alignment,
  duration: Duration(milliseconds: 200),
)

// ══════════════════════════════════════════════════════
// USE EXPLICIT WHEN:
// ══════════════════════════════════════════════════════

// 1. Need precise control
AnimatedBuilder(
  animation: _controller,
  builder: (context, child) {
    // Custom logic
  },
)

// 2. Multiple synchronized animations
FadeTransition(
  opacity: _fadeAnimation,
  child: SlideTransition(
    position: _slideAnimation,
    child: widget,
  ),
)

// 3. Complex sequences
TweenSequence([
  TweenSequenceItem(tween: ..., weight: 1),
  TweenSequenceItem(tween: ..., weight: 2),
])

// 4. Reusable animations
class ReusableAnimation extends StatelessWidget {
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: animation, child: ...);
  }
}
```

### 9.2. Performance Tips

```dart
// ✅ 1. Use const widgets
const Text('Static')

// ✅ 2. Use RepaintBoundary
RepaintBoundary(
  child: AnimatedWidget(...),
)

// ✅ 3. Use AnimatedBuilder instead of setState
AnimatedBuilder(
  animation: _controller,
  builder: (context, child) {
    // Only this rebuilds
  },
)

// ✅ 4. Reuse child in AnimatedBuilder
AnimatedBuilder(
  animation: _controller,
  child: const ExpensiveWidget(),  // ✅ Not rebuilt
  builder: (context, child) {
    return Transform.rotate(
      angle: _controller.value * 2 * pi,
      child: child,  // ✅ Reuse
    );
  },
)

// ✅ 5. Use appropriate duration
Duration(milliseconds: 200)  // UI feedback
Duration(milliseconds: 300)  // Standard transition
Duration(milliseconds: 500)  // Emphasis

// ❌ 6. Don't overuse animations
// Too many animations = overwhelming
// Choose key moments to animate

// ✅ 7. Profile with Flutter DevTools
// Check for jank (dropped frames)
// Use Timeline view
```

### 9.3. Common Mistakes

```dart
// ❌ MISTAKE 1: Forgetting to dispose
class BadWidget extends StatefulWidget {
  @override
  _BadWidgetState createState() => _BadWidgetState();
}

class _BadWidgetState extends State<BadWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );
  }

  // ❌ Missing dispose!

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

// ✅ FIXED:
@override
void dispose() {
  _controller.dispose();
  super.dispose();
}

// ❌ MISTAKE 2: Creating controller in build()
@override
Widget build(BuildContext context) {
  final controller = AnimationController(...);  // ❌ BAD!
  return Container();
}

// ✅ FIXED: Create in initState()
@override
void initState() {
  super.initState();
  _controller = AnimationController(...);
}

// ❌ MISTAKE 3: No unique key in AnimatedSwitcher
AnimatedSwitcher(
  duration: Duration(milliseconds: 300),
  child: Text('$value'),  // ❌ No key!
)

// ✅ FIXED:
AnimatedSwitcher(
  duration: Duration(milliseconds: 300),
  child: Text(
    '$value',
    key: ValueKey<int>(value),  // ✅ Unique key
  ),
)

// ❌ MISTAKE 4: Hero with duplicate tags
// Page 1:
Hero(tag: 'photo', child: Image1)
Hero(tag: 'photo', child: Image2)  // ❌ Duplicate!

// ✅ FIXED: Use unique tags
Hero(tag: 'photo-1', child: Image1)
Hero(tag: 'photo-2', child: Image2)

// ❌ MISTAKE 5: Too long duration
AnimatedContainer(
  duration: Duration(seconds: 5),  // ❌ Too slow!
)

// ✅ FIXED: Use appropriate duration
AnimatedContainer(
  duration: Duration(milliseconds: 300),  // ✅ Snappy
)
```

### 9.4. Animation Cheat Sheet

```dart
// ══════════════════════════════════════════════════════
// QUICK REFERENCE
// ══════════════════════════════════════════════════════

// FADE IN/OUT
AnimatedOpacity(
  opacity: _visible ? 1.0 : 0.0,
  duration: Duration(milliseconds: 300),
  child: widget,
)

// SCALE
AnimatedContainer(
  duration: Duration(milliseconds: 300),
  transform: Matrix4.identity()..scale(_scale),
  child: widget,
)

// SLIDE
AnimatedContainer(
  duration: Duration(milliseconds: 300),
  transform: Matrix4.translationValues(_x, _y, 0),
  child: widget,
)

// ROTATE
AnimatedContainer(
  duration: Duration(milliseconds: 300),
  transform: Matrix4.rotationZ(_angle),
  child: widget,
)

// COLOR
AnimatedContainer(
  duration: Duration(milliseconds: 300),
  color: _color,
  child: widget,
)

// SIZE
AnimatedContainer(
  duration: Duration(milliseconds: 300),
  width: _width,
  height: _height,
  child: widget,
)

// POSITION (in Stack)
AnimatedPositioned(
  duration: Duration(milliseconds: 300),
  top: _top,
  left: _left,
  child: widget,
)

// CROSS FADE
AnimatedCrossFade(
  firstChild: widget1,
  secondChild: widget2,
  crossFadeState: _show ? CrossFadeState.showFirst : CrossFadeState.showSecond,
  duration: Duration(milliseconds: 300),
)

// SWITCHER
AnimatedSwitcher(
  duration: Duration(milliseconds: 300),
  child: widget,  // With unique key!
)

// HERO
// Page 1:
Hero(tag: 'unique-tag', child: widget1)
// Page 2:
Hero(tag: 'unique-tag', child: widget2)
```

### 9.5. Recommended Durations

```dart
// UI Feedback (immediate response)
Duration(milliseconds: 100-200)
// Example: Button press, toggle switch

// Standard Transitions
Duration(milliseconds: 300-400)
// Example: Page navigation, modal popup

// Emphasis & Attention
Duration(milliseconds: 500-800)
// Example: Success animation, celebration

// Long Form Animations
Duration(seconds: 1-2)
// Example: Onboarding, tutorial

// Background/Ambient
Duration(seconds: 3-5)
// Example: Loading spinner, pulse effect
```

### 9.6. Testing Animations

```dart
// Use fake async for testing
testWidgets('Animation completes', (tester) async {
  await tester.pumpWidget(MyAnimatedWidget());

  // Start animation
  await tester.tap(find.byType(ElevatedButton));
  await tester.pump();

  // Animation in progress
  await tester.pump(Duration(milliseconds: 150));

  // Animation completed
  await tester.pumpAndSettle();

  // Verify final state
  expect(find.text('Completed'), findsOneWidget);
});
```

---

## 🎯 RANGKUMAN AKHIR

### ✅ Yang Sudah Dipelajari:

1. **Konsep Dasar Animasi**

   - Apa itu animasi
   - Implicit vs Explicit
   - 60 FPS performance

2. **AnimationController**

   - Create, dispose lifecycle
   - forward(), reverse(), repeat()
   - addListener(), addStatusListener()

3. **Tween**

   - Built-in tweens (double, Color, Size, dll)
   - Custom tweens
   - TweenSequence

4. **Curves**

   - Built-in curves (40+)
   - CurvedAnimation
   - Custom curves

5. **Implicit Animations** (10 widgets)

   - AnimatedContainer, AnimatedOpacity
   - AnimatedPositioned, AnimatedAlign
   - AnimatedPadding, AnimatedDefaultTextStyle
   - AnimatedCrossFade, AnimatedSwitcher
   - TweenAnimationBuilder

6. **Explicit Animations** (7 widgets)

   - AnimatedBuilder
   - FadeTransition, ScaleTransition
   - SlideTransition, RotationTransition
   - PositionedTransition
   - Custom transitions

7. **Hero Animations**

   - Basic implementation
   - Image gallery
   - Custom flight

8. **Advanced Topics**

   - Staggered animations
   - Physics-based animations
   - AnimatedList
   - Performance optimization

9. **Best Practices**
   - Implicit vs Explicit decision
   - Performance tips
   - Common mistakes
   - Cheat sheet

### 🚀 Next Steps:

1. Practice dengan contoh-contoh di file Dart
2. Combine animations untuk efek kompleks
3. Experiment dengan custom curves dan tweens
4. Profile animasi dengan DevTools
5. Build complete animated app!

---

**Selamat! Anda telah menguasai Animasi Dasar Flutter! 🎉**

---

## 📝 Status Pembuatan Materi

- ✅ **Bagian 1**: Konsep Dasar Animasi (SELESAI)
- ✅ **Bagian 2**: AnimationController (SELESAI)
- ✅ **Bagian 3**: Tween (SELESAI)
- ✅ **Bagian 4**: Curves (SELESAI)
- ✅ **Bagian 5**: Implicit Animations (SELESAI)
- ✅ **Bagian 6**: Explicit Animations (SELESAI)
- ✅ **Bagian 7**: Hero Animations (SELESAI)
- ✅ **Bagian 8**: Advanced Topics (SELESAI)
- ✅ **Bagian 9**: Best Practices (SELESAI)

**📖 MATERI LENGKAP - SIAP UNTUK FILE DART!**
