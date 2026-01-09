#!/bin/bash

# ============================================
# SCRIPT BASH: DEMO GIT WORKFLOW UNTUK FLUTTER
# ============================================
# Script ini mendemonstrasikan penggunaan Git dalam workflow Flutter development
# Setiap command dijelaskan dengan detail untuk pembelajaran

# CATATAN: Script ini adalah contoh pembelajaran
# Untuk production, adjust sesuai kebutuhan project Anda

echo "╔════════════════════════════════════════╗"
echo "║   DEMO: GIT WORKFLOW FLUTTER PROJECT   ║"
echo "╚════════════════════════════════════════╝"
echo ""

# ============================================
# PART 1: SETUP & CONFIGURATION
# ============================================
echo "📝 PART 1: Git Configuration"
echo "───────────────────────────────────────"

# Command: git config
# Fungsi: Mengatur konfigurasi Git (username dan email)
# Username dan email ini akan muncul di setiap commit yang Anda buat
git config --global user.name "Anthony"
git config --global user.email "anthony@example.com"
echo "✅ Git configuration set"

# Command: git config --list | grep user
# Fungsi: Menampilkan konfigurasi user (username & email)
# | grep user: Filter output hanya yang mengandung "user"
echo ""
echo "Current configuration:"
git config --list | grep user
echo ""

# ============================================
# PART 2: INITIALIZE FLUTTER PROJECT
# ============================================
echo "📱 PART 2: Initialize Flutter Project"
echo "───────────────────────────────────────"

# Tentukan nama project
PROJECT_NAME="demo_flutter_app"

# Cek apakah folder sudah ada
if [ -d "$PROJECT_NAME" ]; then
    # -d: Check if directory exists
    echo "⚠️  Folder $PROJECT_NAME sudah ada. Menghapus..."
    # rm -rf: Remove folder dan isinya secara rekursif
    rm -rf "$PROJECT_NAME"
fi

# Command: flutter create
# Fungsi: Membuat Flutter project baru
# Flutter otomatis membuat struktur folder dan file yang diperlukan
echo "Creating Flutter project..."
flutter create "$PROJECT_NAME" > /dev/null 2>&1
# > /dev/null 2>&1: Redirect output agar tidak tampil (untuk demo yang bersih)

echo "✅ Flutter project '$PROJECT_NAME' created"

# Command: cd
# Fungsi: Change Directory (pindah ke folder project)
cd "$PROJECT_NAME" || exit
# || exit: Jika gagal masuk folder, keluar dari script

echo "📂 Current directory: $(pwd)"
# $(pwd): Print Working Directory (menampilkan path folder saat ini)
echo ""

# ============================================
# PART 3: INITIALIZE GIT REPOSITORY
# ============================================
echo "🔧 PART 3: Initialize Git Repository"
echo "───────────────────────────────────────"

# Command: git init
# Fungsi: Menginisialisasi folder menjadi Git repository
# Membuat folder .git yang menyimpan semua histori dan konfigurasi Git
git init > /dev/null 2>&1
echo "✅ Git repository initialized"

# Command: ls -la
# Fungsi: List semua file dan folder (termasuk hidden files yang dimulai dengan .)
# -l: Long format (detail)
# -a: All files (termasuk hidden)
echo ""
echo "Repository contents:"
ls -la | head -10
# | head -10: Ambil 10 baris pertama saja (untuk demo)
echo ""

# ============================================
# PART 4: CHECK .gitignore
# ============================================
echo "📄 PART 4: Check .gitignore File"
echo "───────────────────────────────────────"

# Flutter otomatis membuat .gitignore
# .gitignore: File yang berisi daftar file/folder yang diabaikan Git
if [ -f ".gitignore" ]; then
    # -f: Check if file exists
    echo "✅ .gitignore file exists"
    echo ""
    echo "First 20 lines of .gitignore:"
    # Command: head -n 20
    # Fungsi: Menampilkan 20 baris pertama dari file
    head -n 20 .gitignore
else
    echo "❌ .gitignore not found (creating default...)"
    # Buat .gitignore manual jika tidak ada
    echo "# Flutter" > .gitignore
    echo ".dart_tool/" >> .gitignore
    echo "build/" >> .gitignore
fi
echo ""

# ============================================
# PART 5: FIRST COMMIT
# ============================================
echo "💾 PART 5: First Commit"
echo "───────────────────────────────────────"

# Command: git status
# Fungsi: Menampilkan status file di working directory
# Menunjukkan file mana yang modified, staged, atau untracked
echo "Checking status..."
git status

echo ""
echo "Adding files to staging area..."

# Command: git add .
# Fungsi: Menambahkan semua file di current directory ke staging area
# . (dot) = semua file
# Staging area: Area sementara sebelum commit
git add .

echo "✅ All files added to staging area"
echo ""

# Command: git status lagi setelah add
echo "Status after add:"
git status

echo ""
echo "Creating first commit..."

# Command: git commit -m "message"
# Fungsi: Menyimpan perubahan dari staging area ke repository
# -m: Message (pesan commit)
# Commit message harus deskriptif dan jelas
git commit -m "chore: initial commit - Flutter project setup" > /dev/null 2>&1

echo "✅ First commit created"
echo ""

# Command: git log --oneline
# Fungsi: Menampilkan histori commit dalam format singkat
# --oneline: Setiap commit ditampilkan dalam 1 baris
echo "Commit history:"
git log --oneline
echo ""

# ============================================
# PART 6: CREATE FEATURE BRANCH
# ============================================
echo "🌿 PART 6: Create Feature Branch"
echo "───────────────────────────────────────"

# Command: git branch
# Fungsi: Menampilkan semua branch yang ada
# * (asterisk) menandakan branch yang sedang aktif
echo "Current branches:"
git branch
echo ""

# Command: git checkout -b <branch-name>
# Fungsi: Membuat branch baru DAN langsung pindah ke branch tersebut
# -b: Create new branch
# Branch: Cabang development terpisah dari main
echo "Creating feature branch..."
git checkout -b feature-login > /dev/null 2>&1

echo "✅ Created and switched to 'feature-login' branch"
echo ""

echo "Current branches:"
git branch
echo ""

# ============================================
# PART 7: MODIFY CODE (SIMULATE FEATURE DEVELOPMENT)
# ============================================
echo "✏️  PART 7: Develop Login Feature"
echo "───────────────────────────────────────"

# Simulasi: Buat file baru untuk login screen
LOGIN_FILE="lib/screens/login_screen.dart"

# Buat folder screens jika belum ada
mkdir -p lib/screens
# -p: Create parent directories if needed

echo "Creating login screen..."

# Command: cat << EOF > file
# Fungsi: Menulis multi-line text ke file
# EOF: End Of File marker
cat << 'EOF' > "$LOGIN_FILE"
import 'package:flutter/material.dart';

/// Login Screen
/// Demonstrates: StatefulWidget, TextField, Button
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controllers untuk TextField
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    String email = _emailController.text;
    String password = _passwordController.text;
    
    // TODO: Implement actual login logic
    print('Login: $email');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _handleLogin,
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
EOF

echo "✅ Created $LOGIN_FILE"
echo ""

# ============================================
# PART 8: COMMIT FEATURE
# ============================================
echo "💾 PART 8: Commit Login Feature"
echo "───────────────────────────────────────"

# Cek status
echo "Status before commit:"
git status

echo ""
echo "Adding login screen to staging..."
git add "$LOGIN_FILE"

echo "✅ File staged"
echo ""

# Commit dengan message yang deskriptif
echo "Committing login feature..."
git commit -m "feat: add login screen with email and password fields" > /dev/null 2>&1

echo "✅ Login feature committed"
echo ""

# Tampilkan log
echo "Commit history:"
git log --oneline
echo ""

# ============================================
# PART 9: CREATE ANOTHER COMMIT (REFACTOR)
# ============================================
echo "🔄 PART 9: Refactor Code"
echo "───────────────────────────────────────"

# Simulasi: Tambah validasi email
echo "Adding email validation..."

# Append ke file (tambahkan di akhir)
cat << 'EOF' >> "$LOGIN_FILE"

// Helper function untuk validasi email
bool isValidEmail(String email) {
  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  return emailRegex.hasMatch(email);
}
EOF

echo "✅ Email validation added"
echo ""

# Command: git diff
# Fungsi: Menampilkan perubahan yang belum di-stage
# Menunjukkan baris yang ditambah (+) dan dihapus (-)
echo "Checking differences:"
git diff "$LOGIN_FILE"
echo ""

# Stage dan commit
git add "$LOGIN_FILE"
git commit -m "refactor: add email validation helper function" > /dev/null 2>&1

echo "✅ Refactor committed"
echo ""

# ============================================
# PART 10: MERGE TO MAIN
# ============================================
echo "🔀 PART 10: Merge Feature to Main"
echo "───────────────────────────────────────"

# Kembali ke branch main
echo "Switching to main branch..."

# Command: git checkout <branch>
# Fungsi: Pindah ke branch yang disebutkan
git checkout main > /dev/null 2>&1

echo "✅ Switched to 'main' branch"
echo ""

# Command: git merge <branch>
# Fungsi: Menggabungkan perubahan dari branch lain ke branch saat ini
echo "Merging feature-login to main..."
git merge feature-login --no-edit > /dev/null 2>&1
# --no-edit: Tidak edit merge commit message

echo "✅ Feature merged successfully"
echo ""

# Tampilkan log
echo "Final commit history:"
git log --oneline --graph --all
# --graph: Tampilkan dalam bentuk graph
# --all: Tampilkan semua branch
echo ""

# ============================================
# PART 11: CLEANUP (DELETE FEATURE BRANCH)
# ============================================
echo "🗑️  PART 11: Cleanup"
echo "───────────────────────────────────────"

# Command: git branch -d <branch>
# Fungsi: Menghapus branch yang sudah tidak dipakai
# -d: Delete (safe delete, hanya jika sudah di-merge)
# -D: Force delete (meskipun belum di-merge)
echo "Deleting feature-login branch..."
git branch -d feature-login > /dev/null 2>&1

echo "✅ Feature branch deleted"
echo ""

echo "Remaining branches:"
git branch
echo ""

# ============================================
# PART 12: SIMULATE REMOTE (GITHUB)
# ============================================
echo "☁️  PART 12: Simulate Remote Repository"
echo "───────────────────────────────────────"

# Dalam praktik nyata, Anda akan:
# 1. Buat repository di GitHub
# 2. git remote add origin <url>
# 3. git push -u origin main

echo "In real scenario, you would:"
echo "1. Create repository on GitHub"
echo "2. git remote add origin https://github.com/username/demo_flutter_app.git"
echo "3. git push -u origin main"
echo ""

# Simulasi: Buat bare repository sebagai "remote"
REMOTE_PATH="../demo_remote.git"
echo "Creating bare repository as remote simulation..."

# Command: git init --bare
# Fungsi: Membuat bare repository (repository tanpa working directory)
# Bare repository: Hanya untuk menyimpan histori Git, tidak untuk development
git init --bare "$REMOTE_PATH" > /dev/null 2>&1

echo "✅ Remote repository created at $REMOTE_PATH"
echo ""

# Tambahkan remote
echo "Adding remote..."

# Command: git remote add <name> <url>
# Fungsi: Menambahkan remote repository
# origin: Nama default untuk remote utama
git remote add origin "$REMOTE_PATH"

echo "✅ Remote 'origin' added"
echo ""

# Command: git remote -v
# Fungsi: Menampilkan semua remote yang terdaftar
# -v: Verbose (tampilkan URL)
echo "Configured remotes:"
git remote -v
echo ""

# Push ke remote
echo "Pushing to remote..."

# Command: git push -u origin main
# Fungsi: Upload commit ke remote repository
# -u: Set upstream (hubungkan local branch dengan remote branch)
# origin: Nama remote
# main: Nama branch
git push -u origin main > /dev/null 2>&1

echo "✅ Code pushed to remote"
echo ""

# ============================================
# PART 13: SIMULATE PULL (COLLABORATIVE WORK)
# ============================================
echo "⬇️  PART 13: Simulate Collaborative Work"
echo "───────────────────────────────────────"

# Simulasi: Clone repository (seolah-olah teammate lain)
CLONE_PATH="../demo_clone"

if [ -d "$CLONE_PATH" ]; then
    rm -rf "$CLONE_PATH"
fi

echo "Simulating clone from teammate..."

# Command: git clone <url> <directory>
# Fungsi: Download repository dari remote
git clone "$REMOTE_PATH" "$CLONE_PATH" > /dev/null 2>&1

echo "✅ Repository cloned to $CLONE_PATH"
echo ""

# Masuk ke cloned repository
cd "$CLONE_PATH" || exit

echo "Cloned repository contents:"
ls -la | head -10
echo ""

# Cek commit history
echo "Commit history in cloned repo:"
git log --oneline
echo ""

# ============================================
# PART 14: DEMONSTRATE GIT LOG VARIATIONS
# ============================================
cd "../$PROJECT_NAME" || exit  # Kembali ke repo original

echo "📊 PART 14: Various Git Log Formats"
echo "───────────────────────────────────────"

# Command: git log (berbagai format)

echo "1. Default log:"
git log --oneline -3
# -3: Tampilkan 3 commit terakhir
echo ""

echo "2. Log with graph:"
git log --oneline --graph --all -5
echo ""

echo "3. Log with details:"
git log -1 --pretty=format:"%h - %an, %ar : %s"
# %h: Short hash
# %an: Author name
# %ar: Author date (relative)
# %s: Subject (commit message)
echo ""
echo ""

echo "4. Log with stat:"
git log -1 --stat
# --stat: Tampilkan statistik file yang berubah
echo ""

# ============================================
# PART 15: DEMONSTRATE UNDO OPERATIONS
# ============================================
echo "↩️  PART 15: Undo Operations"
echo "───────────────────────────────────────"

# Buat file baru untuk demo undo
TEST_FILE="test_file.txt"
echo "Creating test file..."
echo "This is a test" > "$TEST_FILE"

echo "✅ Test file created"
echo ""

# Stage file
git add "$TEST_FILE"
echo "Status after add:"
git status --short
# --short: Format singkat
echo ""

# Undo staging
echo "Undoing staging..."

# Command: git restore --staged <file>
# Fungsi: Unstage file (keluarkan dari staging area)
git restore --staged "$TEST_FILE"

echo "✅ File unstaged"
echo ""

echo "Status after unstage:"
git status --short
echo ""

# Undo changes
echo "Undoing changes to file..."

# Command: git restore <file>
# Fungsi: Discard changes di working directory (kembali ke last commit)
git restore "$TEST_FILE" 2>/dev/null || rm "$TEST_FILE"

echo "✅ Changes discarded"
echo ""

# ============================================
# PART 16: DEMONSTRATE STASH
# ============================================
echo "📦 PART 16: Git Stash"
echo "───────────────────────────────────────"

# Buat perubahan
echo "Making changes..."
echo "// TODO: Implement logout" >> lib/main.dart

echo "Changes made to lib/main.dart"
echo ""

echo "Status before stash:"
git status --short
echo ""

# Command: git stash
# Fungsi: Menyimpan perubahan sementara tanpa commit
# Berguna ketika ingin pindah branch tapi tidak ingin commit dulu
echo "Stashing changes..."
git stash save "WIP: logout feature" > /dev/null 2>&1

echo "✅ Changes stashed"
echo ""

echo "Status after stash:"
git status --short
echo ""

# Command: git stash list
# Fungsi: Menampilkan semua stash yang tersimpan
echo "Stash list:"
git stash list
echo ""

# Restore stash
echo "Restoring stash..."

# Command: git stash pop
# Fungsi: Mengembalikan perubahan dari stash dan menghapus stash
git stash pop > /dev/null 2>&1

echo "✅ Stash restored"
echo ""

# Discard changes
git restore lib/main.dart

# ============================================
# SUMMARY
# ============================================
echo ""
echo "╔════════════════════════════════════════╗"
echo "║            DEMO COMPLETED              ║"
echo "╚════════════════════════════════════════╝"
echo ""
echo "📚 Git Commands Demonstrated:"
echo "  ✅ git init, git clone"
echo "  ✅ git add, git commit"
echo "  ✅ git status, git log, git diff"
echo "  ✅ git branch, git checkout, git merge"
echo "  ✅ git remote, git push, git pull"
echo "  ✅ git restore, git stash"
echo ""
echo "📂 Files created:"
echo "  - $PROJECT_NAME/ (Flutter project with Git)"
echo "  - $LOGIN_FILE (Login screen example)"
echo "  - ../demo_remote.git/ (Bare repository)"
echo "  - ../demo_clone/ (Cloned repository)"
echo ""
echo "🎯 Next Steps:"
echo "  1. Explore the created repository"
echo "  2. Try modifying files and using Git commands"
echo "  3. Create a real GitHub repository and push your code"
echo ""
echo "💡 Tip: Run 'git log --oneline --graph --all' to see the full history"
echo ""

# ============================================
# CLEANUP INSTRUCTIONS
# ============================================
echo "🗑️  Cleanup:"
echo "  To remove all created files, run:"
echo "  rm -rf $PROJECT_NAME ../demo_remote.git ../demo_clone"
echo ""

# ============================================
# COMMAND REFERENCE TABLE
# ============================================
echo "📖 Quick Command Reference:"
echo "┌─────────────────────────┬──────────────────────────────────────────┐"
echo "│ Command                 │ Description                              │"
echo "├─────────────────────────┼──────────────────────────────────────────┤"
echo "│ git init                │ Initialize repository                    │"
echo "│ git clone <url>         │ Clone repository                         │"
echo "│ git status              │ Check status                             │"
echo "│ git add <file>          │ Stage file                               │"
echo "│ git commit -m 'msg'     │ Commit changes                           │"
echo "│ git push origin <branch>│ Push to remote                           │"
echo "│ git pull origin <branch>│ Pull from remote                         │"
echo "│ git branch              │ List branches                            │"
echo "│ git checkout <branch>   │ Switch branch                            │"
echo "│ git merge <branch>      │ Merge branch                             │"
echo "│ git log                 │ View history                             │"
echo "│ git diff                │ View changes                             │"
echo "│ git restore <file>      │ Discard changes                          │"
echo "│ git stash               │ Stash changes                            │"
echo "└─────────────────────────┴──────────────────────────────────────────┘"
echo ""

echo "✨ Happy coding with Git & Flutter! ✨"
