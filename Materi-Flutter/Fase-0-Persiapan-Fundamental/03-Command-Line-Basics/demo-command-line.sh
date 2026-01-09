#!/bin/bash

# ============================================
# SCRIPT BASH: COMMAND LINE PRACTICE
# ============================================
# Script ini memberikan latihan interaktif untuk command line basics
# Setiap section mendemonstrasikan penggunaan command yang berbeda

echo "╔════════════════════════════════════════╗"
echo "║   COMMAND LINE PRACTICE & DEMO         ║"
echo "╚════════════════════════════════════════╝"
echo ""

# ============================================
# PART 1: DIRECTORY NAVIGATION
# ============================================
echo "📁 PART 1: Directory Navigation"
echo "───────────────────────────────────────"
echo ""

# pwd: Print Working Directory
echo "Command: pwd"
echo "Purpose: Show current directory"
echo "Result:"
pwd
echo ""

# Create demo structure
DEMO_DIR="cli_demo"
if [ -d "$DEMO_DIR" ]; then
    rm -rf "$DEMO_DIR"
fi

mkdir -p "$DEMO_DIR/projects/flutter/my_app"
mkdir -p "$DEMO_DIR/documents"
mkdir -p "$DEMO_DIR/downloads"

echo "Demo directory structure created:"
echo "$DEMO_DIR/"
echo "├── projects/"
echo "│   └── flutter/"
echo "│       └── my_app/"
echo "├── documents/"
echo "└── downloads/"
echo ""

# cd: Change Directory
echo "Command: cd $DEMO_DIR"
echo "Purpose: Change to demo directory"
cd "$DEMO_DIR" || exit
echo "Current directory: $(pwd)"
echo ""

# ls: List files
echo "Command: ls"
echo "Purpose: List directory contents"
ls
echo ""

echo "Command: ls -la"
echo "Purpose: List all files with details"
ls -la
echo ""

# Navigate deeper
echo "Command: cd projects/flutter/my_app"
cd projects/flutter/my_app || exit
echo "Current directory: $(pwd)"
echo ""

# Go back up
echo "Command: cd ../../.."
echo "Purpose: Go up 3 directories"
cd ../../..
echo "Current directory: $(pwd)"
echo ""

# ============================================
# PART 2: FILE CREATION & MANAGEMENT
# ============================================
echo "📄 PART 2: File Creation & Management"
echo "───────────────────────────────────────"
echo ""

# touch: Create empty files
echo "Command: touch README.md"
echo "Purpose: Create empty file"
touch README.md
echo "✅ README.md created"
echo ""

# echo with redirect: Create file with content
echo "Command: echo 'content' > file.txt"
echo "Purpose: Create file with content"
echo "# Flutter App" > README.md
echo "This is a demo project" >> README.md
echo "✅ Content added to README.md"
echo ""

# cat: Display file content
echo "Command: cat README.md"
echo "Purpose: Display file content"
echo "Result:"
cat README.md
echo ""

# Create multiple files
echo "Creating multiple files..."
touch file1.txt file2.txt file3.txt
echo "✅ file1.txt, file2.txt, file3.txt created"
echo ""

# List files
echo "Command: ls -l *.txt"
echo "Purpose: List all .txt files"
ls -l *.txt
echo ""

# cp: Copy file
echo "Command: cp README.md README_backup.md"
echo "Purpose: Copy file"
cp README.md README_backup.md
echo "✅ File copied"
echo ""

# mv: Move/Rename
echo "Command: mv file1.txt renamed_file.txt"
echo "Purpose: Rename file"
mv file1.txt renamed_file.txt
echo "✅ File renamed"
echo ""

# Move file to folder
echo "Command: mv renamed_file.txt documents/"
echo "Purpose: Move file to folder"
mv renamed_file.txt documents/
echo "✅ File moved"
echo ""

echo "Contents of documents/:"
ls -l documents/
echo ""

# ============================================
# PART 3: DIRECTORY OPERATIONS
# ============================================
echo "📂 PART 3: Directory Operations"
echo "───────────────────────────────────────"
echo ""

# mkdir: Create directory
echo "Command: mkdir new_folder"
mkdir new_folder
echo "✅ Directory created"
echo ""

# mkdir -p: Create nested directories
echo "Command: mkdir -p nested/deep/folder"
mkdir -p nested/deep/folder
echo "✅ Nested directories created"
echo ""

# tree-like view (manual)
echo "Directory structure:"
find . -type d | sed 's|[^/]*/|  |g'
echo ""

# cp -r: Copy directory
echo "Command: cp -r nested nested_backup"
cp -r nested nested_backup
echo "✅ Directory copied"
echo ""

# ============================================
# PART 4: FILE CONTENT OPERATIONS
# ============================================
echo "📝 PART 4: File Content Operations"
echo "───────────────────────────────────────"
echo ""

# Create sample file with numbered lines
echo "Creating sample file..."
for i in {1..20}; do
    echo "Line $i: This is line number $i" >> sample.txt
done
echo "✅ sample.txt created with 20 lines"
echo ""

# head: First lines
echo "Command: head -n 5 sample.txt"
echo "Purpose: Show first 5 lines"
echo "Result:"
head -n 5 sample.txt
echo ""

# tail: Last lines
echo "Command: tail -n 5 sample.txt"
echo "Purpose: Show last 5 lines"
echo "Result:"
tail -n 5 sample.txt
echo ""

# wc: Word count
echo "Command: wc sample.txt"
echo "Purpose: Count lines, words, characters"
echo "Result:"
wc sample.txt
echo "Format: lines words characters filename"
echo ""

# cat with line numbers
echo "Command: cat -n sample.txt | head -n 10"
echo "Purpose: Show first 10 lines with line numbers"
echo "Result:"
cat -n sample.txt | head -n 10
echo ""

# ============================================
# PART 5: SEARCH & FILTER
# ============================================
echo "🔍 PART 5: Search & Filter"
echo "───────────────────────────────────────"
echo ""

# Create files for grep demo
echo "import 'package:flutter/material.dart';" > main.dart
echo "class MyApp extends StatelessWidget {}" >> main.dart
echo "void main() => runApp(MyApp());" >> main.dart
echo "✅ main.dart created"
echo ""

# grep: Search pattern
echo "Command: grep 'import' main.dart"
echo "Purpose: Find lines containing 'import'"
echo "Result:"
grep 'import' main.dart
echo ""

echo "Command: grep -n 'class' main.dart"
echo "Purpose: Find 'class' with line numbers"
echo "Result:"
grep -n 'class' main.dart
echo ""

# find: Find files
echo "Command: find . -name '*.txt'"
echo "Purpose: Find all .txt files"
echo "Result:"
find . -name "*.txt"
echo ""

echo "Command: find . -type d -name 'nested*'"
echo "Purpose: Find directories starting with 'nested'"
echo "Result:"
find . -type d -name "nested*"
echo ""

# ============================================
# PART 6: PIPES & REDIRECTION
# ============================================
echo "🔗 PART 6: Pipes & Redirection"
echo "───────────────────────────────────────"
echo ""

# Pipe example 1
echo "Command: ls -l | grep '.txt'"
echo "Purpose: List files and filter .txt files"
echo "Result:"
ls -l | grep '.txt'
echo ""

# Pipe example 2
echo "Command: cat sample.txt | grep 'Line 1' | wc -l"
echo "Purpose: Count lines containing 'Line 1'"
echo "Result:"
cat sample.txt | grep 'Line 1' | wc -l
echo ""

# Redirection: output to file
echo "Command: ls -la > file_list.txt"
echo "Purpose: Save directory listing to file"
ls -la > file_list.txt
echo "✅ Output saved to file_list.txt"
echo ""

# Append to file
echo "Command: echo 'Additional line' >> file_list.txt"
echo "Purpose: Append text to file"
echo "Additional line" >> file_list.txt
echo "✅ Text appended"
echo ""

echo "Last 5 lines of file_list.txt:"
tail -n 5 file_list.txt
echo ""

# ============================================
# PART 7: FILE PERMISSIONS (Linux/Mac)
# ============================================
if [[ "$OSTYPE" != "msys" && "$OSTYPE" != "win32" ]]; then
    echo "🔐 PART 7: File Permissions"
    echo "───────────────────────────────────────"
    echo ""

    # Create script file
    echo '#!/bin/bash' > demo_script.sh
    echo 'echo "Hello from script!"' >> demo_script.sh
    echo "✅ demo_script.sh created"
    echo ""

    # Check permissions
    echo "Command: ls -l demo_script.sh"
    echo "Purpose: Check file permissions"
    echo "Result:"
    ls -l demo_script.sh
    echo ""

    # chmod: Change permissions
    echo "Command: chmod +x demo_script.sh"
    echo "Purpose: Add execute permission"
    chmod +x demo_script.sh
    echo "✅ Execute permission added"
    echo ""

    echo "After chmod:"
    ls -l demo_script.sh
    echo ""

    # Execute script
    echo "Command: ./demo_script.sh"
    echo "Purpose: Run the script"
    echo "Result:"
    ./demo_script.sh
    echo ""
fi

# ============================================
# PART 8: WILDCARDS & PATTERNS
# ============================================
echo "🎲 PART 8: Wildcards & Patterns"
echo "───────────────────────────────────────"
echo ""

# Create files for wildcard demo
touch test1.txt test2.txt test3.txt
touch data1.csv data2.csv
touch report.pdf
echo "✅ Created various files"
echo ""

echo "Command: ls *.txt"
echo "Purpose: List all .txt files"
echo "Result:"
ls *.txt
echo ""

echo "Command: ls test*.txt"
echo "Purpose: List .txt files starting with 'test'"
echo "Result:"
ls test*.txt
echo ""

echo "Command: ls {file,test}*.txt"
echo "Purpose: List files matching multiple patterns"
echo "Result:"
ls {file,test}*.txt 2>/dev/null || echo "(No matches)"
echo ""

# ============================================
# PART 9: COMBINING COMMANDS
# ============================================
echo "⚡ PART 9: Combining Commands"
echo "───────────────────────────────────────"
echo ""

# && operator
echo "Command: mkdir temp_dir && cd temp_dir && touch new_file.txt"
echo "Purpose: Create dir, change to it, create file (if previous succeeds)"
mkdir temp_dir && cd temp_dir && touch new_file.txt && cd ..
echo "✅ Commands executed sequentially"
echo ""

# || operator
echo "Command: cd nonexistent || echo 'Directory not found'"
echo "Purpose: Execute second command if first fails"
cd nonexistent 2>/dev/null || echo "Directory not found"
echo ""

# ; operator
echo "Command: echo 'First'; echo 'Second'; echo 'Third'"
echo "Purpose: Execute commands sequentially regardless of result"
echo "Result:"
echo "First"; echo "Second"; echo "Third"
echo ""

# ============================================
# PART 10: PRACTICAL FLUTTER WORKFLOW
# ============================================
echo "🚀 PART 10: Practical Flutter Workflow"
echo "───────────────────────────────────────"
echo ""

echo "Typical Flutter development workflow:"
echo ""

echo "1. Navigate to project:"
echo "   cd ~/projects/flutter/my_app"
echo ""

echo "2. Check Flutter installation:"
echo "   flutter doctor"
echo ""

echo "3. Install dependencies:"
echo "   flutter pub get"
echo ""

echo "4. Run app:"
echo "   flutter run"
echo ""

echo "5. Build APK:"
echo "   flutter build apk"
echo ""

echo "6. Git workflow:"
echo "   git status"
echo "   git add ."
echo "   git commit -m 'feat: add new feature'"
echo "   git push origin main"
echo ""

echo "7. Check logs:"
echo "   flutter logs"
echo ""

echo "8. Clean build:"
echo "   flutter clean && flutter pub get"
echo ""

# ============================================
# PART 11: USEFUL ALIASES
# ============================================
echo "💡 PART 11: Useful Aliases"
echo "───────────────────────────────────────"
echo ""

echo "Add these to ~/.bashrc or ~/.zshrc:"
echo ""
echo "# Navigation"
echo "alias ..='cd ..'"
echo "alias ...='cd ../..'"
echo "alias ll='ls -lah'"
echo ""
echo "# Git"
echo "alias gs='git status'"
echo "alias ga='git add'"
echo "alias gc='git commit -m'"
echo "alias gp='git push'"
echo "alias gl='git log --oneline'"
echo ""
echo "# Flutter"
echo "alias fr='flutter run'"
echo "alias fpg='flutter pub get'"
echo "alias fb='flutter build'"
echo "alias fc='flutter clean'"
echo "alias fd='flutter doctor'"
echo ""

# ============================================
# SUMMARY & CLEANUP
# ============================================
echo "╔════════════════════════════════════════╗"
echo "║            DEMO COMPLETED              ║"
echo "╚════════════════════════════════════════╝"
echo ""

echo "📚 Commands Demonstrated:"
echo "  ✅ Navigation: pwd, cd, ls"
echo "  ✅ Files: touch, cat, cp, mv, rm"
echo "  ✅ Directories: mkdir, rmdir"
echo "  ✅ Content: head, tail, wc, cat"
echo "  ✅ Search: grep, find"
echo "  ✅ Pipes & Redirection: |, >, >>"
echo "  ✅ Permissions: chmod (Linux/Mac)"
echo "  ✅ Wildcards: *, ?, {}"
echo "  ✅ Command chaining: &&, ||, ;"
echo ""

# Return to original directory
cd ..

echo "📂 Demo files location:"
echo "   $(pwd)/$DEMO_DIR"
echo ""

echo "🗑️  To cleanup demo files:"
echo "   rm -rf $(pwd)/$DEMO_DIR"
echo ""

echo "💡 Practice Tips:"
echo "  1. Open terminal and try each command manually"
echo "  2. Use 'man <command>' to read manual (e.g., man ls)"
echo "  3. Use Tab for autocomplete"
echo "  4. Use Ctrl+R to search command history"
echo "  5. Use 'history' to see past commands"
echo ""

echo "📖 Cheat Sheet:"
echo "┌─────────────────┬──────────────────────────────────────┐"
echo "│ Command         │ Description                          │"
echo "├─────────────────┼──────────────────────────────────────┤"
echo "│ pwd             │ Print working directory              │"
echo "│ cd <dir>        │ Change directory                     │"
echo "│ ls -la          │ List all files with details          │"
echo "│ mkdir <dir>     │ Create directory                     │"
echo "│ touch <file>    │ Create file                          │"
echo "│ cp <src> <dst>  │ Copy                                 │"
echo "│ mv <src> <dst>  │ Move/rename                          │"
echo "│ rm <file>       │ Remove file                          │"
echo "│ rm -rf <dir>    │ Remove directory recursively         │"
echo "│ cat <file>      │ Display file                         │"
echo "│ grep <pat> <f>  │ Search pattern in file               │"
echo "│ find . -name <p>│ Find files by name                   │"
echo "│ chmod +x <file> │ Add execute permission               │"
echo "└─────────────────┴──────────────────────────────────────┘"
echo ""

echo "✨ Happy coding with Command Line! ✨"
