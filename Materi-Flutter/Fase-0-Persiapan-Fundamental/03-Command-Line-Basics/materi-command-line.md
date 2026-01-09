# Materi: Command Line Basics - Terminal/Shell Fundamentals

## 📚 Pengenalan Command Line

### Apa itu Command Line?

**Command Line Interface (CLI)** atau **Terminal** adalah cara untuk berinteraksi dengan komputer menggunakan text commands, bukan GUI (Graphical User Interface).

### Kenapa Flutter Developer Harus Paham CLI?

1. **Flutter commands**: `flutter run`, `flutter build`, dll semua via CLI
2. **Git operations**: Semua Git commands via terminal
3. **Package management**: Install dependencies via terminal
4. **Automation**: Script untuk otomasi task
5. **Server deployment**: Deploy app via SSH/terminal
6. **Debugging**: Access logs dan debugging tools

### Terminal vs Shell vs Console

- **Terminal**: Aplikasi yang menampilkan CLI
- **Shell**: Program yang memproses commands (bash, zsh, powershell)
- **Console**: Hardware/interface untuk input/output

**Di Linux/Mac**: Terminal dengan Bash/Zsh shell
**Di Windows**: Command Prompt (CMD) atau PowerShell

---

## 🎯 Fundamental Concepts

### 1. Current Directory (Working Directory)

Terminal selalu berada di suatu **directory/folder**. Ini disebut **current working directory**.

```bash
# Cek directory saat ini
pwd
# Output: /home/anthony/projects
```

**pwd** = Print Working Directory

### 2. Path (Lokasi File/Folder)

Path adalah alamat file atau folder dalam sistem file.

#### **Absolute Path**

Path lengkap dari root directory:

```bash
# Linux/Mac
/home/anthony/projects/flutter_app

# Windows
C:\Users\Anthony\projects\flutter_app
```

#### **Relative Path**

Path relatif dari current directory:

```bash
# Jika current directory: /home/anthony/projects
./flutter_app           # Folder di current directory
../documents            # Folder di parent directory
flutter_app/lib/main.dart  # File di subdirectory
```

**Symbols:**

- `.` = Current directory
- `..` = Parent directory (satu level ke atas)
- `~` = Home directory (`/home/username`)
- `/` = Root directory (Linux/Mac) atau drive separator (Windows)

---

## 📝 Essential Commands

### A. Navigation (Navigasi)

#### 1. `pwd` - Print Working Directory

Menampilkan lokasi directory saat ini.

```bash
pwd
# Output: /home/anthony/projects
```

#### 2. `cd` - Change Directory

Pindah ke directory lain.

```bash
# Pindah ke folder tertentu
cd /home/anthony/projects

# Pindah ke folder relatif
cd flutter_app          # Masuk ke subfolder
cd ..                   # Naik satu level
cd ../..                # Naik dua level
cd ~                    # Pindah ke home directory
cd -                    # Kembali ke directory sebelumnya
```

**Tips:**

- `cd` tanpa argumen = kembali ke home
- `cd -` = toggle antara 2 directory terakhir

#### 3. `ls` - List

Menampilkan isi directory.

```bash
# List isi current directory
ls

# List dengan detail
ls -l
# -l: long format (permissions, size, date)

# List semua file (termasuk hidden)
ls -a
# -a: all files (file yang dimulai dengan . juga ditampilkan)

# Kombinasi
ls -la          # Long format + all files
ls -lh          # Long format + human-readable size
ls -lt          # Long format + sort by time

# List directory tertentu
ls /home/anthony/projects
ls flutter_app/lib
```

**Output `ls -l`:**

```
drwxr-xr-x  5 anthony  staff   160 Jan  6 10:00 lib
-rw-r--r--  1 anthony  staff  1234 Jan  6 09:30 pubspec.yaml
```

**Penjelasan:**

- `d` = directory, `-` = file
- `rwxr-xr-x` = permissions (read, write, execute)
- `5` = number of links
- `anthony` = owner
- `staff` = group
- `160` = size in bytes
- `Jan 6 10:00` = last modified date
- `lib` = nama file/folder

---

### B. File & Directory Management

#### 1. `mkdir` - Make Directory

Membuat folder baru.

```bash
# Buat satu folder
mkdir my_project

# Buat nested folders (parent directories)
mkdir -p projects/flutter/my_app
# -p: create parent directories if not exist

# Buat multiple folders
mkdir folder1 folder2 folder3
```

#### 2. `touch` - Create File

Membuat file kosong atau update timestamp.

```bash
# Buat file baru
touch README.md

# Buat multiple files
touch file1.txt file2.txt file3.txt

# Update timestamp file yang sudah ada
touch existing_file.txt
```

#### 3. `cp` - Copy

Copy file atau folder.

```bash
# Copy file
cp source.txt destination.txt

# Copy file ke directory lain
cp main.dart lib/screens/

# Copy folder (recursive)
cp -r folder1 folder2
# -r: recursive (copy isi folder juga)

# Copy dengan preserve attributes
cp -a source_dir dest_dir
# -a: archive (preserve permissions, timestamps, dll)
```

#### 4. `mv` - Move/Rename

Memindahkan atau rename file/folder.

```bash
# Rename file
mv old_name.txt new_name.txt

# Move file ke folder lain
mv file.txt /path/to/destination/

# Move folder
mv old_folder new_location/

# Rename folder
mv old_folder_name new_folder_name
```

#### 5. `rm` - Remove

Menghapus file atau folder.

```bash
# Hapus file
rm file.txt

# Hapus multiple files
rm file1.txt file2.txt

# Hapus folder (recursive)
rm -r folder_name
# -r: recursive (hapus isi folder juga)

# Force remove (tidak tanya konfirmasi)
rm -f file.txt
# -f: force

# Force remove folder dan isinya
rm -rf folder_name
# HATI-HATI: Tidak bisa undo!

# Safe remove (tanya konfirmasi)
rm -i file.txt
# -i: interactive (tanya sebelum hapus)
```

**⚠️ Warning:**

- `rm -rf` sangat berbahaya! Pastikan path sudah benar.
- Tidak ada "Recycle Bin" di terminal, file langsung terhapus permanent.

---

### C. File Viewing & Editing

#### 1. `cat` - Concatenate & Display

Menampilkan isi file.

```bash
# Tampilkan isi file
cat README.md

# Tampilkan multiple files
cat file1.txt file2.txt

# Tampilkan dengan line numbers
cat -n file.txt
# -n: number lines

# Gabungkan files
cat file1.txt file2.txt > combined.txt
```

#### 2. `head` - Display First Lines

Menampilkan baris awal file.

```bash
# Tampilkan 10 baris pertama (default)
head file.txt

# Tampilkan n baris pertama
head -n 20 file.txt
# -n: number of lines
```

#### 3. `tail` - Display Last Lines

Menampilkan baris akhir file.

```bash
# Tampilkan 10 baris terakhir (default)
tail file.txt

# Tampilkan n baris terakhir
tail -n 50 file.txt

# Follow file (real-time)
tail -f app.log
# -f: follow (terus monitor file, berguna untuk logs)
# Ctrl+C untuk stop
```

#### 4. `less` / `more` - Page Through File

Membaca file besar dengan pagination.

```bash
# Buka file dengan less
less large_file.txt

# Navigasi:
# Space: Next page
# b: Previous page
# /pattern: Search
# q: Quit
```

#### 5. `nano` / `vim` - Text Editor

Edit file via terminal.

```bash
# Buka file dengan nano (user-friendly)
nano file.txt
# Ctrl+O: Save
# Ctrl+X: Exit

# Buka file dengan vim (advanced)
vim file.txt
# i: Insert mode
# Esc: Command mode
# :w: Save
# :q: Quit
# :wq: Save & quit
# :q!: Quit without save
```

---

### D. Search & Filter

#### 1. `grep` - Search Pattern

Mencari pattern dalam file.

```bash
# Cari kata dalam file
grep "flutter" README.md

# Case-insensitive search
grep -i "flutter" README.md
# -i: ignore case

# Recursive search dalam folder
grep -r "TODO" lib/
# -r: recursive

# Tampilkan line number
grep -n "class" main.dart
# -n: line number

# Tampilkan jumlah match
grep -c "import" lib/*.dart
# -c: count

# Inverse match (baris yang TIDAK mengandung pattern)
grep -v "test" file.txt
# -v: invert match
```

#### 2. `find` - Find Files

Mencari file berdasarkan criteria.

```bash
# Cari file berdasarkan nama
find . -name "main.dart"
# . = current directory

# Cari dengan wildcard
find . -name "*.dart"

# Cari folder
find . -type d -name "lib"
# -type d: directory

# Cari file dengan size tertentu
find . -size +10M
# +10M: larger than 10MB

# Cari file modified dalam 7 hari terakhir
find . -mtime -7

# Cari dan execute command
find . -name "*.log" -delete
# Hapus semua file .log
```

---

### E. File Permissions (Linux/Mac)

#### Understanding Permissions

```
-rw-r--r--
│││││││││└─ Other: read
││││││││└── Other: write (no)
│││││││└─── Other: execute (no)
││││││└──── Group: read
│││││└───── Group: write (no)
││││└────── Group: execute (no)
│││└─────── Owner: read
││└──────── Owner: write
│└───────── Owner: execute (no)
└────────── File type (- = file, d = directory)
```

**Permissions:**

- `r` (read) = 4
- `w` (write) = 2
- `x` (execute) = 1

**Contoh:**

- `755` = rwxr-xr-x (owner: full, group & other: read+execute)
- `644` = rw-r--r-- (owner: read+write, group & other: read only)
- `777` = rwxrwxrwx (everyone: full access)

#### 1. `chmod` - Change Mode

Mengubah permission file.

```bash
# Numeric mode
chmod 755 script.sh      # rwxr-xr-x
chmod 644 file.txt       # rw-r--r--

# Symbolic mode
chmod +x script.sh       # Add execute permission
chmod -w file.txt        # Remove write permission
chmod u+x,g-w file.sh    # User: add execute, Group: remove write

# Recursive
chmod -R 755 folder/
# -R: recursive
```

#### 2. `chown` - Change Owner

Mengubah owner file (butuh sudo).

```bash
# Ubah owner
sudo chown anthony file.txt

# Ubah owner dan group
sudo chown anthony:staff file.txt

# Recursive
sudo chown -R anthony:staff folder/
```

---

### F. Process Management

#### 1. `ps` - Process Status

Melihat running processes.

```bash
# List processes saat ini
ps

# List semua processes
ps aux

# Cari process tertentu
ps aux | grep flutter
```

#### 2. `top` / `htop` - System Monitor

Monitor system resources real-time.

```bash
# System monitor (built-in)
top

# Better alternative (butuh install)
htop

# q: Quit
```

#### 3. `kill` - Terminate Process

Menghentikan process.

```bash
# Kill by PID
kill 1234

# Force kill
kill -9 1234

# Kill by name
killall flutter
```

---

### G. Network Commands

#### 1. `ping` - Test Connection

Test network connectivity.

```bash
# Ping host
ping google.com

# Ping dengan count
ping -c 4 google.com
# -c: count (4 packets)
```

#### 2. `curl` - Transfer Data

Download atau test API.

```bash
# GET request
curl https://api.example.com/data

# Save to file
curl -o output.json https://api.example.com/data

# POST request
curl -X POST -H "Content-Type: application/json" \
  -d '{"key":"value"}' https://api.example.com/post
```

#### 3. `wget` - Download File

Download file dari internet.

```bash
# Download file
wget https://example.com/file.zip

# Download dengan nama berbeda
wget -O myfile.zip https://example.com/file.zip
```

---

### H. System Information

| Command          | Fungsi               | Contoh        |
| ---------------- | -------------------- | ------------- |
| `whoami`         | Lihat username       | `whoami`      |
| `hostname`       | Lihat hostname       | `hostname`    |
| `uname -a`       | System information   | `uname -a`    |
| `df -h`          | Disk usage           | `df -h`       |
| `du -sh folder/` | Folder size          | `du -sh lib/` |
| `free -h`        | Memory usage (Linux) | `free -h`     |
| `uptime`         | System uptime        | `uptime`      |
| `date`           | Current date/time    | `date`        |
| `cal`            | Calendar             | `cal`         |

---

## 🔥 Advanced Concepts

### 1. Pipes & Redirection

#### **Pipes `|`**

Mengirim output command ke command lain.

```bash
# Count files in directory
ls | wc -l

# Cari dan sort
grep "import" lib/*.dart | sort

# Filter dan count
ps aux | grep flutter | wc -l
```

#### **Redirection**

```bash
# Redirect output ke file (overwrite)
echo "Hello" > file.txt

# Redirect output ke file (append)
echo "World" >> file.txt

# Redirect error ke file
command 2> error.log

# Redirect output dan error
command > output.log 2>&1

# Redirect input dari file
command < input.txt
```

---

### 2. Environment Variables

#### **View & Set Variables**

```bash
# Lihat environment variable
echo $PATH
echo $HOME
echo $USER

# Set variable (temporary)
export MY_VAR="value"

# Set variable permanent (add to ~/.bashrc or ~/.zshrc)
echo 'export MY_VAR="value"' >> ~/.bashrc
source ~/.bashrc

# List all environment variables
env
```

#### **Important Variables**

| Variable | Deskripsi                    | Contoh                    |
| -------- | ---------------------------- | ------------------------- |
| `$PATH`  | Directories untuk executable | `/usr/local/bin:/usr/bin` |
| `$HOME`  | Home directory               | `/home/anthony`           |
| `$USER`  | Current username             | `anthony`                 |
| `$PWD`   | Current directory            | `/home/anthony/projects`  |
| `$SHELL` | Current shell                | `/bin/bash`               |

---

### 3. Command Chaining

#### **Operators**

```bash
# && (AND): Run jika command sebelumnya sukses
mkdir project && cd project

# || (OR): Run jika command sebelumnya gagal
flutter build apk || echo "Build failed"

# ; (Sequential): Run terlepas dari hasil sebelumnya
flutter clean; flutter pub get; flutter run

# & (Background): Run di background
flutter run &
```

---

### 4. Wildcards & Globbing

```bash
# * = Any characters
ls *.dart           # Semua file .dart
rm test_*.txt       # Hapus file yang dimulai "test_"

# ? = Single character
ls file?.txt        # file1.txt, fileA.txt, dll

# [] = Character range
ls file[1-5].txt    # file1.txt, file2.txt, ..., file5.txt

# {} = Brace expansion
touch file{1..10}.txt  # Buat file1.txt sampai file10.txt
mkdir {android,ios,lib}  # Buat 3 folder sekaligus
```

---

## 🎯 Flutter-Specific CLI Commands

### Flutter Commands

```bash
# Check Flutter installation
flutter doctor

# Create new Flutter project
flutter create my_app

# Run app
flutter run

# Build APK
flutter build apk

# Build iOS
flutter build ios

# Install dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade

# Clean build
flutter clean

# Analyze code
flutter analyze

# Format code
flutter format lib/

# Run tests
flutter test

# Generate code (freezed, json_serializable)
flutter pub run build_runner build

# Watch mode
flutter pub run build_runner watch
```

### Dart Commands

```bash
# Run Dart file
dart run lib/main.dart

# Compile to executable
dart compile exe lib/main.dart

# Format Dart code
dart format lib/

# Analyze code
dart analyze

# Get dependencies
dart pub get
```

---

## 💡 Tips & Tricks

### 1. Command History

```bash
# Lihat history
history

# Cari command di history (Ctrl+R)
# Ketik untuk search, Enter untuk execute

# Repeat last command
!!

# Repeat command n
!123

# Repeat last command starting with...
!flutter
```

### 2. Tab Completion

- Tekan `Tab`: Autocomplete file/folder name
- Tekan `Tab Tab`: Lihat semua possible completions

### 3. Clear Screen

```bash
# Clear terminal
clear
# atau Ctrl+L
```

### 4. Aliases (Shortcuts)

```bash
# Tambahkan alias di ~/.bashrc atau ~/.zshrc

# Alias untuk Git
alias gs='git status'
alias ga='git add'
alias gc='git commit -m'
alias gp='git push'

# Alias untuk Flutter
alias fr='flutter run'
alias fb='flutter build'
alias fpg='flutter pub get'
alias fc='flutter clean'

# Reload config
source ~/.bashrc
```

### 5. Copy & Paste

- **Linux/Mac**: Ctrl+Shift+C (copy), Ctrl+Shift+V (paste)
- **Windows PowerShell**: Ctrl+C (copy), Ctrl+V (paste)
- **Mouse**: Select to copy, Right-click to paste (depends on terminal)

---

## 🚨 Common Mistakes & Solutions

### 1. Permission Denied

```bash
# Problem
bash: ./script.sh: Permission denied

# Solution: Add execute permission
chmod +x script.sh
./script.sh
```

### 2. Command Not Found

```bash
# Problem
command not found: flutter

# Solution: Check if in PATH atau install
echo $PATH
# Add to PATH if needed
export PATH="$PATH:/path/to/flutter/bin"
```

### 3. No Such File or Directory

```bash
# Problem
cd: no such file or directory: projects

# Solution: Check spelling & path
ls        # Lihat isi directory
pwd       # Check current location
```

---

## 📖 Cheat Sheet

### Navigation

```bash
pwd              # Current directory
cd <dir>         # Change directory
ls               # List files
ls -la           # List all with details
```

### File Management

```bash
mkdir <dir>      # Create directory
touch <file>     # Create file
cp <src> <dst>   # Copy
mv <src> <dst>   # Move/rename
rm <file>        # Remove file
rm -rf <dir>     # Remove directory
```

### File Viewing

```bash
cat <file>       # Display file
head <file>      # First 10 lines
tail <file>      # Last 10 lines
less <file>      # Paginate file
nano <file>      # Edit file
```

### Search

```bash
grep <pattern> <file>    # Search in file
find . -name <file>      # Find file
```

### Permissions

```bash
chmod 755 <file>     # Change permissions
chown user <file>    # Change owner
```

### Process

```bash
ps aux           # List processes
top              # Monitor system
kill <PID>       # Kill process
```

---

## 🎯 Rangkuman

Anda telah mempelajari:
✅ Navigasi directory (pwd, cd, ls)
✅ File management (mkdir, cp, mv, rm)
✅ File viewing (cat, head, tail, less)
✅ Search & filter (grep, find)
✅ Permissions (chmod, chown)
✅ Process management (ps, kill, top)
✅ Advanced (pipes, redirection, variables)
✅ Flutter-specific commands

**Next Step**: Praktikkan command-command ini di terminal Anda!

---

## 📚 Resources

- [Linux Command Line Basics](https://ubuntu.com/tutorials/command-line-for-beginners)
- [Bash Scripting Tutorial](https://linuxconfig.org/bash-scripting-tutorial)
- [Command Line Cheat Sheet](https://github.com/0nn0/terminal-mac-cheatsheet)
