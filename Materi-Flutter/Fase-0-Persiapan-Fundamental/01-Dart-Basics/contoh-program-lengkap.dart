// ============================================
// PROGRAM LENGKAP: SISTEM MANAJEMEN MAHASISWA
// ============================================
// Program ini mencakup semua konsep Dart yang telah dipelajari:
// - Variables & Data Types
// - String Manipulation
// - Operators
// - Control Flow
// - Loops
// - Collections (List, Map)
// - Functions
// - OOP (Class, Inheritance)
// - Null Safety
// - Input/Output

import 'dart:io'; // Import untuk input/output console

// ============================================
// BAGIAN 1: DEFINISI CLASS
// ============================================

/// Class Mahasiswa merepresentasikan data mahasiswa
/// Menggunakan null safety (?), getter, setter, dan methods
class Mahasiswa {
  // Properties (attributes)
  String _nim; // Private property (dimulai dengan _)
  String nama;
  int umur;
  String jurusan;
  double _ipk; // Private property
  List<double> nilaiSemester; // List untuk menyimpan nilai per semester

  // Constructor
  // this._nim artinya: parameter nim akan langsung assign ke property _nim
  Mahasiswa(this._nim, this.nama, this.umur, this.jurusan, this._ipk)
      : nilaiSemester = []; // Initialize list kosong

  // Named constructor - cara alternatif membuat object
  // Digunakan untuk membuat mahasiswa baru tanpa data lengkap
  Mahasiswa.mahasiswaBaru(String nim, String nama, String jurusan)
      : _nim = nim,
        nama = nama,
        umur = 18, // Default umur
        jurusan = jurusan,
        _ipk = 0.0,
        nilaiSemester = [];

  // Getter - untuk mengakses private property
  // Syntax: namaGetter => returnValue (arrow function)
  String get nim => _nim; // Membaca NIM

  double get ipk => _ipk; // Membaca IPK

  // Getter dengan logic
  // Menentukan predikat berdasarkan IPK
  String get predikat {
    if (_ipk >= 3.75) {
      return "Summa Cum Laude"; // IPK >= 3.75
    } else if (_ipk >= 3.50) {
      return "Cum Laude"; // IPK 3.50 - 3.74
    } else if (_ipk >= 3.00) {
      return "Sangat Memuaskan"; // IPK 3.00 - 3.49
    } else if (_ipk >= 2.75) {
      return "Memuaskan"; // IPK 2.75 - 2.99
    } else {
      return "Cukup"; // IPK < 2.75
    }
  }

  // Getter untuk status mahasiswa
  String get statusAkademik {
    // Ternary operator: kondisi ? nilaiJikaTrue : nilaiJikaFalse
    return _ipk >= 2.00 ? "Aktif" : "Warning"; // IPK < 2.00 dapat warning
  }

  // Setter - untuk mengubah private property dengan validasi
  set ipk(double ipkBaru) {
    // Validasi: IPK harus antara 0.0 - 4.0
    if (ipkBaru >= 0.0 && ipkBaru <= 4.0) {
      _ipk = ipkBaru; // Update IPK jika valid
    } else {
      print("❌ Error: IPK harus antara 0.0 - 4.0");
    }
  }

  // Method - function di dalam class
  // Method untuk menampilkan informasi lengkap mahasiswa
  void tampilkanInfo() {
    print("\n╔════════════════════════════════════════╗");
    print("║       INFORMASI MAHASISWA              ║");
    print("╚════════════════════════════════════════╝");
    // String interpolation: $variable untuk memasukkan nilai variable
    print("NIM        : $_nim");
    print("Nama       : $nama");
    print("Umur       : $umur tahun");
    print("Jurusan    : $jurusan");
    // ${expression} untuk memasukkan hasil expression/function
    print("IPK        : ${_ipk.toStringAsFixed(2)}"); // Format 2 desimal
    print("Predikat   : $predikat");
    print("Status     : $statusAkademik");
    print("Semester   : ${nilaiSemester.length}"); // Jumlah semester
  }

  // Method untuk menambah nilai semester
  void tambahNilaiSemester(double nilai) {
    // Validasi nilai
    if (nilai >= 0.0 && nilai <= 4.0) {
      nilaiSemester.add(nilai); // Menambah nilai ke list
      hitungIPK(); // Recalculate IPK setelah tambah nilai
      print("✅ Nilai semester ${nilaiSemester.length} berhasil ditambahkan");
    } else {
      print("❌ Error: Nilai harus antara 0.0 - 4.0");
    }
  }

  // Method untuk menghitung IPK dari rata-rata nilai semester
  void hitungIPK() {
    // Cek apakah ada nilai
    if (nilaiSemester.isEmpty) {
      _ipk = 0.0;
      return; // Keluar dari function
    }

    // Hitung total nilai
    double total = 0;
    // For-in loop: iterasi setiap element di list
    for (double nilai in nilaiSemester) {
      total += nilai; // total = total + nilai
    }

    // Hitung rata-rata
    _ipk = total / nilaiSemester.length;
  }

  // Method untuk melihat riwayat nilai per semester
  void tampilkanRiwayatNilai() {
    print("\n📊 Riwayat Nilai Per Semester:");
    // isEmpty: cek apakah list kosong
    if (nilaiSemester.isEmpty) {
      print("   Belum ada nilai.");
      return;
    }

    // Loop dengan index menggunakan for biasa
    // i dimulai dari 0, increment i++ setiap iterasi
    for (int i = 0; i < nilaiSemester.length; i++) {
      // ${i + 1} karena index dimulai dari 0, tapi semester dari 1
      // ${nilaiSemester[i].toStringAsFixed(2)} akses element ke-i dan format 2 desimal
      print(
          "   Semester ${i + 1}: ${nilaiSemester[i].toStringAsFixed(2)} (${_getNilaiHuruf(nilaiSemester[i])})");
    }
  }

  // Private method (dimulai dengan _)
  // Mengkonversi nilai angka ke huruf (A, B, C, D, E)
  String _getNilaiHuruf(double nilai) {
    // If-else if-else ladder
    if (nilai >= 3.75) {
      return "A";
    } else if (nilai >= 3.00) {
      return "B";
    } else if (nilai >= 2.00) {
      return "C";
    } else if (nilai >= 1.00) {
      return "D";
    } else {
      return "E";
    }
  }

  // Method untuk update data mahasiswa
  void updateData({String? namaBaru, int? umurBaru, String? jurusanBaru}) {
    // Named parameters dengan null safety
    // ?. adalah null-aware operator: hanya execute jika tidak null
    // ?? adalah null-coalescing: jika null gunakan nilai setelah ??

    // Jika namaBaru tidak null, update nama
    nama = namaBaru ?? nama; // Jika namaBaru null, pakai nama yang lama
    umur = umurBaru ?? umur; // Jika umurBaru null, pakai umur yang lama
    jurusan = jurusanBaru ?? jurusan; // Jika jurusanBaru null, pakai jurusan yang lama

    print("✅ Data mahasiswa berhasil diupdate");
  }
}

// ============================================
// BAGIAN 2: INHERITANCE (PEWARISAN)
// ============================================

/// Class MahasiswaBerprestasi mewarisi dari Mahasiswa
/// Menambahkan properties dan methods spesifik untuk mahasiswa berprestasi
class MahasiswaBerprestasi extends Mahasiswa {
  List<String> daftarPrestasi; // List prestasi
  double? beasiswaPerBulan; // Nullable: mungkin tidak dapat beasiswa

  // Constructor dengan super untuk memanggil constructor parent
  MahasiswaBerprestasi(
    String nim,
    String nama,
    int umur,
    String jurusan,
    double ipk,
    this.daftarPrestasi, // Additional parameter
    this.beasiswaPerBulan, // Additional parameter
  ) : super(nim, nama, umur, jurusan, ipk); // Panggil constructor Mahasiswa

  // Override method dari parent class
  // @override adalah annotation yang menandakan ini override
  @override
  void tampilkanInfo() {
    super.tampilkanInfo(); // Panggil method parent dulu

    // Tambahkan info spesifik
    print("─────────────────────────────────────────");
    print("🏆 Status     : Mahasiswa Berprestasi");
    print("🎖️  Prestasi   : ${daftarPrestasi.length} prestasi");

    // Null-aware: cek beasiswa null atau tidak
    if (beasiswaPerBulan != null) {
      // ! adalah null assertion: yakin tidak null
      print(
          "💰 Beasiswa   : Rp ${_formatRupiah(beasiswaPerBulan!)} per bulan");
    } else {
      print("💰 Beasiswa   : Tidak ada");
    }
  }

  // Method untuk menampilkan daftar prestasi
  void tampilkanPrestasi() {
    print("\n🏆 Daftar Prestasi:");
    if (daftarPrestasi.isEmpty) {
      print("   Belum ada prestasi.");
      return;
    }

    // Loop dengan index
    for (int i = 0; i < daftarPrestasi.length; i++) {
      print("   ${i + 1}. ${daftarPrestasi[i]}");
    }
  }

  // Method untuk menambah prestasi
  void tambahPrestasi(String prestasi) {
    daftarPrestasi.add(prestasi);
    print("✅ Prestasi '$prestasi' berhasil ditambahkan");

    // Auto-update beasiswa jika prestasi >= 3 dan belum dapat beasiswa
    if (daftarPrestasi.length >= 3 && beasiswaPerBulan == null) {
      beasiswaPerBulan = 1000000; // Rp 1.000.000
      print("🎉 Selamat! Anda mendapat beasiswa Rp 1.000.000/bulan");
    }
  }

  // Helper method untuk format rupiah
  String _formatRupiah(double nominal) {
    // Konversi ke string dan format dengan pemisah ribuan
    String str = nominal.toInt().toString();
    String result = '';

    // Loop dari belakang, tambahkan . setiap 3 digit
    int counter = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      if (counter == 3) {
        result = '.$result';
        counter = 0;
      }
      result = str[i] + result;
      counter++;
    }

    return result;
  }
}

// ============================================
// BAGIAN 3: COLLECTION & DATA MANAGEMENT
// ============================================

/// Class untuk mengelola database mahasiswa
class DatabaseMahasiswa {
  // Map untuk menyimpan mahasiswa dengan NIM sebagai key
  // Key: String (NIM), Value: Mahasiswa object
  Map<String, Mahasiswa> _data = {};

  // Getter untuk mendapat jumlah mahasiswa
  int get jumlahMahasiswa => _data.length;

  // Method untuk menambah mahasiswa
  bool tambahMahasiswa(Mahasiswa mhs) {
    // Cek apakah NIM sudah ada
    if (_data.containsKey(mhs.nim)) {
      print("❌ Error: NIM ${mhs.nim} sudah terdaftar");
      return false; // Gagal
    }

    // Tambahkan ke map
    _data[mhs.nim] = mhs; // Syntax map: map[key] = value
    print("✅ Mahasiswa ${mhs.nama} berhasil ditambahkan");
    return true; // Berhasil
  }

  // Method untuk mencari mahasiswa berdasarkan NIM
  // Return type nullable: Mahasiswa? (bisa return null jika tidak ketemu)
  Mahasiswa? cariMahasiswa(String nim) {
    // [] untuk akses map, return null jika key tidak ada
    return _data[nim];
  }

  // Method untuk menghapus mahasiswa
  bool hapusMahasiswa(String nim) {
    // Cek apakah NIM ada
    if (!_data.containsKey(nim)) {
      print("❌ Error: NIM $nim tidak ditemukan");
      return false;
    }

    // Hapus dari map
    Mahasiswa? mhs = _data.remove(nim); // remove return value yang dihapus
    print("✅ Mahasiswa ${mhs?.nama} berhasil dihapus");
    return true;
  }

  // Method untuk menampilkan semua mahasiswa
  void tampilkanSemuaMahasiswa() {
    print("\n╔════════════════════════════════════════╗");
    print("║       DAFTAR SEMUA MAHASISWA           ║");
    print("╚════════════════════════════════════════╝");

    if (_data.isEmpty) {
      print("Database kosong.");
      return;
    }

    // Iterasi map menggunakan forEach
    // forEach menerima function sebagai parameter
    int no = 1;
    _data.forEach((nim, mahasiswa) {
      // nim adalah key, mahasiswa adalah value
      print("\n$no. NIM: $nim");
      print("   Nama: ${mahasiswa.nama}");
      print("   Jurusan: ${mahasiswa.jurusan}");
      print("   IPK: ${mahasiswa.ipk.toStringAsFixed(2)}");
      no++;
    });
  }

  // Method untuk mencari mahasiswa berdasarkan jurusan
  List<Mahasiswa> cariByJurusan(String jurusan) {
    List<Mahasiswa> hasil = [];

    // Iterasi semua mahasiswa
    _data.forEach((nim, mhs) {
      // String comparison (case-insensitive)
      if (mhs.jurusan.toLowerCase() == jurusan.toLowerCase()) {
        hasil.add(mhs);
      }
    });

    return hasil;
  }

  // Method untuk mendapat mahasiswa dengan IPK tertinggi
  Mahasiswa? getMahasiswaTerbaik() {
    if (_data.isEmpty) return null;

    // Cara 1: Manual loop
    Mahasiswa? terbaik;
    double ipkTertinggi = 0.0;

    _data.forEach((nim, mhs) {
      if (mhs.ipk > ipkTertinggi) {
        ipkTertinggi = mhs.ipk;
        terbaik = mhs;
      }
    });

    return terbaik;
  }

  // Method untuk menghitung rata-rata IPK
  double getRataRataIPK() {
    if (_data.isEmpty) return 0.0;

    double totalIPK = 0.0;
    int jumlah = 0;

    // values memberikan semua value (object Mahasiswa) dari map
    for (Mahasiswa mhs in _data.values) {
      totalIPK += mhs.ipk;
      jumlah++;
    }

    return totalIPK / jumlah;
  }

  // Method untuk mendapat statistik
  Map<String, dynamic> getStatistik() {
    // Return map dengan berbagai statistik
    return {
      'total': jumlahMahasiswa,
      'rata_rata_ipk': getRataRataIPK(),
      'mahasiswa_terbaik': getMahasiswaTerbaik()?.nama ?? "Tidak ada",
      'ipk_tertinggi': getMahasiswaTerbaik()?.ipk ?? 0.0,
    };
  }
}

// ============================================
// BAGIAN 4: UTILITY FUNCTIONS
// ============================================

/// Function untuk membaca input string dari user
String bacaInput(String prompt) {
  stdout.write(prompt); // Print tanpa newline
  String? input = stdin.readLineSync(); // Baca input dari keyboard
  return input ?? ""; // Return string kosong jika null
}

/// Function untuk membaca input integer dengan validasi
int bacaInputInt(String prompt) {
  while (true) {
    // Loop sampai input valid
    String input = bacaInput(prompt);

    // Try-catch untuk handle error parsing
    try {
      int hasil = int.parse(input); // Konversi string ke int
      return hasil;
    } catch (e) {
      // Catch error jika input bukan angka
      print("❌ Error: Input harus berupa angka. Coba lagi.");
    }
  }
}

/// Function untuk membaca input double dengan validasi
double bacaInputDouble(String prompt) {
  while (true) {
    String input = bacaInput(prompt);
    try {
      double hasil = double.parse(input); // Konversi string ke double
      return hasil;
    } catch (e) {
      print("❌ Error: Input harus berupa angka. Coba lagi.");
    }
  }
}

/// Function untuk membuat garis pemisah
void printGaris([int panjang = 50]) {
  // Parameter dengan default value
  print("=" * panjang); // Repeat string
}

/// Function untuk clear screen (simulasi)
void clearScreen() {
  print("\n" * 2); // Print beberapa newline
}

/// Function untuk pause/tunggu enter
void tungguEnter() {
  stdout.write("\nTekan ENTER untuk melanjutkan...");
  stdin.readLineSync();
}

// ============================================
// BAGIAN 5: MENU & MAIN PROGRAM
// ============================================

/// Function untuk menampilkan menu utama
void tampilkanMenu() {
  printGaris();
  print("       SISTEM MANAJEMEN MAHASISWA");
  printGaris();
  print("1. Tambah Mahasiswa Reguler");
  print("2. Tambah Mahasiswa Berprestasi");
  print("3. Cari Mahasiswa (NIM)");
  print("4. Tampilkan Semua Mahasiswa");
  print("5. Cari Mahasiswa (Jurusan)");
  print("6. Update Data Mahasiswa");
  print("7. Tambah Nilai Semester");
  print("8. Hapus Mahasiswa");
  print("9. Tampilkan Statistik");
  print("0. Keluar");
  printGaris();
}

/// Function untuk tambah mahasiswa reguler
void menuTambahMahasiswa(DatabaseMahasiswa db) {
  clearScreen();
  print("╔════════════════════════════════════════╗");
  print("║    TAMBAH MAHASISWA REGULER            ║");
  print("╚════════════════════════════════════════╝\n");

  // Input data mahasiswa
  String nim = bacaInput("NIM: ");
  String nama = bacaInput("Nama: ");
  int umur = bacaInputInt("Umur: ");
  String jurusan = bacaInput("Jurusan: ");
  double ipk = bacaInputDouble("IPK: ");

  // Buat object mahasiswa
  Mahasiswa mhs = Mahasiswa(nim, nama, umur, jurusan, ipk);

  // Tambahkan ke database
  db.tambahMahasiswa(mhs);

  tungguEnter();
}

/// Function untuk tambah mahasiswa berprestasi
void menuTambahMahasiswaBerprestasi(DatabaseMahasiswa db) {
  clearScreen();
  print("╔════════════════════════════════════════╗");
  print("║    TAMBAH MAHASISWA BERPRESTASI        ║");
  print("╚════════════════════════════════════════╝\n");

  String nim = bacaInput("NIM: ");
  String nama = bacaInput("Nama: ");
  int umur = bacaInputInt("Umur: ");
  String jurusan = bacaInput("Jurusan: ");
  double ipk = bacaInputDouble("IPK: ");

  // Input prestasi
  int jumlahPrestasi = bacaInputInt("Jumlah prestasi: ");
  List<String> prestasi = [];

  for (int i = 0; i < jumlahPrestasi; i++) {
    String p = bacaInput("Prestasi ${i + 1}: ");
    prestasi.add(p);
  }

  // Input beasiswa (optional)
  String adaBeasiswa = bacaInput("Ada beasiswa? (y/n): ");
  double? beasiswa;

  if (adaBeasiswa.toLowerCase() == 'y') {
    beasiswa = bacaInputDouble("Jumlah beasiswa per bulan: ");
  }

  // Buat object mahasiswa berprestasi
  MahasiswaBerprestasi mhs =
      MahasiswaBerprestasi(nim, nama, umur, jurusan, ipk, prestasi, beasiswa);

  db.tambahMahasiswa(mhs);

  tungguEnter();
}

/// Function untuk cari mahasiswa
void menuCariMahasiswa(DatabaseMahasiswa db) {
  clearScreen();
  print("╔════════════════════════════════════════╗");
  print("║        CARI MAHASISWA (NIM)            ║");
  print("╚════════════════════════════════════════╝\n");

  String nim = bacaInput("Masukkan NIM: ");

  // Cari mahasiswa
  Mahasiswa? mhs = db.cariMahasiswa(nim);

  if (mhs == null) {
    print("\n❌ Mahasiswa dengan NIM $nim tidak ditemukan.");
  } else {
    mhs.tampilkanInfo();

    // Jika mahasiswa berprestasi, tampilkan prestasi
    if (mhs is MahasiswaBerprestasi) {
      // 'is' untuk type checking
      mhs.tampilkanPrestasi();
    }

    mhs.tampilkanRiwayatNilai();
  }

  tungguEnter();
}

/// Function untuk tampilkan semua mahasiswa
void menuTampilkanSemua(DatabaseMahasiswa db) {
  clearScreen();
  db.tampilkanSemuaMahasiswa();
  tungguEnter();
}

/// Function untuk cari mahasiswa berdasarkan jurusan
void menuCariByJurusan(DatabaseMahasiswa db) {
  clearScreen();
  print("╔════════════════════════════════════════╗");
  print("║      CARI MAHASISWA (JURUSAN)          ║");
  print("╚════════════════════════════════════════╝\n");

  String jurusan = bacaInput("Masukkan jurusan: ");

  List<Mahasiswa> hasil = db.cariByJurusan(jurusan);

  if (hasil.isEmpty) {
    print("\n❌ Tidak ada mahasiswa di jurusan $jurusan");
  } else {
    print("\n✅ Ditemukan ${hasil.length} mahasiswa di jurusan $jurusan:\n");
    for (int i = 0; i < hasil.length; i++) {
      print("${i + 1}. ${hasil[i].nim} - ${hasil[i].nama}");
    }
  }

  tungguEnter();
}

/// Function untuk update data mahasiswa
void menuUpdateData(DatabaseMahasiswa db) {
  clearScreen();
  print("╔════════════════════════════════════════╗");
  print("║       UPDATE DATA MAHASISWA            ║");
  print("╚════════════════════════════════════════╝\n");

  String nim = bacaInput("Masukkan NIM: ");
  Mahasiswa? mhs = db.cariMahasiswa(nim);

  if (mhs == null) {
    print("\n❌ Mahasiswa dengan NIM $nim tidak ditemukan.");
    tungguEnter();
    return;
  }

  // Tampilkan data lama
  print("\nData Lama:");
  mhs.tampilkanInfo();

  print("\n--- Update Data (kosongkan jika tidak ingin diubah) ---");
  String namaBaru = bacaInput("Nama baru: ");
  String umurStr = bacaInput("Umur baru: ");
  String jurusanBaru = bacaInput("Jurusan baru: ");

  // Parse input optional
  int? umurBaru;
  if (umurStr.isNotEmpty) {
    // isNotEmpty: cek string tidak kosong
    umurBaru = int.parse(umurStr);
  }

  // Update dengan named parameters
  mhs.updateData(
    namaBaru: namaBaru.isEmpty ? null : namaBaru,
    umurBaru: umurBaru,
    jurusanBaru: jurusanBaru.isEmpty ? null : jurusanBaru,
  );

  tungguEnter();
}

/// Function untuk tambah nilai semester
void menuTambahNilai(DatabaseMahasiswa db) {
  clearScreen();
  print("╔════════════════════════════════════════╗");
  print("║       TAMBAH NILAI SEMESTER            ║");
  print("╚════════════════════════════════════════╝\n");

  String nim = bacaInput("Masukkan NIM: ");
  Mahasiswa? mhs = db.cariMahasiswa(nim);

  if (mhs == null) {
    print("\n❌ Mahasiswa dengan NIM $nim tidak ditemukan.");
    tungguEnter();
    return;
  }

  double nilai = bacaInputDouble("Nilai semester: ");
  mhs.tambahNilaiSemester(nilai);

  print("\nIPK Terbaru: ${mhs.ipk.toStringAsFixed(2)}");

  tungguEnter();
}

/// Function untuk hapus mahasiswa
void menuHapusMahasiswa(DatabaseMahasiswa db) {
  clearScreen();
  print("╔════════════════════════════════════════╗");
  print("║         HAPUS MAHASISWA                ║");
  print("╚════════════════════════════════════════╝\n");

  String nim = bacaInput("Masukkan NIM: ");

  // Tampilkan data sebelum hapus
  Mahasiswa? mhs = db.cariMahasiswa(nim);
  if (mhs != null) {
    mhs.tampilkanInfo();
    String konfirmasi = bacaInput("\nYakin ingin menghapus? (y/n): ");

    if (konfirmasi.toLowerCase() == 'y') {
      db.hapusMahasiswa(nim);
    } else {
      print("❌ Penghapusan dibatalkan.");
    }
  } else {
    print("\n❌ Mahasiswa dengan NIM $nim tidak ditemukan.");
  }

  tungguEnter();
}

/// Function untuk tampilkan statistik
void menuStatistik(DatabaseMahasiswa db) {
  clearScreen();
  print("╔════════════════════════════════════════╗");
  print("║          STATISTIK DATABASE            ║");
  print("╚════════════════════════════════════════╝\n");

  Map<String, dynamic> stats = db.getStatistik();

  print("Total Mahasiswa    : ${stats['total']}");
  print(
      "Rata-rata IPK      : ${stats['rata_rata_ipk'].toStringAsFixed(2)}");
  print("Mahasiswa Terbaik  : ${stats['mahasiswa_terbaik']}");
  print("IPK Tertinggi      : ${stats['ipk_tertinggi'].toStringAsFixed(2)}");

  tungguEnter();
}

// ============================================
// BAGIAN 6: MAIN FUNCTION (ENTRY POINT)
// ============================================

/// Main function - program dimulai dari sini
void main() {
  // Buat instance database
  DatabaseMahasiswa database = DatabaseMahasiswa();

  // ===== DEMO: Isi data awal untuk testing =====
  print("🔄 Mengisi data awal...\n");

  // Tambah mahasiswa reguler
  database.tambahMahasiswa(
    Mahasiswa("2024001", "Anthony", 20, "Informatika", 3.75),
  );

  database.tambahMahasiswa(
    Mahasiswa("2024002", "Budi", 21, "Sistem Informasi", 3.50),
  );

  // Tambah mahasiswa berprestasi
  database.tambahMahasiswa(
    MahasiswaBerprestasi(
      "2024003",
      "Citra",
      19,
      "Informatika",
      3.85,
      ["Juara 1 Hackathon", "Best Paper Conference"],
      1500000,
    ),
  );

  // Tambah nilai semester untuk demo
  database.cariMahasiswa("2024001")?.tambahNilaiSemester(3.80);
  database.cariMahasiswa("2024001")?.tambahNilaiSemester(3.70);

  print("✅ Data awal berhasil dimuat.\n");
  tungguEnter();

  // ===== MAIN LOOP =====
  bool running = true;

  // While loop: akan terus berjalan sampai running = false
  while (running) {
    clearScreen();
    tampilkanMenu();

    String pilihan = bacaInput("Pilih menu (0-9): ");

    // Switch statement untuk handle menu
    switch (pilihan) {
      case '1':
        menuTambahMahasiswa(database);
        break;

      case '2':
        menuTambahMahasiswaBerprestasi(database);
        break;

      case '3':
        menuCariMahasiswa(database);
        break;

      case '4':
        menuTampilkanSemua(database);
        break;

      case '5':
        menuCariByJurusan(database);
        break;

      case '6':
        menuUpdateData(database);
        break;

      case '7':
        menuTambahNilai(database);
        break;

      case '8':
        menuHapusMahasiswa(database);
        break;

      case '9':
        menuStatistik(database);
        break;

      case '0':
        print("\n👋 Terima kasih telah menggunakan sistem ini!");
        running = false; // Stop loop
        break;

      default:
        print("\n❌ Pilihan tidak valid!");
        tungguEnter();
    }
  }
}

// ============================================
// PENJELASAN KONSEP PER BARIS
// ============================================
/*
KONSEP YANG DIGUNAKAN DALAM PROGRAM INI:

1. IMPORT (Baris 8)
   - import 'dart:io': Mengimpor library untuk input/output
   - Dibutuhkan untuk stdin (keyboard input) dan stdout (console output)

2. CLASS & OOP (Baris 17-172)
   - Class adalah blueprint untuk membuat object
   - Object adalah instance dari class
   - Properties: data yang dimiliki object
   - Methods: function yang dimiliki object
   - Constructor: function khusus untuk membuat object
   - Getter/Setter: untuk akses dan modifikasi properties
   - Private members: dimulai dengan _ (underscore)

3. NULL SAFETY (Contoh: String?, double?)
   - Type? = nullable type (bisa null)
   - Type = non-nullable (tidak bisa null)
   - ?? = null-coalescing (nilai default jika null)
   - ?. = null-aware access (safe navigation)
   - ! = null assertion (yakin tidak null)

4. STRING INTERPOLATION (Contoh: "$nama", "${expression}")
   - Cara memasukkan variable/expression ke dalam string
   - $ untuk variable sederhana
   - ${} untuk expression kompleks

5. COLLECTIONS
   - List: ordered collection [1, 2, 3]
   - Map: key-value pairs {"key": "value"}
   - Set: unique values {1, 2, 3}

6. CONTROL FLOW
   - if-else: kondisional
   - switch-case: multiple kondisi
   - ternary: kondisi ? true : false
   - for: loop dengan counter
   - for-in: loop untuk collection
   - while: loop dengan kondisi
   - do-while: loop minimal 1x

7. FUNCTIONS
   - Parameter types: positional, optional [], named {}
   - Return types: void, int, String, dll
   - Arrow function: () => expression
   - Default parameters: [param = default]

8. INHERITANCE (Baris 180-270)
   - extends: class child mewarisi parent
   - super: referensi ke parent class
   - @override: menimpa method parent
   - is: type checking

9. ERROR HANDLING (Contoh: try-catch)
   - try: blok kode yang mungkin error
   - catch: handle error
   - finally: selalu dijalankan

10. TYPE CHECKING & CASTING
    - is: cek tipe (mhs is MahasiswaBerprestasi)
    - as: casting tipe (mhs as MahasiswaBerprestasi)

TIPS MEMBACA CODE:
1. Mulai dari main() function
2. Ikuti flow program dari atas ke bawah
3. Perhatikan comment untuk penjelasan detail
4. Coba jalankan dan modifikasi untuk belajar
5. Debugging: tambah print() di berbagai tempat
*/
