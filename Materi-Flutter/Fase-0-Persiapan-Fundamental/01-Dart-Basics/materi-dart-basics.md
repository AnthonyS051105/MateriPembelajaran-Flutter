# Materi: Dart Basics - Dasar Pemrograman Dart

## 📚 Pengenalan Dart

**Dart** adalah bahasa pemrograman yang dikembangkan oleh Google. Dart adalah bahasa yang digunakan Flutter untuk membuat aplikasi mobile, web, dan desktop. Dart adalah bahasa yang mudah dipelajari, type-safe, dan memiliki performa tinggi.

### Kenapa Harus Belajar Dart?

- **Flutter menggunakan Dart**: Semua kode Flutter ditulis dalam Dart
- **Type-safe**: Membantu mencegah bug di compile-time
- **Performa tinggi**: Dart dikompilasi menjadi native code
- **Modern**: Mendukung fitur pemrograman modern seperti async/await, null safety, dll

---

## 🎯 Konsep Fundamental Dart

### 1. Variables & Data Types

#### **Variable**

Variable adalah tempat untuk menyimpan data dalam program. Dalam Dart, ada beberapa cara untuk mendeklarasikan variable:

```dart
// Cara 1: Menggunakan tipe data eksplisit
int umur = 25;
String nama = "Anthony";
double tinggi = 175.5;
bool isMahasiswa = true;

// Cara 2: Menggunakan var (Dart akan otomatis mendeteksi tipe)
var kota = "Jakarta";  // Dart tahu ini String
var jumlah = 100;       // Dart tahu ini int

// Cara 3: Menggunakan dynamic (tipe bisa berubah)
dynamic data = "Text";
data = 123;  // OK, bisa berubah tipe

// Cara 4: Menggunakan final & const (tidak bisa diubah)
final tanggalLahir = "05-01-2000";  // Nilai ditentukan saat runtime
const PI = 3.14159;                  // Nilai ditentukan saat compile-time
```

#### **Data Types (Tipe Data)**

| Tipe Data | Deskripsi            | Contoh                |
| --------- | -------------------- | --------------------- |
| `int`     | Bilangan bulat       | `42`, `-10`, `0`      |
| `double`  | Bilangan desimal     | `3.14`, `-0.5`, `2.0` |
| `String`  | Teks/karakter        | `"Hello"`, `'Dart'`   |
| `bool`    | Boolean (true/false) | `true`, `false`       |
| `List`    | Daftar/Array         | `[1, 2, 3]`           |
| `Map`     | Key-value pairs      | `{"nama": "Ali"}`     |
| `Set`     | Koleksi unik         | `{1, 2, 3}`           |
| `dynamic` | Tipe dinamis         | Bisa apa saja         |

---

### 2. String Manipulation

String adalah teks yang diapit oleh tanda kutip:

```dart
String nama = "Anthony";
String kalimat = 'Belajar Flutter';

// String interpolation: memasukkan variable ke dalam string
String salam = "Halo, nama saya $nama";
String info = "Umur saya ${25 + 5} tahun";  // Bisa pakai expression

// String concatenation: menggabungkan string
String gabungan = "Hello " + "World";

// Multiline string
String alamat = '''
Jalan Sudirman No. 123
Jakarta Pusat
Indonesia
''';
```

**Syntax Penting String:**

- `$variable` - Memasukkan variable ke string
- `${expression}` - Memasukkan hasil expression ke string
- `'''...'''` atau `"""..."""` - String multiline
- `.length` - Mendapat panjang string
- `.toUpperCase()` - Mengubah ke huruf besar
- `.toLowerCase()` - Mengubah ke huruf kecil
- `.trim()` - Menghapus spasi di awal/akhir

---

### 3. Operators (Operator)

#### **Arithmetic Operators (Operator Aritmatika)**

```dart
int a = 10;
int b = 3;

print(a + b);  // 13 (penjumlahan)
print(a - b);  // 7  (pengurangan)
print(a * b);  // 30 (perkalian)
print(a / b);  // 3.333... (pembagian menghasilkan double)
print(a ~/ b); // 3  (pembagian integer)
print(a % b);  // 1  (modulo/sisa bagi)
```

#### **Comparison Operators (Operator Perbandingan)**

```dart
print(5 == 5);  // true  (sama dengan)
print(5 != 3);  // true  (tidak sama dengan)
print(5 > 3);   // true  (lebih besar)
print(5 < 3);   // false (lebih kecil)
print(5 >= 5);  // true  (lebih besar atau sama dengan)
print(5 <= 3);  // false (lebih kecil atau sama dengan)
```

#### **Logical Operators (Operator Logika)**

```dart
bool a = true;
bool b = false;

print(a && b);  // false (AND: keduanya harus true)
print(a || b);  // true  (OR: salah satu true)
print(!a);      // false (NOT: membalikkan nilai)
```

---

### 4. Control Flow (Alur Kendali)

#### **If-Else Statement**

```dart
int nilai = 85;

if (nilai >= 90) {
  print("Grade A");
} else if (nilai >= 80) {
  print("Grade B");
} else if (nilai >= 70) {
  print("Grade C");
} else {
  print("Grade D");
}
```

#### **Switch-Case Statement**

```dart
String hari = "Senin";

switch (hari) {
  case "Senin":
  case "Selasa":
  case "Rabu":
  case "Kamis":
  case "Jumat":
    print("Hari kerja");
    break;
  case "Sabtu":
  case "Minggu":
    print("Akhir pekan");
    break;
  default:
    print("Hari tidak valid");
}
```

#### **Ternary Operator**

```dart
int umur = 18;
String status = umur >= 17 ? "Dewasa" : "Anak-anak";
print(status);  // Output: Dewasa
```

---

### 5. Loops (Perulangan)

#### **For Loop**

```dart
// For loop biasa
for (int i = 0; i < 5; i++) {
  print("Iterasi ke-$i");
}

// For-in loop (untuk collection)
List<String> buah = ["Apel", "Jeruk", "Mangga"];
for (String item in buah) {
  print(item);
}
```

#### **While Loop**

```dart
int counter = 0;
while (counter < 5) {
  print("Counter: $counter");
  counter++;
}
```

#### **Do-While Loop**

```dart
int num = 0;
do {
  print("Num: $num");
  num++;
} while (num < 3);
```

---

### 6. Collections (Koleksi Data)

#### **List (Array)**

```dart
// Membuat list
List<int> angka = [1, 2, 3, 4, 5];
List<String> nama = ["Ali", "Budi", "Citra"];

// Akses element
print(angka[0]);  // 1 (index dimulai dari 0)

// Menambah element
angka.add(6);
angka.addAll([7, 8, 9]);

// Menghapus element
angka.remove(3);        // Menghapus nilai 3
angka.removeAt(0);      // Menghapus index 0

// Properties & methods penting
print(angka.length);    // Jumlah element
print(angka.isEmpty);   // Apakah kosong?
print(angka.first);     // Element pertama
print(angka.last);      // Element terakhir
```

#### **Map (Dictionary)**

```dart
// Membuat map
Map<String, dynamic> mahasiswa = {
  "nama": "Anthony",
  "umur": 20,
  "jurusan": "Informatika"
};

// Akses value
print(mahasiswa["nama"]);  // Anthony

// Menambah/update
mahasiswa["ipk"] = 3.75;
mahasiswa["umur"] = 21;

// Menghapus
mahasiswa.remove("jurusan");

// Properties & methods penting
print(mahasiswa.keys);      // Semua key
print(mahasiswa.values);    // Semua value
print(mahasiswa.length);    // Jumlah pasangan key-value
```

#### **Set (Koleksi Unik)**

```dart
// Set tidak mengizinkan duplikat
Set<int> angkaUnik = {1, 2, 3, 4, 5};
angkaUnik.add(3);  // Tidak akan ditambahkan (sudah ada)

print(angkaUnik);  // {1, 2, 3, 4, 5}
```

---

### 7. Functions (Fungsi)

#### **Function Dasar**

```dart
// Function tanpa return value (void)
void sapaPengguna() {
  print("Halo Pengguna!");
}

// Function dengan return value
int tambah(int a, int b) {
  return a + b;
}

// Function dengan parameter opsional
String salam([String nama = "Tamu"]) {
  return "Halo, $nama!";
}

// Function dengan named parameters
void buatProfile({required String nama, int umur = 0, String? kota}) {
  print("Nama: $nama, Umur: $umur, Kota: ${kota ?? 'Tidak diketahui'}");
}

// Arrow function (untuk function sederhana)
int kali(int a, int b) => a * b;

// Penggunaan:
sapaPengguna();
print(tambah(5, 3));           // 8
print(salam());                // Halo, Tamu!
print(salam("Anthony"));       // Halo, Anthony!
buatProfile(nama: "Ali", umur: 25, kota: "Jakarta");
print(kali(4, 5));            // 20
```

**Syntax Penting Function:**

- `void` - Function tidak mengembalikan nilai
- `return` - Mengembalikan nilai dari function
- `[]` - Parameter opsional
- `{}` - Named parameters
- `required` - Named parameter yang wajib diisi
- `?` - Nullable type (bisa null)
- `??` - Null-aware operator (nilai default jika null)
- `=>` - Arrow function untuk single expression

---

### 8. Object-Oriented Programming (OOP)

#### **Class & Object**

```dart
// Definisi class
class Mahasiswa {
  // Properties (attributes)
  String nama;
  int umur;
  String jurusan;

  // Constructor
  Mahasiswa(this.nama, this.umur, this.jurusan);

  // Named constructor
  Mahasiswa.guest() : nama = "Guest", umur = 0, jurusan = "Unknown";

  // Method
  void perkenalan() {
    print("Halo, nama saya $nama, umur $umur tahun, jurusan $jurusan");
  }

  // Getter
  String get info => "$nama - $jurusan";

  // Setter
  set ubahUmur(int umurBaru) {
    if (umurBaru > 0) {
      umur = umurBaru;
    }
  }
}

// Membuat object
Mahasiswa mhs1 = Mahasiswa("Anthony", 20, "Informatika");
mhs1.perkenalan();

Mahasiswa guest = Mahasiswa.guest();
print(guest.info);
```

#### **Inheritance (Pewarisan)**

```dart
// Parent class
class Kendaraan {
  String merk;
  int tahun;

  Kendaraan(this.merk, this.tahun);

  void info() {
    print("Kendaraan: $merk ($tahun)");
  }
}

// Child class
class Mobil extends Kendaraan {
  int jumlahPintu;

  // Constructor dengan super
  Mobil(String merk, int tahun, this.jumlahPintu) : super(merk, tahun);

  // Override method
  @override
  void info() {
    super.info();  // Memanggil method parent
    print("Jumlah pintu: $jumlahPintu");
  }
}

// Penggunaan
Mobil mobil1 = Mobil("Toyota", 2023, 4);
mobil1.info();
```

#### **Abstract Class & Interface**

```dart
// Abstract class (tidak bisa diinstansiasi langsung)
abstract class Hewan {
  String nama;

  Hewan(this.nama);

  // Abstract method (harus diimplementasi di child)
  void bersuara();

  // Concrete method
  void info() {
    print("Nama hewan: $nama");
  }
}

// Implementasi
class Kucing extends Hewan {
  Kucing(String nama) : super(nama);

  @override
  void bersuara() {
    print("Meong!");
  }
}

// Penggunaan
Kucing kucing = Kucing("Kitty");
kucing.info();
kucing.bersuara();
```

---

### 9. Null Safety

Dart mendukung **null safety** untuk mencegah null pointer errors:

```dart
// Non-nullable (tidak bisa null)
String nama = "Anthony";
// nama = null;  // ERROR!

// Nullable (bisa null)
String? alamat;  // Otomatis null
alamat = "Jakarta";
alamat = null;  // OK

// Null-aware operators
String? username;

// 1. ?? (jika null, pakai nilai default)
String display = username ?? "Guest";

// 2. ??= (assign jika null)
username ??= "Default User";

// 3. ?. (safe navigation)
String? email;
int? panjang = email?.length;  // Tidak error meskipun email null

// 4. ! (assertion, yakin tidak null)
String emailPasti = email!;  // HATI-HATI: akan error jika email null
```

---

### 10. Async Programming

Untuk operasi yang membutuhkan waktu (network, file I/O), gunakan async/await:

```dart
// Future: hasil yang akan tersedia di masa depan
Future<String> ambilData() async {
  // Simulasi delay (misal network request)
  await Future.delayed(Duration(seconds: 2));
  return "Data berhasil diambil";
}

// Menggunakan async/await
void main() async {
  print("Mulai...");

  String hasil = await ambilData();
  print(hasil);

  print("Selesai");
}

// Menangani error
Future<void> prosesData() async {
  try {
    String data = await ambilData();
    print(data);
  } catch (e) {
    print("Error: $e");
  } finally {
    print("Proses selesai");
  }
}
```

---

## 📝 Daftar Syntax Penting Dart

| Syntax       | Arti                                               | Contoh                            |
| ------------ | -------------------------------------------------- | --------------------------------- |
| `var`        | Deklarasi variable dengan type inference           | `var nama = "Ali";`               |
| `final`      | Variable yang nilainya tidak bisa diubah (runtime) | `final pi = 3.14;`                |
| `const`      | Konstanta compile-time                             | `const MAX = 100;`                |
| `?`          | Nullable type                                      | `String? nama;`                   |
| `!`          | Null assertion                                     | `nama!`                           |
| `??`         | Null-coalescing operator                           | `nilai ?? 0`                      |
| `?.`         | Null-aware access                                  | `user?.name`                      |
| `=>`         | Arrow function                                     | `int add(a, b) => a + b;`         |
| `async`      | Function asynchronous                              | `Future<void> getData() async {}` |
| `await`      | Menunggu Future selesai                            | `await getData();`                |
| `extends`    | Inheritance                                        | `class Dog extends Animal {}`     |
| `implements` | Implement interface                                | `class Cat implements Animal {}`  |
| `@override`  | Override method parent                             | `@override void run() {}`         |
| `this`       | Referensi ke object saat ini                       | `this.nama`                       |
| `super`      | Referensi ke parent class                          | `super.method()`                  |
| `required`   | Named parameter wajib                              | `{required String name}`          |

---

## 💡 Tips Belajar Dart

1. **Praktik di DartPad**: Coba semua contoh di [dartpad.dev](https://dartpad.dev)
2. **Fokus pada Null Safety**: Ini sangat penting di Flutter modern
3. **Pahami OOP**: Flutter sangat bergantung pada konsep OOP
4. **Latihan Async/Await**: Penting untuk network requests di Flutter
5. **Baca Error Messages**: Dart memiliki error messages yang informatif

---

## 🎯 Rangkuman

Anda telah mempelajari:
✅ Variables & Data Types
✅ String Manipulation
✅ Operators
✅ Control Flow (if-else, switch, ternary)
✅ Loops (for, while, do-while)
✅ Collections (List, Map, Set)
✅ Functions
✅ OOP (Class, Inheritance, Abstract)
✅ Null Safety
✅ Async Programming

**Next Step**: Praktikkan dengan membuat program calculator sederhana!
