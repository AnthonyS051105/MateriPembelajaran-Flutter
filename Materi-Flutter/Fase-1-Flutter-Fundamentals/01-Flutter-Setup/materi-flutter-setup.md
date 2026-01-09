# Flutter Setup untuk Linux

## 📋 Daftar Isi

1. [Pengenalan Flutter](#pengenalan-flutter)
2. [System Requirements](#system-requirements)
3. [Langkah-Langkah Instalasi](#langkah-langkah-instalasi)
4. [Verifikasi Instalasi](#verifikasi-instalasi)
5. [Konfigurasi Android Studio](#konfigurasi-android-studio)
6. [Troubleshooting](#troubleshooting)
7. [Syntax & Command Penting](#syntax--command-penting)

---

## 🎯 Pengenalan Flutter

### Apa itu Flutter?

**Flutter** adalah framework open-source yang dikembangkan oleh Google untuk membangun aplikasi mobile, web, dan desktop dari satu codebase. Flutter menggunakan bahasa pemrograman **Dart**.

### Mengapa Flutter?

1. **Single Codebase** - Satu kode untuk iOS, Android, Web, dan Desktop
2. **Hot Reload** - Melihat perubahan kode secara langsung tanpa restart
3. **Performance Tinggi** - Compile ke native code (ARM/x86)
4. **Rich Widgets** - UI component yang lengkap dan customizable
5. **Community Besar** - Banyak package dan support

### Konsep Penting

**Widget** adalah building block utama di Flutter. Semua yang terlihat di UI adalah widget - button, text, layout, dll.

**Analogi Sederhana:**
Bayangkan Flutter seperti LEGO. Setiap LEGO brick adalah widget. Kamu bisa menyusun berbagai widget untuk membuat aplikasi yang kompleks, sama seperti menyusun LEGO untuk membuat bangunan.

---

## 💻 System Requirements

### Minimum Requirements untuk Linux:

- **OS:** Ubuntu 20.04 LTS atau distribusi Linux yang kompatibel
- **Disk Space:** 2.8 GB (tidak termasuk IDE/tools)
- **RAM:** Minimal 4 GB (recommended 8 GB)
- **Tools Required:**
  - bash
  - curl atau wget
  - git 2.x
  - mkdir
  - rm
  - unzip
  - which
  - xz-utils
  - zip
  - libglu1-mesa

---

## 🚀 Langkah-Langkah Instalasi

### Step 1: Update System dan Install Dependencies

```bash
# Update package list
sudo apt update

# Install dependencies yang dibutuhkan
sudo apt install -y curl git unzip xz-utils zip libglu1-mesa
```

**Penjelasan:**

- `sudo apt update`: Memperbarui daftar package yang tersedia
- `sudo apt install`: Menginstall package yang dibutuhkan
- `-y`: Auto confirm instalasi (tidak perlu ketik yes)
- `curl`: Tool untuk download file dari internet
- `git`: Version control system (wajib untuk Flutter)
- `unzip`, `xz-utils`, `zip`: Tools untuk ekstrak dan compress file
- `libglu1-mesa`: Library OpenGL untuk rendering

### Step 2: Download Flutter SDK

```bash
# Pindah ke home directory
cd ~

# Download Flutter SDK (versi stable terbaru)
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.16.0-stable.tar.xz

# Ekstrak file
tar xf flutter_linux_3.16.0-stable.tar.xz
```

**Penjelasan:**

- `cd ~`: Pindah ke home directory (/home/username)
- `wget`: Download file dari URL
- `tar xf`: Ekstrak file tar.xz
- File akan terekstrak ke folder `~/flutter`

**Catatan:** Versi Flutter terus update. Cek versi terbaru di [flutter.dev](https://docs.flutter.dev/get-started/install/linux)

### Step 3: Setup Environment PATH

```bash
# Edit file .bashrc untuk menambahkan Flutter ke PATH
echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.bashrc

# Reload .bashrc agar perubahan berlaku
source ~/.bashrc
```

**Penjelasan:**

- `export PATH`: Menambahkan directory ke system PATH
- `$HOME/flutter/bin`: Lokasi executable Flutter
- `>> ~/.bashrc`: Append text ke file .bashrc (permanent)
- `source ~/.bashrc`: Reload konfigurasi bash

**Konsep PATH:**
PATH adalah daftar directory yang dicari oleh sistem ketika kamu menjalankan command. Dengan menambahkan Flutter ke PATH, kamu bisa menjalankan `flutter` command dari mana saja.

### Step 4: Verifikasi Instalasi Flutter

```bash
# Cek versi Flutter
flutter --version

# Jalankan Flutter doctor untuk cek dependencies
flutter doctor
```

**Penjelasan:**

- `flutter --version`: Menampilkan versi Flutter yang terinstall
- `flutter doctor`: Tool diagnostik yang mengecek semua requirements

**Output yang diharapkan:**

```
Flutter 3.16.0 • channel stable
Framework • revision db7ef5bf9f
Engine • revision 74d16627b9
Tools • Dart 3.2.0 • DevTools 2.28.0
```

### Step 5: Install Android Studio (untuk Android Development)

```bash
# Download Android Studio
# Kunjungi: https://developer.android.com/studio
# Atau gunakan wget:
wget https://redirector.gvt1.com/edgedl/android/studio/ide-zips/2023.1.1.26/android-studio-2023.1.1.26-linux.tar.gz

# Ekstrak ke /opt atau directory pilihan
sudo tar -xvzf android-studio-*-linux.tar.gz -C /opt/

# Jalankan Android Studio
cd /opt/android-studio/bin
./studio.sh
```

**Penjelasan:**

- `-xvzf`: Ekstrak (x), verbose (v), gzip (z), file (f)
- `-C /opt/`: Ekstrak ke directory /opt
- `./studio.sh`: Menjalankan Android Studio setup wizard

### Step 6: Configure Android Studio

Setelah Android Studio terbuka:

1. **Install Android SDK**

   - Pilih "Standard" installation
   - Accept all licenses
   - Wait for download to complete

2. **Install SDK Command-line Tools**

   - Buka Android Studio
   - Go to: File → Settings → Appearance & Behavior → System Settings → Android SDK
   - Pilih tab "SDK Tools"
   - Centang: "Android SDK Command-line Tools"
   - Click "Apply" dan tunggu instalasi

3. **Accept Android Licenses**

```bash
flutter doctor --android-licenses
```

Ketik `y` untuk accept semua licenses.

**Penjelasan:**
Android licenses harus di-accept agar Flutter bisa build aplikasi Android. Command ini akan menampilkan semua licenses yang perlu di-accept.

### Step 7: Install Flutter Plugin di Android Studio

1. Buka Android Studio
2. Go to: File → Settings → Plugins
3. Search "Flutter"
4. Click "Install"
5. Restart Android Studio

**Penjelasan:**
Plugin Flutter menambahkan dukungan Flutter di Android Studio, termasuk syntax highlighting, code completion, dan tools untuk run/debug Flutter apps.

---

## ✅ Verifikasi Instalasi

### Jalankan Flutter Doctor

```bash
flutter doctor -v
```

**Output yang diharapkan (semua checklist hijau):**

```
[✓] Flutter (Channel stable, 3.16.0)
[✓] Android toolchain - develop for Android devices
[✓] Chrome - develop for the web
[✓] Linux toolchain - develop for Linux desktop
[✓] Android Studio (version 2023.1)
[✓] Connected device (1 available)
[✓] Network resources
```

**Penjelasan Flag:**

- `✓` : Sudah terinstall dengan benar
- `✗` : Belum terinstall atau ada masalah
- `!` : Terinstall tapi ada warning (optional)

### Test dengan Membuat Project Pertama

```bash
# Membuat project Flutter baru
flutter create hello_flutter

# Masuk ke directory project
cd hello_flutter

# Jalankan aplikasi (Chrome atau Android Emulator harus aktif)
flutter run
```

**Penjelasan:**

- `flutter create`: Command untuk membuat project Flutter baru
- `hello_flutter`: Nama project (gunakan lowercase dan underscore)
- `flutter run`: Compile dan jalankan aplikasi

**Struktur Project yang Terbuat:**

```
hello_flutter/
├── android/          # Konfigurasi Android
├── ios/              # Konfigurasi iOS
├── lib/              # Kode Dart (main.dart ada di sini)
├── test/             # File testing
├── pubspec.yaml      # Dependencies management
└── README.md         # Dokumentasi project
```

---

## 🔧 Konfigurasi Android Studio

### Membuat Android Virtual Device (AVD)

1. **Buka AVD Manager**

   - Tools → AVD Manager

2. **Create Virtual Device**

   - Click "Create Virtual Device"
   - Pilih device: Pixel 6 (recommended)
   - Click "Next"

3. **Pilih System Image**

   - Pilih "Tiramisu" (API Level 33) atau terbaru
   - Click "Download" jika belum ada
   - Click "Next"

4. **Verify Configuration**

   - Beri nama: "Pixel 6 API 33"
   - Click "Finish"

5. **Jalankan Emulator**
   - Click icon "Play" di AVD Manager

**Penjelasan:**
AVD (Android Virtual Device) adalah emulator Android yang berjalan di komputer. Ini memungkinkan kamu test aplikasi tanpa device fisik.

### Konfigurasi untuk Performance

Edit file `~/.bashrc` dan tambahkan:

```bash
# Mengalokasikan lebih banyak RAM untuk Gradle
export GRADLE_OPTS="-Xmx2048m -XX:MaxPermSize=512m -XX:+HeapDumpOnOutOfMemoryError"

# Menggunakan Java dari Android Studio
export JAVA_HOME=/opt/android-studio/jbr
export PATH=$PATH:$JAVA_HOME/bin
```

**Penjelasan:**

- `GRADLE_OPTS`: Setting JVM untuk Gradle (build tool Android)
- `-Xmx2048m`: Maximum heap size 2GB
- `JAVA_HOME`: Lokasi Java JDK

Reload dengan: `source ~/.bashrc`

---

## 🐛 Troubleshooting

### Problem 1: Command 'flutter' not found

**Solusi:**

```bash
# Cek apakah Flutter ada di PATH
echo $PATH | grep flutter

# Jika tidak ada, tambahkan lagi
export PATH="$PATH:$HOME/flutter/bin"
source ~/.bashrc
```

### Problem 2: Android licenses not accepted

**Solusi:**

```bash
flutter doctor --android-licenses
# Ketik 'y' untuk semua prompt
```

### Problem 3: KVM permission denied (untuk emulator)

**Error:**

```
/dev/kvm permission denied
```

**Solusi:**

```bash
# Tambahkan user ke group kvm
sudo usermod -aG kvm $USER

# Logout dan login lagi agar perubahan berlaku
```

**Penjelasan:**
KVM (Kernel-based Virtual Machine) digunakan untuk hardware acceleration di emulator. User harus ada di group `kvm` untuk menggunakan `/dev/kvm`.

### Problem 4: Flutter doctor shows Android Studio not found

**Solusi:**

```bash
# Set config untuk lokasi Android Studio
flutter config --android-studio-dir=/opt/android-studio
```

### Problem 5: Emulator terlalu lambat

**Solusi:**

1. **Enable Hardware Acceleration:**

   ```bash
   # Cek apakah KVM tersedia
   egrep -c '(vmx|svm)' /proc/cpuinfo
   # Jika output > 0, KVM tersedia

   # Install KVM
   sudo apt install qemu-kvm
   ```

2. **Reduce AVD RAM:**

   - AVD Manager → Edit → Advanced Settings
   - Kurangi RAM menjadi 2048 MB

3. **Use Chrome instead:**
   ```bash
   flutter run -d chrome
   ```

---

## 📝 Syntax & Command Penting

### Flutter CLI Commands

| Command             | Fungsi                 | Contoh                        |
| ------------------- | ---------------------- | ----------------------------- |
| `flutter --version` | Cek versi Flutter      | `flutter --version`           |
| `flutter doctor`    | Diagnostik instalasi   | `flutter doctor -v`           |
| `flutter create`    | Buat project baru      | `flutter create my_app`       |
| `flutter run`       | Jalankan aplikasi      | `flutter run -d chrome`       |
| `flutter build`     | Build release app      | `flutter build apk`           |
| `flutter clean`     | Bersihkan build cache  | `flutter clean`               |
| `flutter pub get`   | Download dependencies  | `flutter pub get`             |
| `flutter pub add`   | Tambah package         | `flutter pub add http`        |
| `flutter upgrade`   | Update Flutter SDK     | `flutter upgrade`             |
| `flutter devices`   | List available devices | `flutter devices`             |
| `flutter emulators` | List emulators         | `flutter emulators`           |
| `flutter config`    | Konfigurasi Flutter    | `flutter config --enable-web` |

### Flags Penting

| Flag                  | Fungsi                     | Contoh                  |
| --------------------- | -------------------------- | ----------------------- |
| `-v` atau `--verbose` | Output detail              | `flutter doctor -v`     |
| `-d` atau `--device`  | Pilih device target        | `flutter run -d chrome` |
| `--release`           | Build mode release         | `flutter run --release` |
| `--debug`             | Build mode debug (default) | `flutter run --debug`   |
| `--profile`           | Build mode profile         | `flutter run --profile` |

### Dart Commands

| Command          | Fungsi                | Contoh                   |
| ---------------- | --------------------- | ------------------------ |
| `dart --version` | Cek versi Dart        | `dart --version`         |
| `dart run`       | Jalankan file Dart    | `dart run lib/main.dart` |
| `dart pub get`   | Download dependencies | `dart pub get`           |
| `dart format`    | Format kode           | `dart format lib/`       |
| `dart analyze`   | Analisis kode         | `dart analyze`           |

### Android Commands (via Flutter)

| Command                             | Fungsi                              |
| ----------------------------------- | ----------------------------------- |
| `flutter doctor --android-licenses` | Accept Android licenses             |
| `flutter emulators`                 | List Android emulators              |
| `flutter emulators --launch <id>`   | Launch emulator                     |
| `flutter devices`                   | List connected devices              |
| `flutter build apk`                 | Build APK file                      |
| `flutter build appbundle`           | Build App Bundle (untuk Play Store) |
| `flutter install`                   | Install app ke device               |

### Useful Git Commands (untuk Project Flutter)

| Command         | Fungsi                | Contoh                           |
| --------------- | --------------------- | -------------------------------- |
| `git init`      | Inisialisasi Git repo | `git init`                       |
| `git add .`     | Stage semua perubahan | `git add .`                      |
| `git commit -m` | Commit dengan message | `git commit -m "Initial commit"` |
| `git push`      | Push ke remote repo   | `git push origin main`           |

---

## 🎓 Konsep-Konsep Penting yang Harus Dipahami

### 1. Flutter SDK

**Flutter SDK** (Software Development Kit) adalah kumpulan tools, libraries, dan framework yang dibutuhkan untuk develop aplikasi Flutter.

**Isi Flutter SDK:**

- **Flutter Framework** - Core libraries
- **Dart SDK** - Bahasa pemrograman
- **Flutter Engine** - Runtime untuk execute aplikasi
- **Flutter Tools** - CLI commands
- **Material & Cupertino** - UI component libraries

### 2. Channel Flutter

Flutter memiliki beberapa channel (branch):

| Channel    | Deskripsi                           | Kapan Digunakan               |
| ---------- | ----------------------------------- | ----------------------------- |
| **stable** | Versi paling stabil                 | Production apps (recommended) |
| **beta**   | Pre-release versi stable berikutnya | Testing new features          |
| **dev**    | Development aktif                   | Development & testing         |
| **master** | Bleeding edge (bisa unstable)       | Contributing ke Flutter       |

**Switch channel:**

```bash
flutter channel stable
flutter upgrade
```

### 3. Hot Reload vs Hot Restart

| Feature      | Hot Reload      | Hot Restart     |
| ------------ | --------------- | --------------- |
| **Speed**    | < 1 detik       | 2-3 detik       |
| **State**    | Preserved       | Reset           |
| **Use Case** | UI changes      | Logic changes   |
| **Shortcut** | `r` di terminal | `R` di terminal |

**Contoh:**

- **Hot Reload**: Ganti warna button dari biru ke merah → State counter tetap
- **Hot Restart**: Tambah variable baru → State counter reset ke 0

### 4. Build Modes

Flutter memiliki 3 build modes:

| Mode        | Fungsi                | Performance | Size   | Debugging |
| ----------- | --------------------- | ----------- | ------ | --------- |
| **Debug**   | Development           | Slow        | Large  | ✓         |
| **Profile** | Performance profiling | Medium      | Medium | Partial   |
| **Release** | Production            | Fast        | Small  | ✗         |

**Run dengan mode tertentu:**

```bash
flutter run --debug    # Default
flutter run --profile
flutter run --release
```

### 5. pubspec.yaml

File **pubspec.yaml** adalah manifest file untuk Flutter project, berisi:

- Nama dan deskripsi project
- Dependencies (package yang digunakan)
- Assets (images, fonts, dll)
- Konfigurasi lainnya

**Contoh:**

```yaml
name: my_app
description: A new Flutter project
version: 1.0.0+1

dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0 # External package

dev_dependencies:
  flutter_test:
    sdk: flutter

flutter:
  uses-material-design: true
  assets:
    - images/logo.png
```

---

## 🎯 Checklist Setelah Setup

- [ ] Flutter SDK terinstall (cek dengan `flutter --version`)
- [ ] `flutter doctor` menampilkan semua ✓ (kecuali iOS jika di Linux)
- [ ] Android Studio terinstall dengan plugin Flutter
- [ ] AVD (Android Virtual Device) sudah dibuat dan bisa dijalankan
- [ ] Bisa create dan run project Flutter (`flutter create test_app`)
- [ ] Hot reload berfungsi (ubah code dan press `r`)
- [ ] Bisa build APK (`flutter build apk`)

---

## 📚 Resource Tambahan

1. **Official Docs:** [docs.flutter.dev](https://docs.flutter.dev)
2. **Flutter Install Guide:** [flutter.dev/docs/get-started/install/linux](https://docs.flutter.dev/get-started/install/linux)
3. **Flutter Samples:** [github.com/flutter/samples](https://github.com/flutter/samples)
4. **DartPad (Online Editor):** [dartpad.dev](https://dartpad.dev)
5. **Flutter Community:** [flutter.dev/community](https://flutter.dev/community)

---

## 🎓 Latihan

1. **Install Flutter** di Linux mengikuti semua steps di atas
2. **Create project** baru: `flutter create latihan_setup`
3. **Run project** di Chrome: `flutter run -d chrome`
4. **Ubah text** di `lib/main.dart` dari "You have pushed..." menjadi "Hello Flutter!"
5. **Test Hot Reload** dengan press `r` di terminal
6. **Build APK**: `flutter build apk`
7. **Check APK location**: File APK ada di `build/app/outputs/flutter-apk/`

---

## ✨ Tips Pro

1. **Gunakan alias** untuk command yang sering dipakai:

   ```bash
   alias fr='flutter run'
   alias fc='flutter clean'
   alias fpg='flutter pub get'
   ```

2. **Enable web support** (untuk testing di browser):

   ```bash
   flutter config --enable-web
   ```

3. **Gunakan Chrome** untuk development cepat (lebih cepat dari emulator):

   ```bash
   flutter run -d chrome
   ```

4. **Update Flutter regularly**:

   ```bash
   flutter upgrade
   ```

5. **Bersihkan cache** jika ada masalah build:
   ```bash
   flutter clean
   flutter pub get
   ```

---

**Selamat! Anda sudah berhasil setup Flutter di Linux. Next step: Belajar Widget Dasar! 🚀**
