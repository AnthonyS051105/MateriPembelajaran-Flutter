#!/bin/bash

################################################################################
# DEMO SCRIPT: Flutter Setup untuk Linux (Ubuntu/Debian-based)
################################################################################
# Script ini mendemonstrasikan langkah-langkah instalasi Flutter di Linux
# PERHATIAN: Script ini untuk PEMBELAJARAN, review sebelum execute!
# Author: Flutter Learning Guide
# Date: January 2026
################################################################################

# Warna untuk output yang lebih readable
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function untuk print dengan warna
print_step() {
    echo -e "${BLUE}[STEP]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function untuk confirm sebelum execute
confirm() {
    read -p "$(echo -e ${YELLOW}$1${NC}) [y/N]: " response
    case "$response" in
        [yY][eE][sS]|[yY]) 
            return 0
            ;;
        *)
            return 1
            ;;
    esac
}

################################################################################
# STEP 1: Cek System Requirements
################################################################################

check_system_requirements() {
    print_step "Checking system requirements..."
    
    # Cek OS
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        echo "OS: $NAME $VERSION"
    else
        print_error "Cannot detect OS"
        exit 1
    fi
    
    # Cek RAM (dalam MB)
    total_ram=$(free -m | awk '/^Mem:/{print $2}')
    echo "Total RAM: ${total_ram} MB"
    if [ "$total_ram" -lt 4096 ]; then
        print_warning "RAM kurang dari 4GB, performance mungkin lambat"
    fi
    
    # Cek disk space (dalam GB)
    available_space=$(df -BG ~ | awk 'NR==2 {print $4}' | sed 's/G//')
    echo "Available disk space: ${available_space} GB"
    if [ "$available_space" -lt 10 ]; then
        print_warning "Disk space kurang dari 10GB"
    fi
    
    print_success "System requirements check completed"
}

################################################################################
# STEP 2: Update System & Install Dependencies
################################################################################

install_dependencies() {
    print_step "Installing required dependencies..."
    
    if confirm "Update package list and install dependencies?"; then
        # Update package list
        echo "Updating package list..."
        sudo apt update
        
        # Install dependencies
        echo "Installing: curl git unzip xz-utils zip libglu1-mesa..."
        sudo apt install -y curl git unzip xz-utils zip libglu1-mesa
        
        print_success "Dependencies installed successfully"
    else
        print_warning "Skipping dependencies installation"
    fi
}

################################################################################
# STEP 3: Download Flutter SDK
################################################################################

download_flutter() {
    print_step "Downloading Flutter SDK..."
    
    # Set Flutter version (update sesuai kebutuhan)
    FLUTTER_VERSION="3.16.0"
    FLUTTER_URL="https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz"
    
    # Cek apakah Flutter sudah terinstall
    if [ -d "$HOME/flutter" ]; then
        print_warning "Flutter directory already exists at $HOME/flutter"
        if confirm "Remove existing Flutter and reinstall?"; then
            rm -rf "$HOME/flutter"
        else
            print_warning "Skipping Flutter download"
            return
        fi
    fi
    
    if confirm "Download Flutter SDK version ${FLUTTER_VERSION}?"; then
        cd ~
        
        # Download Flutter
        echo "Downloading Flutter from: $FLUTTER_URL"
        wget -O flutter.tar.xz "$FLUTTER_URL"
        
        # Cek apakah download berhasil
        if [ $? -eq 0 ]; then
            print_success "Flutter downloaded successfully"
            
            # Extract Flutter
            echo "Extracting Flutter SDK..."
            tar xf flutter.tar.xz
            
            # Remove tar file untuk save space
            rm flutter.tar.xz
            
            print_success "Flutter extracted to $HOME/flutter"
        else
            print_error "Failed to download Flutter"
            exit 1
        fi
    else
        print_warning "Skipping Flutter download"
    fi
}

################################################################################
# STEP 4: Setup Environment PATH
################################################################################

setup_path() {
    print_step "Setting up Flutter PATH..."
    
    FLUTTER_PATH_EXPORT='export PATH="$PATH:$HOME/flutter/bin"'
    
    # Cek apakah PATH sudah ada di .bashrc
    if grep -q "flutter/bin" ~/.bashrc; then
        print_warning "Flutter PATH already exists in .bashrc"
    else
        if confirm "Add Flutter to PATH in .bashrc?"; then
            echo "" >> ~/.bashrc
            echo "# Flutter" >> ~/.bashrc
            echo "$FLUTTER_PATH_EXPORT" >> ~/.bashrc
            
            print_success "Flutter PATH added to .bashrc"
            
            # Source .bashrc untuk apply perubahan
            export PATH="$PATH:$HOME/flutter/bin"
            
            echo "To apply changes permanently, run: source ~/.bashrc"
        else
            print_warning "Skipping PATH setup"
        fi
    fi
}

################################################################################
# STEP 5: Verify Flutter Installation
################################################################################

verify_flutter() {
    print_step "Verifying Flutter installation..."
    
    # Cek apakah flutter command tersedia
    if command -v flutter &> /dev/null; then
        echo "Flutter command found!"
        
        # Tampilkan Flutter version
        echo ""
        echo "============================================"
        flutter --version
        echo "============================================"
        echo ""
        
        print_success "Flutter installed successfully"
    else
        print_error "Flutter command not found. Please add Flutter to PATH manually:"
        echo "  export PATH=\"\$PATH:\$HOME/flutter/bin\""
        echo "  source ~/.bashrc"
        exit 1
    fi
}

################################################################################
# STEP 6: Run Flutter Doctor
################################################################################

run_flutter_doctor() {
    print_step "Running Flutter Doctor..."
    
    if confirm "Run 'flutter doctor' to check dependencies?"; then
        echo ""
        echo "============================================"
        flutter doctor
        echo "============================================"
        echo ""
        
        print_warning "Note: Beberapa items mungkin belum lengkap (Android Studio, dll)"
        print_warning "Anda perlu install Android Studio secara manual"
    else
        print_warning "Skipping flutter doctor"
    fi
}

################################################################################
# STEP 7: Android Licenses (Optional)
################################################################################

accept_android_licenses() {
    print_step "Accepting Android Licenses..."
    
    # Cek apakah Android SDK sudah terinstall
    if [ -d "$HOME/Android/Sdk" ] || [ -d "/opt/android-sdk" ]; then
        if confirm "Accept all Android licenses?"; then
            flutter doctor --android-licenses
            print_success "Android licenses accepted"
        else
            print_warning "Skipping Android licenses"
        fi
    else
        print_warning "Android SDK not found. Install Android Studio first."
        echo "Download from: https://developer.android.com/studio"
    fi
}

################################################################################
# STEP 8: Create Test Project
################################################################################

create_test_project() {
    print_step "Creating test Flutter project..."
    
    if confirm "Create a test Flutter project (flutter_demo)?"; then
        # Pindah ke home directory
        cd ~
        
        # Hapus project lama jika ada
        if [ -d "flutter_demo" ]; then
            print_warning "flutter_demo directory already exists"
            if confirm "Remove existing flutter_demo and recreate?"; then
                rm -rf flutter_demo
            else
                print_warning "Skipping test project creation"
                return
            fi
        fi
        
        # Create Flutter project
        flutter create flutter_demo
        
        if [ $? -eq 0 ]; then
            print_success "Test project created at ~/flutter_demo"
            
            # Tampilkan instruksi
            echo ""
            echo "============================================"
            echo "To run the project:"
            echo "  cd ~/flutter_demo"
            echo "  flutter run -d chrome"
            echo "============================================"
            echo ""
        else
            print_error "Failed to create test project"
        fi
    else
        print_warning "Skipping test project creation"
    fi
}

################################################################################
# STEP 9: Enable Web Support (Optional)
################################################################################

enable_web_support() {
    print_step "Enabling Flutter Web Support..."
    
    if confirm "Enable Flutter web support?"; then
        flutter config --enable-web
        print_success "Web support enabled"
        echo "You can now run: flutter run -d chrome"
    else
        print_warning "Skipping web support"
    fi
}

################################################################################
# STEP 10: Install KVM untuk Emulator (Optional)
################################################################################

install_kvm() {
    print_step "Installing KVM for Android Emulator..."
    
    # Cek apakah CPU support virtualization
    if egrep -c '(vmx|svm)' /proc/cpuinfo > /dev/null 2>&1; then
        virt_support=$(egrep -c '(vmx|svm)' /proc/cpuinfo)
        if [ "$virt_support" -gt 0 ]; then
            echo "CPU supports hardware virtualization"
            
            if confirm "Install KVM for faster emulator?"; then
                sudo apt install -y qemu-kvm libvirt-daemon-system libvirt-clients bridge-utils
                
                # Tambahkan user ke group kvm
                sudo usermod -aG kvm $USER
                
                print_success "KVM installed successfully"
                print_warning "Logout and login again to apply group changes"
            else
                print_warning "Skipping KVM installation"
            fi
        else
            print_warning "CPU does not support virtualization"
        fi
    else
        print_error "Cannot check CPU virtualization support"
    fi
}

################################################################################
# STEP 11: Display Summary & Next Steps
################################################################################

display_summary() {
    echo ""
    echo "============================================"
    echo "            INSTALLATION SUMMARY"
    echo "============================================"
    
    # Cek Flutter
    if command -v flutter &> /dev/null; then
        echo -e "${GREEN}✓${NC} Flutter SDK: Installed"
        FLUTTER_VER=$(flutter --version | head -n 1)
        echo "  Version: $FLUTTER_VER"
    else
        echo -e "${RED}✗${NC} Flutter SDK: Not found"
    fi
    
    # Cek Dart
    if command -v dart &> /dev/null; then
        echo -e "${GREEN}✓${NC} Dart: Installed"
    else
        echo -e "${RED}✗${NC} Dart: Not found"
    fi
    
    # Cek Git
    if command -v git &> /dev/null; then
        echo -e "${GREEN}✓${NC} Git: Installed"
    else
        echo -e "${RED}✗${NC} Git: Not installed"
    fi
    
    # Cek Android Studio (approximate check)
    if [ -d "/opt/android-studio" ] || [ -d "$HOME/android-studio" ]; then
        echo -e "${GREEN}✓${NC} Android Studio: Detected"
    else
        echo -e "${YELLOW}!${NC} Android Studio: Not detected"
    fi
    
    echo "============================================"
    echo ""
    
    print_step "NEXT STEPS:"
    echo "1. Restart terminal or run: source ~/.bashrc"
    echo "2. Install Android Studio: https://developer.android.com/studio"
    echo "3. Run: flutter doctor"
    echo "4. Accept Android licenses: flutter doctor --android-licenses"
    echo "5. Create AVD (Android Virtual Device) in Android Studio"
    echo "6. Test Flutter: flutter create test_app && cd test_app && flutter run"
    echo ""
    
    print_success "Flutter setup demo completed!"
}

################################################################################
# MAIN EXECUTION
################################################################################

main() {
    echo "============================================"
    echo "   Flutter Setup Script for Linux (Demo)"
    echo "============================================"
    echo ""
    
    # Execute steps
    check_system_requirements
    echo ""
    
    install_dependencies
    echo ""
    
    download_flutter
    echo ""
    
    setup_path
    echo ""
    
    verify_flutter
    echo ""
    
    run_flutter_doctor
    echo ""
    
    accept_android_licenses
    echo ""
    
    enable_web_support
    echo ""
    
    create_test_project
    echo ""
    
    install_kvm
    echo ""
    
    display_summary
}

# Jalankan main function
main

################################################################################
# END OF SCRIPT
################################################################################

# Penjelasan Detail Script:
# 
# 1. BASH SHEBANG (#!/bin/bash)
#    - Menentukan bahwa script ini dijalankan dengan bash shell
#
# 2. COLOR VARIABLES
#    - Menggunakan ANSI escape codes untuk warna terminal
#    - RED: Error messages
#    - GREEN: Success messages
#    - YELLOW: Warning messages
#    - BLUE: Step indicators
#    - NC: Reset warna ke default
#
# 3. HELPER FUNCTIONS
#    - print_step(): Print langkah yang sedang dijalankan (biru)
#    - print_success(): Print pesan sukses (hijau)
#    - print_warning(): Print pesan warning (kuning)
#    - print_error(): Print pesan error (merah)
#    - confirm(): Minta konfirmasi user sebelum action (return 0=yes, 1=no)
#
# 4. check_system_requirements()
#    - Baca OS info dari /etc/os-release
#    - Cek total RAM menggunakan 'free -m' (output dalam MB)
#    - Cek disk space menggunakan 'df -BG' (output dalam GB)
#    - Warn user jika requirements tidak cukup
#
# 5. install_dependencies()
#    - Update apt package list dengan 'sudo apt update'
#    - Install packages: curl, git, unzip, xz-utils, zip, libglu1-mesa
#    - Flag -y untuk auto-confirm installation
#
# 6. download_flutter()
#    - Set FLUTTER_VERSION (hardcoded, bisa diubah)
#    - Construct download URL dari Google Cloud Storage
#    - Cek apakah ~/flutter sudah exists (jika ya, tawarkan remove)
#    - Download dengan wget ke file flutter.tar.xz
#    - Extract dengan tar xf
#    - Hapus tar file untuk save disk space
#
# 7. setup_path()
#    - Check apakah "flutter/bin" sudah ada di ~/.bashrc
#    - Jika belum, append export command ke .bashrc
#    - Export PATH di current session juga
#    - User tetap perlu 'source ~/.bashrc' untuk permanent
#
# 8. verify_flutter()
#    - Gunakan 'command -v flutter' untuk cek apakah flutter command ada
#    - Jika ada, tampilkan 'flutter --version'
#    - Jika tidak, tampilkan error dan exit
#
# 9. run_flutter_doctor()
#    - Jalankan 'flutter doctor' untuk diagnose instalasi
#    - Output akan menunjukkan dependencies yang belum terinstall
#
# 10. accept_android_licenses()
#     - Cek apakah Android SDK ada di ~/Android/Sdk atau /opt/android-sdk
#     - Jika ada, jalankan 'flutter doctor --android-licenses'
#     - User akan diminta accept semua licenses (ketik 'y')
#
# 11. create_test_project()
#     - Gunakan 'flutter create' untuk generate project template
#     - Hapus project lama jika exists
#     - Tampilkan instruksi untuk run project
#
# 12. enable_web_support()
#     - Jalankan 'flutter config --enable-web'
#     - Memungkinkan 'flutter run -d chrome'
#
# 13. install_kvm()
#     - Cek CPU virtualization support dengan egrep /proc/cpuinfo
#     - Install qemu-kvm dan dependencies
#     - Tambahkan user ke group 'kvm' dengan usermod -aG
#     - User perlu logout/login untuk apply group membership
#
# 14. display_summary()
#     - Cek status setiap component (Flutter, Dart, Git, Android Studio)
#     - Tampilkan checklist dengan color (✓ = green, ✗ = red, ! = yellow)
#     - Tampilkan next steps untuk user
#
# 15. main()
#     - Orchestrate semua functions di atas
#     - Execute step by step dengan confirmation
#     - Tampilkan summary di akhir
#
# CARA MENGGUNAKAN SCRIPT INI:
# 
# 1. Save script ke file: flutter_setup.sh
# 2. Beri permission execute: chmod +x flutter_setup.sh
# 3. Jalankan script: ./flutter_setup.sh
# 4. Follow prompts dan confirm setiap step
# 5. Setelah selesai, restart terminal atau run: source ~/.bashrc
#
# CATATAN PENTING:
# - Script ini meminta konfirmasi di setiap step (safe untuk dipelajari)
# - Beberapa step butuh sudo (password required)
# - Internet connection diperlukan untuk download
# - Estimasi waktu: 10-30 menit (tergantung internet speed)
# - Script ini TIDAK install Android Studio (harus manual)
#
# TROUBLESHOOTING:
# - Jika 'flutter command not found': source ~/.bashrc atau restart terminal
# - Jika download gagal: cek internet connection, coba manual download
# - Jika permission denied: pastikan user punya sudo access
# - Jika emulator lambat: install KVM (step 10)
#
# CUSTOMIZATION:
# - Ubah FLUTTER_VERSION untuk install versi lain
# - Tambahkan steps sesuai kebutuhan
# - Modifikasi confirm messages
# - Tambahkan logging ke file jika diperlukan