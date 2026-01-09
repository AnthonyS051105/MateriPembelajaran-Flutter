# Materi: Git & GitHub - Version Control System

## 📚 Pengenalan Git & GitHub

### Apa itu Git?

**Git** adalah Version Control System (VCS) yang digunakan untuk:

- Melacak perubahan kode
- Kolaborasi tim
- Menyimpan histori project
- Membuat backup kode

### Apa itu GitHub?

**GitHub** adalah platform cloud untuk menyimpan repository Git secara online. GitHub memungkinkan:

- Menyimpan kode di cloud
- Kolaborasi dengan developer lain
- Showcase portfolio
- Open source contribution

### Kenapa Penting untuk Flutter Developer?

1. **Backup kode**: Kode tersimpan aman di cloud
2. **Portfolio**: Showcase project Flutter Anda
3. **Kolaborasi**: Bekerja dalam tim
4. **CI/CD**: Integrasi dengan deployment otomatis

---

## 🎯 Konsep Fundamental Git

### 1. Repository (Repo)

**Repository** adalah folder project yang dilacak oleh Git.

```bash
# Inisialisasi repository baru
git init

# Clone repository dari GitHub
git clone https://github.com/username/repo-name.git
```

**Penjelasan:**

- `git init`: Membuat folder menjadi Git repository
- `git clone`: Download repository dari GitHub ke komputer lokal

---

### 2. Working Directory, Staging Area, dan Repository

```
Working Directory → Staging Area → Local Repository → Remote Repository
     (Untracked)      (Staged)      (Committed)       (Pushed)
```

**Working Directory**: File yang sedang dikerjakan
**Staging Area**: File yang siap di-commit
**Local Repository**: Histori commit di komputer lokal
**Remote Repository**: Histori commit di server (GitHub)

---

### 3. Git Workflow Dasar

```bash
# 1. Cek status file
git status

# 2. Tambah file ke staging area
git add namafile.dart          # Tambah file spesifik
git add .                       # Tambah semua file

# 3. Commit perubahan
git commit -m "Pesan commit"

# 4. Push ke GitHub
git push origin main

# 5. Pull perubahan dari GitHub
git pull origin main
```

**Penjelasan setiap command:**

- `git status`: Melihat status file (modified, untracked, staged)
- `git add`: Memindahkan file ke staging area
- `git commit`: Menyimpan perubahan ke local repository
- `git push`: Upload commit ke remote repository (GitHub)
- `git pull`: Download perubahan terbaru dari GitHub

---

## 📝 Daftar Command Git Penting

### A. Setup & Configuration

| Command                                  | Fungsi            | Contoh                                               |
| ---------------------------------------- | ----------------- | ---------------------------------------------------- |
| `git config --global user.name "Nama"`   | Set username      | `git config --global user.name "Anthony"`            |
| `git config --global user.email "email"` | Set email         | `git config --global user.email "anthony@email.com"` |
| `git config --list`                      | Lihat konfigurasi | `git config --list`                                  |

### B. Create & Clone Repository

| Command           | Fungsi                 | Contoh                                       |
| ----------------- | ---------------------- | -------------------------------------------- |
| `git init`        | Buat repo baru         | `git init`                                   |
| `git clone <url>` | Clone repo dari GitHub | `git clone https://github.com/user/repo.git` |

### C. Basic Workflow

| Command                    | Fungsi                 | Contoh                              |
| -------------------------- | ---------------------- | ----------------------------------- |
| `git status`               | Cek status file        | `git status`                        |
| `git add <file>`           | Tambah file ke staging | `git add main.dart`                 |
| `git add .`                | Tambah semua file      | `git add .`                         |
| `git commit -m "message"`  | Commit perubahan       | `git commit -m "Add login feature"` |
| `git push origin <branch>` | Push ke GitHub         | `git push origin main`              |
| `git pull origin <branch>` | Pull dari GitHub       | `git pull origin main`              |

### D. Branching

| Command                    | Fungsi               | Contoh                             |
| -------------------------- | -------------------- | ---------------------------------- |
| `git branch`               | Lihat semua branch   | `git branch`                       |
| `git branch <name>`        | Buat branch baru     | `git branch feature-login`         |
| `git checkout <branch>`    | Pindah branch        | `git checkout feature-login`       |
| `git checkout -b <branch>` | Buat & pindah branch | `git checkout -b feature-register` |
| `git merge <branch>`       | Merge branch         | `git merge feature-login`          |
| `git branch -d <branch>`   | Hapus branch         | `git branch -d feature-login`      |

### E. History & Diff

| Command             | Fungsi               | Contoh              |
| ------------------- | -------------------- | ------------------- |
| `git log`           | Lihat histori commit | `git log`           |
| `git log --oneline` | Histori singkat      | `git log --oneline` |
| `git diff`          | Lihat perubahan      | `git diff`          |
| `git show <commit>` | Lihat detail commit  | `git show abc123`   |

### F. Undo Changes

| Command                       | Fungsi               | Contoh                           |
| ----------------------------- | -------------------- | -------------------------------- |
| `git restore <file>`          | Buang perubahan file | `git restore main.dart`          |
| `git restore --staged <file>` | Unstage file         | `git restore --staged main.dart` |
| `git reset HEAD~1`            | Undo commit terakhir | `git reset HEAD~1`               |
| `git revert <commit>`         | Revert commit        | `git revert abc123`              |

### G. Remote Repository

| Command                       | Fungsi            | Contoh                              |
| ----------------------------- | ----------------- | ----------------------------------- |
| `git remote -v`               | Lihat remote repo | `git remote -v`                     |
| `git remote add origin <url>` | Tambah remote     | `git remote add origin https://...` |
| `git remote remove origin`    | Hapus remote      | `git remote remove origin`          |

---

## 🔥 Workflow Flutter Project dengan Git

### Scenario 1: Mulai Project Baru

```bash
# 1. Buat Flutter project
flutter create my_app
cd my_app

# 2. Inisialisasi Git
git init

# 3. Buat .gitignore untuk Flutter
# (Flutter otomatis membuat .gitignore)

# 4. First commit
git add .
git commit -m "Initial commit: Flutter project setup"

# 5. Buat repository di GitHub (lewat browser)

# 6. Connect ke GitHub
git remote add origin https://github.com/username/my_app.git

# 7. Push ke GitHub
git branch -M main
git push -u origin main
```

**Penjelasan:**

1. Buat project Flutter baru
2. Inisialisasi Git di folder project
3. `.gitignore` sudah otomatis dibuat Flutter (untuk ignore file yang tidak perlu)
4. Commit pertama kali
5. Buat repository kosong di GitHub
6. Hubungkan local repo dengan GitHub
7. Push code ke GitHub (branch main)

---

### Scenario 2: Tambah Fitur Baru (Feature Branch)

```bash
# 1. Pastikan di branch main
git checkout main

# 2. Pull perubahan terbaru
git pull origin main

# 3. Buat branch baru untuk fitur
git checkout -b feature-login

# 4. Kerjakan fitur login...
# Edit file, tambah widget, dll

# 5. Stage & commit
git add .
git commit -m "Add login screen with email validation"

# 6. Push branch ke GitHub
git push origin feature-login

# 7. Buat Pull Request di GitHub

# 8. Setelah di-review & merge, pindah ke main
git checkout main
git pull origin main

# 9. Hapus branch lokal (opsional)
git branch -d feature-login
```

**Best Practice:**

- Satu branch untuk satu fitur
- Commit message yang jelas dan deskriptif
- Selalu pull sebelum mulai coding
- Test sebelum commit

---

### Scenario 3: Fix Bug (Hotfix)

```bash
# 1. Buat branch hotfix dari main
git checkout main
git checkout -b hotfix-null-error

# 2. Fix bug...

# 3. Commit fix
git add .
git commit -m "Fix null pointer error in profile screen"

# 4. Push & merge ke main
git push origin hotfix-null-error

# 5. Merge via Pull Request atau langsung
git checkout main
git merge hotfix-null-error
git push origin main

# 6. Hapus branch hotfix
git branch -d hotfix-null-error
```

---

## 🎨 Commit Message Convention

### Format Commit Message yang Baik

```
<type>: <subject>

<body> (opsional)

<footer> (opsional)
```

### Types:

| Type       | Kapan Digunakan  | Contoh                                    |
| ---------- | ---------------- | ----------------------------------------- |
| `feat`     | Fitur baru       | `feat: add login screen`                  |
| `fix`      | Bug fix          | `fix: resolve null pointer error`         |
| `docs`     | Dokumentasi      | `docs: update README`                     |
| `style`    | Format kode      | `style: format code with dartfmt`         |
| `refactor` | Refactor kode    | `refactor: simplify authentication logic` |
| `test`     | Tambah test      | `test: add unit test for login`           |
| `chore`    | Task maintenance | `chore: update dependencies`              |

### Contoh Commit Message yang Baik:

```bash
# ✅ GOOD
git commit -m "feat: add email validation in login form"
git commit -m "fix: resolve crash when username is empty"
git commit -m "refactor: extract API calls to separate service"

# ❌ BAD
git commit -m "update"
git commit -m "fix bug"
git commit -m "asdfasdf"
```

---

## 🌿 Branching Strategy

### Git Flow (Recommended untuk Project Besar)

```
main (production)
  └── develop (development)
       ├── feature/login
       ├── feature/profile
       └── feature/dashboard
```

**Branch Types:**

1. **main**: Production-ready code
2. **develop**: Development branch
3. **feature/\***: Fitur baru (dari develop)
4. **hotfix/\***: Bug fix urgent (dari main)
5. **release/\***: Persiapan release (dari develop)

### GitHub Flow (Recommended untuk Project Kecil/Personal)

```
main (production)
  ├── feature-login
  ├── feature-profile
  └── hotfix-crash
```

**Workflow:**

1. Branch dari main untuk setiap fitur
2. Commit & push ke branch
3. Buat Pull Request
4. Review & merge ke main

---

## 🔧 .gitignore untuk Flutter

File `.gitignore` memberi tahu Git untuk mengabaikan file/folder tertentu:

```gitignore
# Flutter/Dart specific
.dart_tool/
.packages
.pub-cache/
.pub/
build/
*.g.dart
*.freezed.dart

# Android specific
**/android/**/gradle-wrapper.jar
**/android/.gradle
**/android/captures/
**/android/local.properties
**/android/**/GeneratedPluginRegistrant.java

# iOS specific
**/ios/**/*.mode1v3
**/ios/**/*.mode2v3
**/ios/**/*.moved-aside
**/ios/**/*.pbxuser
**/ios/**/*.perspectivev3
**/ios/**/*sync/
**/ios/**/.sconsign.dblite
**/ios/**/.tags*
**/ios/**/.vagrant/
**/ios/**/DerivedData/
**/ios/**/Icon?
**/ios/**/Pods/
**/ios/**/.symlinks/
**/ios/**/profile
**/ios/**/xcuserdata
**/ios/.generated/
**/ios/Flutter/App.framework
**/ios/Flutter/Flutter.framework
**/ios/Flutter/Flutter.podspec
**/ios/Flutter/Generated.xcconfig
**/ios/Flutter/app.flx
**/ios/Flutter/app.zip
**/ios/Flutter/flutter_assets/
**/ios/ServiceDefinitions.json
**/ios/Runner/GeneratedPluginRegistrant.*

# IDE
.vscode/
.idea/
*.iml
*.ipr
*.iws

# Exceptions
!**/ios/**/default.mode1v3
!**/ios/**/default.mode2v3
!**/ios/**/default.pbxuser
!**/ios/**/default.perspectivev3
```

---

## 🚨 Common Issues & Solutions

### 1. Merge Conflict

**Problem:** Dua orang edit file yang sama

```bash
# Scenario: Conflict saat merge
git merge feature-branch
# CONFLICT (content): Merge conflict in lib/main.dart

# Solution:
# 1. Buka file yang conflict
# 2. Edit file, hapus marker conflict (<<<, ===, >>>)
# 3. Stage & commit
git add lib/main.dart
git commit -m "resolve merge conflict"
```

### 2. Accidentally Commit to Wrong Branch

```bash
# Undo commit (keep changes)
git reset HEAD~1

# Pindah ke branch yang benar
git checkout correct-branch

# Commit ulang
git add .
git commit -m "correct commit message"
```

### 3. Forgot to Pull Before Commit

```bash
# Error: Updates were rejected

# Solution:
git pull origin main --rebase
# atau
git pull origin main
# Resolve conflicts if any
git push origin main
```

### 4. Undo Last Commit (Not Pushed Yet)

```bash
# Undo commit, keep changes
git reset HEAD~1

# Undo commit, discard changes
git reset --hard HEAD~1
```

### 5. Undo Pushed Commit

```bash
# Create revert commit
git revert <commit-hash>
git push origin main
```

---

## 📚 GitHub Features untuk Flutter Developer

### 1. README.md

Buat README yang baik untuk project Flutter:

````markdown
# My Flutter App

## Description

Aplikasi mobile untuk...

## Screenshots

![Screenshot](screenshots/home.png)

## Features

- Login & Register
- Profile Management
- Real-time Chat

## Tech Stack

- Flutter 3.x
- Provider for state management
- Firebase for backend

## Getting Started

### Prerequisites

- Flutter SDK 3.x
- Dart SDK 3.x

### Installation

1. Clone repo
   ```bash
   git clone https://github.com/username/my-app.git
   ```
````

2. Install dependencies
   ```bash
   flutter pub get
   ```
3. Run app
   ```bash
   flutter run
   ```

## License

MIT License

````

### 2. Issues

Gunakan Issues untuk:
- Bug tracking
- Feature requests
- Task management

### 3. Pull Requests

Best practices untuk PR:
- Deskripsi jelas tentang perubahan
- Link ke Issue terkait
- Screenshot (jika UI changes)
- Request review dari teammate

### 4. GitHub Actions (CI/CD)

Otomasi testing & deployment:

```yaml
# .github/workflows/flutter.yml
name: Flutter CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.x'
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
      - run: flutter build apk
````

---

## 💡 Tips & Best Practices

### Do's ✅

1. **Commit sering**: Small, atomic commits
2. **Write good commit messages**: Clear & descriptive
3. **Use branches**: Jangan langsung ke main
4. **Pull before push**: Hindari conflicts
5. **Review code**: Gunakan Pull Requests
6. **Add .gitignore**: Jangan commit file unnecessary
7. **Document**: Update README

### Don'ts ❌

1. **Jangan commit secrets**: API keys, passwords
2. **Jangan commit large files**: Images, videos (gunakan Git LFS)
3. **Jangan force push**: `git push --force` (dangerous!)
4. **Jangan commit broken code**: Test dulu sebelum commit
5. **Jangan commit generated files**: build/, .dart_tool/

---

## 🎯 Rangkuman

Anda telah mempelajari:
✅ Konsep dasar Git (repo, commit, push, pull)
✅ Git workflow untuk Flutter project
✅ Branching strategy
✅ Commit message convention
✅ .gitignore untuk Flutter
✅ Common issues & solutions
✅ GitHub features (README, Issues, PR, Actions)

**Next Step**: Praktikkan dengan membuat Git repository untuk project Flutter Anda!

---

## 📖 Resources Tambahan

- [Git Official Docs](https://git-scm.com/doc)
- [GitHub Guides](https://guides.github.com/)
- [Git Cheat Sheet](https://education.github.com/git-cheat-sheet-education.pdf)
- [Atlassian Git Tutorial](https://www.atlassian.com/git/tutorials)
