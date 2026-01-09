# Tutorial & Kurikulum Lengkap Flutter

Berikut adalah kurikulum lengkap **Flutter Mobile Development** dari **pemula hingga ahli**, yang saya susun berdasarkan standar industri, best practice, dan roadmap yang digunakan oleh developer profesional. Kurikulum ini terbagi ke dalam 5 fase utama, dengan durasi estimasi dan project hands-on di setiap level.

---

### 🎯 **Fase 0: Persiapan & Fundamental Programming**

**Durasi: 1–2 minggu**

#### ✅ Tujuan:

- Siap secara mental & teknis
- Mengerti dasar pemrograman (OOP, logika, Git)

#### 📘 Materi:

| Topik               | Resource                                                                                              |
| ------------------- | ----------------------------------------------------------------------------------------------------- |
| Bahasa Dart (dasar) | [DartPad](https://dartpad.dev) + [Official Dart Tour](https://dart.dev/guides/language/language-tour) |
| Git & GitHub        | [Git & GitHub Crash Course](https://www.youtube.com/watch?v=RGOj5yH7evk)                              |
| Command Line        | [CMD/Terminal Basic](https://www.youtube.com/watch?v=MBBWVgE0ewk)                                     |

#### 🛠️ Mini Project:

- Buat CLI calculator sederhana dengan Dart

---

### 🎯 **Fase 1: Flutter Fundamentals**

**Durasi: 2–3 minggu**

#### ✅ Tujuan:

- Bisa membuat UI sederhana
- Mengerti widget tree & state dasar

#### 📘 Materi:

| Topik                                                        | Resource                                                                                            |
| ------------------------------------------------------------ | --------------------------------------------------------------------------------------------------- |
| Flutter Setup (Windows/Mac/Linux)                            | [Official Install](https://docs.flutter.dev/get-started/install)                                    |
| Widget Dasar (`Container`, `Row`, `Column`, `Text`, `Image`) | [Flutter Widget Catalog](https://docs.flutter.dev/development/ui/widgets)                           |
| Layouting (`Expanded`, `Flexible`, `Stack`)                  | [Layout Cheat Sheet](https://medium.com/flutter-community/flutter-layout-cheat-sheet-5363348d037e)  |
| State Management Dasar (`setState`)                          | [setState Guide](https://docs.flutter.dev/development/data-and-backend/state-mgmt/options#setstate) |
| Navigasi (`Navigator.push`, `routes`)                        | [Navigator Guide](https://docs.flutter.dev/development/ui/navigation)                               |

#### 🛠️ Mini Project:

- App "BMI Calculator" (input tinggi/berat → hitung BMI → tampilkan hasil)

---

### 🎯 **Fase 2: Intermediate Flutter**

**Durasi: 3–4 minggu**

#### ✅ Tujuan:

- Bisa integrasi API
- Bisa pakai state management intermediate
- Bisa pakai package eksternal

#### 📘 Materi:

| Topik                                                    | Resource                                                                 |
| -------------------------------------------------------- | ------------------------------------------------------------------------ |
| HTTP Requests (`http`, `dio`)                            | [Dio Package](https://pub.dev/packages/dio)                              |
| JSON Parsing (`json_serializable`, `freezed`)            | [JSON Serializable](https://pub.dev/packages/json_serializable)          |
| State Management Intermediate (`Provider`, `Riverpod`)   | [Riverpod Guide](https://riverpod.dev/)                                  |
| Local Storage (`shared_preferences`, `hive`)             | [Hive Docs](https://docs.hivedb.dev/)                                    |
| Animasi Dasar (`AnimationController`, `AnimatedBuilder`) | [Flutter Animations](https://docs.flutter.dev/development/ui/animations) |

#### 🛠️ Mini Project:

- App "Weather App" (fetch cuaca dari OpenWeatherMap → tampilkan → simpan kota favorit)

---

### 🎯 **Fase 3: Advanced Flutter**

**Durasi: 4–6 minggu**

#### ✅ Tujuan:

- Bisa arsitektur clean
- Bisa CI/CD
- Bisa testing & performance

#### 📘 Materi:

| Topik                                                           | Resource                                                                               |
| --------------------------------------------------------------- | -------------------------------------------------------------------------------------- |
| Clean Architecture (Domain → Data → Presentation)               | [Reso Coder Clean Architecture](https://resocoder.com/flutter-clean-architecture-tdd/) |
| Dependency Injection (`get_it`, `injectable`)                   | [Injectable](https://pub.dev/packages/injectable)                                      |
| Testing (Unit, Widget, Integration)                             | [Flutter Testing](https://docs.flutter.dev/testing)                                    |
| Flavor & Environment (dev/staging/prod)                         | [Flutter Flavors](https://docs.flutter.dev/deployment/flavors)                         |
| CI/CD (GitHub Actions + Codemagic)                              | [Codemagic CI/CD](https://docs.codemagic.io/getting-started/building-a-flutter-app/)   |
| Performance (`flutter analyze`, `devtools`, `repaint_boundary`) | [Performance Best Practices](https://docs.flutter.dev/perf/best-practices)             |

#### 🛠️ Mini Project:

- App "E-Commerce Mini" (login → list produk → cart → checkout → notifikasi)

---

### 🎯 **Fase 4: Expert & Spesialisasi**

**Durasi: 6–8 minggu (optional, pilih 1 jalur)**

#### 🔀 Pilih Spesialisasi:

| Jalur                       | Teknologi                             | Project Akhir                      |
| --------------------------- | ------------------------------------- | ---------------------------------- |
| **Firebase Backend**        | Auth, Firestore, Cloud Functions, FCM | Chat App real-time                 |
| **Flutter Web + Desktop**   | `flutter build web`, `url_strategy`   | Admin dashboard                    |
| **Flutter + AI/ML**         | TensorFlow Lite, ML Kit               | Camera-based leaf disease detector |
| **Flutter + IoT/Bluetooth** | `flutter_blue`, MQTT                  | Smart home controller              |
| **Super App / Large Scale** | Modularization, Mono-repo, Code-gen   | Banking super-app (mock)           |

---

### 📅 **Timeline Ringkas (Total: ± 6–9 bulan)**

| Fase      | Durasi                                 |
| --------- | -------------------------------------- |
| Fase 0    | 1–2 minggu                             |
| Fase 1    | 2–3 minggu                             |
| Fase 2    | 3–4 minggu                             |
| Fase 3    | 4–6 minggu                             |
| Fase 4    | 6–8 minggu                             |
| **TOTAL** | **16–23 minggu (~4–6 bulan intensif)** |

---

### 📚 **Resource Tambahan (Gratis & Berbayar)**

| Tipe            | Nama                                | Link                                                                                                           |
| --------------- | ----------------------------------- | -------------------------------------------------------------------------------------------------------------- |
| Video Lengkap   | Flutter Complete 2024               | [YouTube - Vandad Nahavandipoor](https://www.youtube.com/c/Vandad Nahavandipoor)                               |
| Course Berbayar | Flutter & Dart - The Complete Guide | [Udemy - Maximilian Schwarzmüller](https://www.udemy.com/course/learn-flutter-dart-to-build-ios-android-apps/) |
| Dokumentasi     | Flutter Official                    | [docs.flutter.dev](https://docs.flutter.dev)                                                                   |
| Desain UI       | Figma to Flutter                    | [Figma Plugin - Figma to Code](https://www.figma.com/community/plugin/842128343887142055)                      |
| Challenge       | Flutter Challenges                  | [codewithandrea.com](https://codewithandrea.com/)                                                              |

---

### ✅ **Checklist Final**

- [ ] 3–5 project portfolio di GitHub (dengan README lengkap)
- [ ] 1 project dengan Clean Architecture + Testing
- [ ] 1 project dengan CI/CD (Codemagic/GitHub Actions)
- [ ] Upload ke Play Store / App Store (wajib punya 1)

---
