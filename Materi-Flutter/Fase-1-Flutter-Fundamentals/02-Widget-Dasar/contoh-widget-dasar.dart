import 'package:flutter/material.dart';
// Import package material untuk menggunakan Material Design widgets
// Package ini berisi semua widget dasar seperti Text, Button, Icon, dll

// ============================================================================
// MAIN FUNCTION - Entry Point Aplikasi
// ============================================================================
void main() {
  // main() adalah fungsi pertama yang dijalankan ketika aplikasi start
  runApp(const MyApp());
  // runApp() adalah fungsi dari Flutter yang me-render widget sebagai root aplikasi
  // const: membuat widget ini compile-time constant untuk optimization
}

// ============================================================================
// ROOT WIDGET - StatelessWidget
// ============================================================================
class MyApp extends StatelessWidget {
  // MyApp adalah root widget aplikasi
  // extends StatelessWidget: widget ini tidak punya state yang bisa berubah
  
  const MyApp({Key? key}) : super(key: key);
  // Constructor dengan optional key parameter
  // Key digunakan Flutter untuk identify widget di widget tree
  // super(key: key): pass key ke parent class constructor

  @override
  Widget build(BuildContext context) {
    // build() method dipanggil Flutter untuk me-render widget
    // BuildContext: object yang berisi informasi tentang posisi widget di tree
    // Return type: Widget (harus return sebuah widget)
    
    return MaterialApp(
      // MaterialApp: root widget untuk Material Design app
      // Menyediakan theme, navigation, dan features Material Design
      
      title: 'Flutter Widget Dasar Demo',
      // title: nama aplikasi (muncul di task manager/recent apps)
      
      debugShowCheckedModeBanner: false,
      // Hilangkan banner "DEBUG" di pojok kanan atas
      
      theme: ThemeData(
        // theme: konfigurasi global untuk warna dan style aplikasi
        
        primarySwatch: Colors.blue,
        // primarySwatch: warna utama aplikasi (berbagai shade dari biru)
        // Flutter otomatis generate light & dark variants
        
        scaffoldBackgroundColor: Colors.grey[50],
        // Background color untuk semua Scaffold widgets
        
        appBarTheme: const AppBarTheme(
          // Custom styling untuk semua AppBar
          elevation: 2,
          // elevation: ketinggian shadow AppBar
          centerTitle: true,
          // Title AppBar di tengah (default: kiri di Android)
        ),
      ),
      
      home: const WidgetDasarPage(),
      // home: widget pertama yang ditampilkan ketika app dibuka
      // const: optimization karena widget ini tidak berubah
    );
  }
}

// ============================================================================
// MAIN PAGE - StatelessWidget dengan Berbagai Widget Dasar
// ============================================================================
class WidgetDasarPage extends StatelessWidget {
  // Page yang menampilkan berbagai contoh widget dasar
  
  const WidgetDasarPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold: struktur layout dasar Material Design app
      // Menyediakan appBar, body, floatingActionButton, drawer, dll
      
      appBar: AppBar(
        // AppBar: header bar di atas aplikasi
        
        title: const Text('Widget Dasar Flutter'),
        // title: widget yang ditampilkan di tengah/kiri AppBar (biasanya Text)
        // const: optimization
        
        leading: IconButton(
          // leading: widget di sebelah kiri AppBar (biasanya back button atau menu)
          icon: const Icon(Icons.menu),
          // Icon: menampilkan icon dari Material Icons library
          // Icons.menu: hamburger menu icon (≡)
          
          onPressed: () {
            // onPressed: callback function ketika button di-click
            print('Menu button pressed');
            // print: output ke console (untuk debugging)
          },
        ),
        
        actions: [
          // actions: list widget di sebelah kanan AppBar (biasanya action buttons)
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              print('Search button pressed');
            },
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            // Icons.more_vert: three-dot vertical menu icon (⋮)
            onPressed: () {
              print('More button pressed');
            },
          ),
        ],
        
        backgroundColor: Colors.blue,
        // backgroundColor: warna background AppBar
        // Colors.blue: predefined color dari Flutter
        
        elevation: 4,
        // elevation: ketinggian shadow (0 = flat, semakin besar semakin tinggi)
      ),
      
      body: SingleChildScrollView(
        // SingleChildScrollView: membuat content bisa di-scroll
        // Berguna jika content lebih panjang dari layar
        
        padding: const EdgeInsets.all(16.0),
        // padding: jarak dari edge layar ke content
        // EdgeInsets.all(16.0): padding 16 pixels di semua sisi (top, bottom, left, right)
        
        child: Column(
          // Column: menyusun children secara vertikal (top to bottom)
          
          crossAxisAlignment: CrossAxisAlignment.start,
          // crossAxisAlignment: alignment horizontal untuk Column
          // .start: align ke kiri
          // Options: start, center, end, stretch
          
          children: [
            // children: list of widgets yang disusun vertikal
            
            // ================================================================
            // SECTION 1: TEXT WIDGETS
            // ================================================================
            _buildSectionTitle('1. Text Widget'),
            // Memanggil helper method untuk membuat section title
            
            const SizedBox(height: 8),
            // SizedBox: box dengan ukuran tertentu, biasa digunakan untuk spacing
            // height: 8: tinggi 8 pixels (vertical spacing)
            
            const Text(
              'Ini adalah Text widget sederhana',
              // Text: widget untuk menampilkan string/text
            ),
            
            const SizedBox(height: 8),
            
            const Text(
              'Text dengan styling custom',
              style: TextStyle(
                // TextStyle: konfigurasi styling untuk text
                fontSize: 20,
                // fontSize: ukuran font dalam logical pixels
                
                fontWeight: FontWeight.bold,
                // fontWeight: ketebalan font
                // Options: normal, bold, w100-w900
                
                color: Colors.blue,
                // color: warna text
                
                letterSpacing: 1.5,
                // letterSpacing: jarak antar huruf (dalam pixels)
                
                fontStyle: FontStyle.italic,
                // fontStyle: normal atau italic
              ),
            ),
            
            const SizedBox(height: 8),
            
            const Text(
              'Text ini sangat panjang dan akan dibatasi maksimal 2 baris, sisanya akan ditampilkan dengan ellipsis (...)',
              maxLines: 2,
              // maxLines: maksimal jumlah baris yang ditampilkan
              
              overflow: TextOverflow.ellipsis,
              // overflow: behavior ketika text terlalu panjang
              // Options: clip (potong), ellipsis (...), fade (fade out)
            ),
            
            const SizedBox(height: 16),
            
            // ================================================================
            // SECTION 2: CONTAINER WIDGET
            // ================================================================
            _buildSectionTitle('2. Container Widget'),
            
            const SizedBox(height: 8),
            
            Container(
              // Container: widget serbaguna untuk styling, sizing, positioning
              // Seperti <div> di HTML
              
              width: double.infinity,
              // width: lebar container
              // double.infinity: full width (selebar parent)
              
              height: 100,
              // height: tinggi container dalam pixels
              
              padding: const EdgeInsets.all(16),
              // padding: jarak dari border ke child (inside spacing)
              
              margin: const EdgeInsets.symmetric(vertical: 8),
              // margin: jarak dari widget lain (outside spacing)
              // symmetric(vertical: 8): 8px top & bottom, 0 left & right
              
              decoration: BoxDecoration(
                // decoration: styling untuk container (color, border, shadow, dll)
                // CATATAN: jika pakai decoration, color harus di dalam decoration
                
                color: Colors.blue[100],
                // color: warna background
                // Colors.blue[100]: light blue (shade 100)
                
                borderRadius: BorderRadius.circular(12),
                // borderRadius: rounded corners
                // circular(12): semua corner radius 12px
                
                border: Border.all(
                  // border: border outline
                  color: Colors.blue,
                  width: 2,
                  // width: ketebalan border dalam pixels
                ),
                
                boxShadow: [
                  // boxShadow: list of shadows (bisa multiple)
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    // color: warna shadow dengan opacity
                    // withOpacity(0.3): 30% opacity
                    
                    spreadRadius: 2,
                    // spreadRadius: seberapa luas shadow menyebar
                    
                    blurRadius: 5,
                    // blurRadius: seberapa blur/halus shadow
                    
                    offset: const Offset(0, 3),
                    // offset: posisi shadow (x, y)
                    // (0, 3): 0px horizontal, 3px vertical (shadow ke bawah)
                  ),
                ],
              ),
              
              child: const Center(
                // Center: widget yang meng-center child-nya
                child: Text(
                  'Container dengan styling lengkap',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    // w500: medium weight
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 8),
            
            Container(
              // Container dengan gradient background
              width: double.infinity,
              height: 80,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  // gradient: background gradient (linear atau radial)
                  colors: [Colors.purple, Colors.blue],
                  // colors: list warna untuk gradient
                  
                  begin: Alignment.topLeft,
                  // begin: posisi start gradient
                  
                  end: Alignment.bottomRight,
                  // end: posisi end gradient
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  'Container dengan Gradient',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // ================================================================
            // SECTION 3: ROW & COLUMN
            // ================================================================
            _buildSectionTitle('3. Row & Column Layout'),
            
            const SizedBox(height: 8),
            
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.amber[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                // Column: menyusun children secara vertikal
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Row (Horizontal):',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    // Row: menyusun children secara horizontal (left to right)
                    
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    // mainAxisAlignment: alignment di main axis (horizontal untuk Row)
                    // spaceEvenly: space merata di antara dan di sekitar items
                    // Options: start, center, end, spaceBetween, spaceAround, spaceEvenly
                    
                    children: [
                      _buildColorBox(Colors.red, 'Red'),
                      _buildColorBox(Colors.green, 'Green'),
                      _buildColorBox(Colors.blue, 'Blue'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Column (Vertical):',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    // stretch: full width
                    children: [
                      _buildColorBox(Colors.orange, 'Orange'),
                      const SizedBox(height: 4),
                      _buildColorBox(Colors.purple, 'Purple'),
                      const SizedBox(height: 4),
                      _buildColorBox(Colors.teal, 'Teal'),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            // ================================================================
            // SECTION 4: IMAGE WIDGET
            // ================================================================
            _buildSectionTitle('4. Image Widget'),
            
            const SizedBox(height: 8),
            
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
                // ! (bang operator): assert bahwa value tidak null
              ),
              child: ClipRRect(
                // ClipRRect: clip child dengan rounded corners
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  // Image.network: load image dari internet
                  'https://picsum.photos/400/200',
                  // URL image (Lorem Picsum: random placeholder images)
                  
                  fit: BoxFit.cover,
                  // fit: bagaimana image di-resize dalam container
                  // cover: fill container, crop jika perlu (maintain aspect ratio)
                  // Options: cover, contain, fill, fitWidth, fitHeight, none, scaleDown
                  
                  loadingBuilder: (context, child, loadingProgress) {
                    // loadingBuilder: widget yang ditampilkan saat loading
                    if (loadingProgress == null) {
                      // null: loading selesai
                      return child;
                      // return image yang sudah loaded
                    }
                    return Center(
                      child: CircularProgressIndicator(
                        // CircularProgressIndicator: loading spinner circular
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                        // value: progress percentage (0.0 - 1.0)
                        // null: indeterminate (tidak tahu total)
                      ),
                    );
                  },
                  
                  errorBuilder: (context, error, stackTrace) {
                    // errorBuilder: widget yang ditampilkan jika loading gagal
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error, color: Colors.red, size: 48),
                          SizedBox(height: 8),
                          Text('Failed to load image'),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            
            const SizedBox(height: 8),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ClipOval(
                  // ClipOval: clip child menjadi circular/oval
                  child: Image.network(
                    'https://picsum.photos/100',
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    'https://picsum.photos/101',
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    // shape: bentuk container (rectangle atau circle)
                    border: Border.all(color: Colors.blue, width: 3),
                  ),
                  child: ClipOval(
                    child: Image.network(
                      'https://picsum.photos/102',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // ================================================================
            // SECTION 5: ICON WIDGET
            // ================================================================
            _buildSectionTitle('5. Icon Widget'),
            
            const SizedBox(height: 8),
            
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildIconWithLabel(Icons.home, 'Home', Colors.blue),
                      _buildIconWithLabel(Icons.favorite, 'Favorite', Colors.red),
                      _buildIconWithLabel(Icons.settings, 'Settings', Colors.grey),
                      _buildIconWithLabel(Icons.person, 'Person', Colors.green),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildIconWithLabel(Icons.email, 'Email', Colors.orange),
                      _buildIconWithLabel(Icons.phone, 'Phone', Colors.purple),
                      _buildIconWithLabel(Icons.camera, 'Camera', Colors.teal),
                      _buildIconWithLabel(Icons.search, 'Search', Colors.indigo),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            // ================================================================
            // SECTION 6: BUTTON WIDGETS
            // ================================================================
            _buildSectionTitle('6. Button Widgets'),
            
            const SizedBox(height: 8),
            
            // ElevatedButton: button dengan elevation (shadow)
            SizedBox(
              // SizedBox untuk set full width
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // onPressed: callback ketika button di-click
                  print('ElevatedButton pressed');
                },
                style: ElevatedButton.styleFrom(
                  // styleFrom: static method untuk styling button
                  backgroundColor: Colors.blue,
                  // backgroundColor: warna background button
                  
                  foregroundColor: Colors.white,
                  // foregroundColor: warna text/icon button
                  
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  // padding: space inside button
                  
                  shape: RoundedRectangleBorder(
                    // shape: bentuk button
                    borderRadius: BorderRadius.circular(8),
                  ),
                  
                  elevation: 3,
                  // elevation: ketinggian shadow
                ),
                child: const Text(
                  'ElevatedButton (Primary)',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            
            const SizedBox(height: 8),
            
            // TextButton: button tanpa background
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {
                  print('TextButton pressed');
                },
                style: TextButton.styleFrom(
                  foregroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'TextButton (Secondary)',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            
            const SizedBox(height: 8),
            
            // OutlinedButton: button dengan border
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  print('OutlinedButton pressed');
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: Colors.blue, width: 2),
                  // side: border button
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'OutlinedButton (Alternative)',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Button dengan Icon
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                // .icon: button dengan icon dan label
                onPressed: () {
                  print('Button with icon pressed');
                },
                icon: const Icon(Icons.send),
                // icon: icon di sebelah kiri label
                label: const Text('Send Message'),
                // label: text button
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Disabled Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: null,
                // null: button disabled (tidak bisa di-click)
                child: const Text('Disabled Button'),
              ),
            ),
            
            const SizedBox(height: 8),
            
            // IconButton: button berbentuk icon saja
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    print('Remove pressed');
                  },
                  color: Colors.red,
                  iconSize: 32,
                  // iconSize: ukuran icon
                ),
                const SizedBox(width: 16),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    print('Add pressed');
                  },
                  color: Colors.green,
                  iconSize: 32,
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // ================================================================
            // SECTION 7: COMBINED EXAMPLE - CARD
            // ================================================================
            _buildSectionTitle('7. Combined Example: Card'),
            
            const SizedBox(height: 8),
            
            _buildProductCard(
              imageUrl: 'https://picsum.photos/300/200',
              title: 'Product Name',
              description: 'This is a detailed description of the product.',
              price: '\$99.99',
              rating: 4.5,
            ),
            
            const SizedBox(height: 8),
            
            _buildProductCard(
              imageUrl: 'https://picsum.photos/301/200',
              title: 'Another Product',
              description: 'A different product with amazing features.',
              price: '\$149.99',
              rating: 4.8,
            ),
            
            const SizedBox(height: 24),
            
            // ================================================================
            // INFO BOX
            // ================================================================
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green, width: 2),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info, color: Colors.green, size: 32),
                  SizedBox(width: 12),
                  Expanded(
                    // Expanded: mengisi space yang tersedia di Row/Column
                    child: Text(
                      'Semua widget dasar Flutter telah ditampilkan di atas! '
                      'Explore dan modifikasi code untuk memahami lebih dalam.',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
          ],
        ),
      ),
      
      floatingActionButton: FloatingActionButton(
        // FloatingActionButton (FAB): button melayang di atas content
        // Biasanya untuk primary action (add, create, dll)
        
        onPressed: () {
          print('FAB pressed');
          // Biasanya untuk navigate atau show dialog
        },
        
        child: const Icon(Icons.add),
        // child: biasanya icon
        
        backgroundColor: Colors.blue,
        // backgroundColor: warna background FAB
        
        tooltip: 'Add Item',
        // tooltip: text yang muncul saat long-press (accessibility)
      ),
      
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      // floatingActionButtonLocation: posisi FAB
      // endFloat: kanan bawah (default)
      // Options: endFloat, centerFloat, startFloat, endTop, dll
    );
  }

  // ==========================================================================
  // HELPER METHODS
  // ==========================================================================
  
  // Method untuk membuat section title
  Widget _buildSectionTitle(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  
  // Method untuk membuat colored box (untuk demo Row/Column)
  Widget _buildColorBox(Color color, String label) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
  
  // Method untuk membuat icon dengan label
  Widget _buildIconWithLabel(IconData icon, String label, Color color) {
    return Column(
      children: [
        Icon(
          icon,
          color: color,
          size: 32,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
  
  // Method untuk membuat product card (kombinasi berbagai widget)
  Widget _buildProductCard({
    required String imageUrl,
    required String title,
    required String description,
    required String price,
    required double rating,
  }) {
    // required: parameter wajib diisi
    // named parameters: dipanggil dengan nama (tidak peduli urutan)
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          ClipRRect(
            borderRadius: const BorderRadius.only(
              // only: rounded corners hanya di sisi tertentu
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Image.network(
              imageUrl,
              width: double.infinity,
              height: 150,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 150,
                  color: Colors.grey[300],
                  child: const Icon(Icons.error, size: 48),
                );
              },
            ),
          ),
          
          // Product Details
          Padding(
            // Padding: widget untuk menambahkan padding
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                const SizedBox(height: 4),
                
                // Rating
                Row(
                  children: [
                    ...List.generate(
                      // List.generate: generate list dengan function
                      5,
                      // length: 5 stars
                      (index) => Icon(
                        // Conditional icon: filled atau outlined
                        index < rating ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                        size: 16,
                      ),
                    ),
                    // ... (spread operator): spread list items
                    const SizedBox(width: 4),
                    Text(
                      rating.toString(),
                      // toString(): convert number to string
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
                
                const SizedBox(height: 8),
                
                // Description
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                
                const SizedBox(height: 12),
                
                // Price and Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  // spaceBetween: space di antara items (price & button di ujung)
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        print('Add to cart: $title');
                        // $title: string interpolation
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                      child: const Text('Add to Cart'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==============================================================================
// PENJELASAN TAMBAHAN
// ==============================================================================

/*
STRUKTUR WIDGET TREE APLIKASI INI:

MyApp (MaterialApp)
└── WidgetDasarPage (Scaffold)
    ├── AppBar
    │   ├── leading (IconButton)
    │   ├── title (Text)
    │   └── actions (List<IconButton>)
    ├── body (SingleChildScrollView)
    │   └── Column
    │       ├── Section 1: Text widgets
    │       ├── Section 2: Container widgets
    │       ├── Section 3: Row & Column layouts
    │       ├── Section 4: Image widgets
    │       ├── Section 5: Icon widgets
    │       ├── Section 6: Button widgets
    │       └── Section 7: Combined example (Product Cards)
    └── floatingActionButton (FloatingActionButton)


KONSEP PENTING:

1. WIDGET COMPOSITION
   - Flutter menggunakan composition (nested widgets) bukan inheritance
   - Setiap widget bisa contain widget lain sebagai child/children
   - Example: Container > Padding > Column > Text

2. STATELESS vs STATEFUL
   - StatelessWidget: tidak punya state (immutable)
   - StatefulWidget: punya state yang bisa berubah (mutable)
   - Contoh ini semua StatelessWidget karena tidak ada data yang berubah

3. BUILD METHOD
   - build() dipanggil Flutter untuk render widget
   - Dipanggil berkali-kali (rebuild) ketika state berubah
   - BuildContext berisi info posisi widget di tree

4. CONST CONSTRUCTOR
   - const: compile-time constant, tidak di-rebuild
   - Optimization untuk performance
   - Gunakan const jika widget tidak berubah

5. NAMED vs POSITIONAL PARAMETERS
   - Positional: Text('Hello', style: ...)
   - Named: Container(width: 100, height: 200, ...)
   - Named lebih readable untuk widget dengan banyak properties

6. REQUIRED vs OPTIONAL
   - required: parameter harus diisi
   - optional: bisa null atau punya default value
   - Example: required String title, {int? count}

7. WIDGET KEY
   - Key digunakan Flutter untuk track widget di tree
   - Penting untuk Stateful widget yang bisa move/reorder
   - Biasanya tidak perlu untuk simple app


TIPS BELAJAR:

1. Mulai dari widget sederhana (Text, Icon)
2. Pelajari layout widgets (Container, Row, Column)
3. Kombinasikan widgets untuk membuat UI complex
4. Gunakan hot reload untuk experiment cepat
5. Baca Flutter documentation untuk detail lebih lanjut
6. Practice dengan membuat UI sendiri


CARA MENJALANKAN:

1. Pastikan Flutter SDK sudah terinstall
2. Create project: flutter create my_app
3. Replace lib/main.dart dengan code ini
4. Run: flutter run (di terminal)
5. Atau: click "Run" di IDE (VS Code/Android Studio)
6. Pilih device: chrome, android emulator, atau physical device


EXERCISE:

1. Ubah warna theme menjadi merah (primarySwatch: Colors.red)
2. Tambahkan section baru dengan widget favorit
3. Buat custom button dengan styling berbeda
4. Tambahkan product card dengan data berbeda
5. Experiment dengan layout (ubah Row jadi Column, dll)
6. Tambahkan icon baru di section 5
7. Ubah BoxFit di Image widget dan lihat perbedaannya
8. Buat section dengan nested Row & Column


COMMON MISTAKES TO AVOID:

1. Lupa const: gunakan const untuk optimization
2. Nested widget terlalu dalam: extract ke widget terpisah
3. Hardcode values: gunakan variable atau constant
4. Tidak handle error di Image.network
5. Lupa SizedBox untuk spacing (pakai Container dengan padding)
6. Color di Container dengan decoration (harus di dalam decoration)


NEXT STEPS:

1. Pelajari Layouting (Expanded, Flexible, Stack, Positioned)
2. Pelajari State Management (setState, Provider, dll)
3. Pelajari Navigation (Navigator, Routes)
4. Pelajari Forms & Input (TextField, Checkbox, dll)
5. Pelajari ListView & GridView untuk scrollable lists
6. Pelajari Animation (AnimatedContainer, Hero, dll)
*/
