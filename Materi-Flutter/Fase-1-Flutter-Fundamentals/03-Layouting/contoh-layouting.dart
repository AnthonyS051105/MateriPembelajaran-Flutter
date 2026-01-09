import 'package:flutter/material.dart';
// Import package material untuk menggunakan Material Design widgets

// ============================================================================
// MAIN FUNCTION - Entry Point Aplikasi
// ============================================================================
void main() {
  runApp(const MyApp());
}

// ============================================================================
// ROOT WIDGET
// ============================================================================
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Layouting Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      home: const LayoutingPage(),
    );
  }
}

// ============================================================================
// MAIN PAGE - Demonstrasi Semua Konsep Layouting
// ============================================================================
class LayoutingPage extends StatelessWidget {
  const LayoutingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Layouting Flutter'),
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        // SingleChildScrollView: membuat content bisa di-scroll
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================================================================
            // SECTION 1: EXPANDED WIDGET
            // ================================================================
            _buildSectionTitle('1. Expanded Widget'),
            const SizedBox(height: 8),
            
            const Text(
              'Expanded mengisi semua space yang tersedia:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 1a: Single Expanded
            Container(
              height: 80,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                // Row: menyusun children secara horizontal
                children: [
                  Container(
                    width: 60,
                    color: Colors.red[300],
                    child: const Center(
                      child: Text('Fixed\n60px', textAlign: TextAlign.center),
                    ),
                  ),
                  Expanded(
                    // Expanded: mengisi semua space yang tersedia
                    child: Container(
                      color: Colors.blue[300],
                      child: const Center(
                        child: Text('Expanded\n(fills remaining)'),
                      ),
                    ),
                  ),
                  Container(
                    width: 60,
                    color: Colors.green[300],
                    child: const Center(
                      child: Text('Fixed\n60px', textAlign: TextAlign.center),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            const Text(
              'Multiple Expanded dengan flex ratio:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 1b: Multiple Expanded dengan flex
            Container(
              height: 80,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    // flex: 1 berarti widget ini akan mendapat 1 bagian dari total
                    child: Container(
                      color: Colors.red[300],
                      child: const Center(
                        child: Text('flex: 1\n(25%)', textAlign: TextAlign.center),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    // flex: 2 berarti widget ini akan mendapat 2 bagian dari total
                    // Total flex = 1 + 2 + 1 = 4
                    // Widget ini: 2/4 = 50%
                    child: Container(
                      color: Colors.blue[300],
                      child: const Center(
                        child: Text('flex: 2\n(50%)', textAlign: TextAlign.center),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      color: Colors.green[300],
                      child: const Center(
                        child: Text('flex: 1\n(25%)', textAlign: TextAlign.center),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            const Text(
              'Vertical layout dengan Expanded:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 1c: Expanded di Column (vertical)
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                // Column: menyusun children secara vertikal
                children: [
                  Container(
                    height: 40,
                    color: Colors.purple[300],
                    child: const Center(child: Text('Fixed Header')),
                  ),
                  Expanded(
                    // Expanded di Column mengisi space vertikal
                    child: Container(
                      color: Colors.orange[200],
                      child: const Center(child: Text('Expanded Content')),
                    ),
                  ),
                  Container(
                    height: 40,
                    color: Colors.purple[300],
                    child: const Center(child: Text('Fixed Footer')),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // ================================================================
            // SECTION 2: FLEXIBLE WIDGET
            // ================================================================
            _buildSectionTitle('2. Flexible Widget'),
            const SizedBox(height: 8),
            
            const Text(
              'Flexible dengan FlexFit.loose (respect child size):',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 2a: Flexible dengan FlexFit.loose
            Container(
              height: 80,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    color: Colors.red[300],
                    child: const Center(child: Text('Fixed')),
                  ),
                  Flexible(
                    // Flexible: child bisa lebih kecil dari space yang tersedia
                    fit: FlexFit.loose,
                    // FlexFit.loose: respect child size preference
                    child: Container(
                      width: 100,
                      // width: 100 akan direspect jika space cukup
                      color: Colors.blue[300],
                      child: const Center(
                        child: Text('Flexible\nwidth:100', textAlign: TextAlign.center),
                      ),
                    ),
                  ),
                  Container(
                    width: 60,
                    color: Colors.green[300],
                    child: const Center(child: Text('Fixed')),
                  ),
                  // Space kosong akan terlihat karena Flexible tidak force fill
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            const Text(
              'Flexible dengan FlexFit.tight (sama seperti Expanded):',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 2b: Flexible dengan FlexFit.tight
            Container(
              height: 80,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    color: Colors.red[300],
                    child: const Center(child: Text('Fixed')),
                  ),
                  Flexible(
                    fit: FlexFit.tight,
                    // FlexFit.tight: force fill all available space
                    // Sama behavior dengan Expanded
                    child: Container(
                      width: 100,
                      // width: 100 akan diabaikan, force fill semua space
                      color: Colors.blue[300],
                      child: const Center(
                        child: Text('Flexible.tight\n(fills all)', textAlign: TextAlign.center),
                      ),
                    ),
                  ),
                  Container(
                    width: 60,
                    color: Colors.green[300],
                    child: const Center(child: Text('Fixed')),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // ================================================================
            // SECTION 3: EXPANDED VS FLEXIBLE
            // ================================================================
            _buildSectionTitle('3. Expanded vs Flexible'),
            const SizedBox(height: 8),
            
            _buildComparisonCard(),
            
            const SizedBox(height: 24),
            
            // ================================================================
            // SECTION 4: STACK WIDGET
            // ================================================================
            _buildSectionTitle('4. Stack Widget'),
            const SizedBox(height: 8),
            
            const Text(
              'Stack menyusun children overlap (bertumpuk):',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 4a: Basic Stack
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Stack(
                // Stack: menyusun children overlap (bertumpuk)
                // Widget terakhir di list akan berada di atas (z-index tertinggi)
                alignment: Alignment.center,
                // alignment: posisi default untuk semua children
                children: [
                  // Layer 1 (paling bawah)
                  Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.red[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Layer 1', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                  // Layer 2
                  Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      color: Colors.blue[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Layer 2', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                  // Layer 3 (paling atas)
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.green[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Text('Layer 3\n(top)', textAlign: TextAlign.center),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            const Text(
              'Stack dengan image dan overlay text:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 4b: Image with overlay
            Container(
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                // ClipRRect: clip children dengan rounded corners
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    // Background Image
                    Container(
                      width: double.infinity,
                      height: 150,
                      color: Colors.blue[900],
                      // Simulasi image dengan gradient
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Colors.blue[700]!, Colors.purple[700]!],
                        ),
                      ),
                    ),
                    // Overlay gradient (untuk readable text)
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.7),
                          ],
                        ),
                      ),
                    ),
                    // Text overlay di bottom
                    const Positioned(
                      // Positioned: mengontrol posisi absolute di Stack
                      bottom: 16,
                      left: 16,
                      right: 16,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Beautiful Landscape',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Photo by Amazing Photographer',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Badge di corner
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'NEW',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // ================================================================
            // SECTION 5: POSITIONED WIDGET
            // ================================================================
            _buildSectionTitle('5. Positioned Widget'),
            const SizedBox(height: 8),
            
            const Text(
              'Positioned untuk posisi absolute di Stack:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 5: Positioned corners
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Stack(
                children: [
                  // Center text
                  const Center(
                    child: Text(
                      'Positioned Examples',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ),
                  // Top Left
                  Positioned(
                    top: 8,
                    left: 8,
                    // top & left: jarak dari atas dan kiri Stack
                    child: _buildPositionedBox('TL', Colors.red),
                  ),
                  // Top Right
                  Positioned(
                    top: 8,
                    right: 8,
                    // right: jarak dari kanan Stack
                    child: _buildPositionedBox('TR', Colors.blue),
                  ),
                  // Bottom Left
                  Positioned(
                    bottom: 8,
                    left: 8,
                    // bottom: jarak dari bawah Stack
                    child: _buildPositionedBox('BL', Colors.green),
                  ),
                  // Bottom Right
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: _buildPositionedBox('BR', Colors.orange),
                  ),
                  // Center with offset
                  Positioned(
                    top: 80,
                    left: 0,
                    right: 0,
                    // left: 0 dan right: 0 membuat width full
                    child: Center(
                      child: _buildPositionedBox('Center', Colors.purple),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // ================================================================
            // SECTION 6: ALIGN & CENTER
            // ================================================================
            _buildSectionTitle('6. Align & Center'),
            const SizedBox(height: 8),
            
            const Text(
              'Align widget untuk posisi relatif:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 6: Align positions
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Stack(
                children: [
                  // Center (using Center widget)
                  Center(
                    // Center: shortcut untuk Align(alignment: Alignment.center)
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      color: Colors.blue[100],
                      child: const Text('Center Widget'),
                    ),
                  ),
                  // Top Left
                  Align(
                    alignment: Alignment.topLeft,
                    // Alignment.topLeft = (-1, -1) dalam coordinate system
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(4),
                      color: Colors.red[200],
                      child: const Text('TL'),
                    ),
                  ),
                  // Top Right
                  Align(
                    alignment: Alignment.topRight,
                    // Alignment.topRight = (1, -1)
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(4),
                      color: Colors.green[200],
                      child: const Text('TR'),
                    ),
                  ),
                  // Bottom Center
                  Align(
                    alignment: Alignment.bottomCenter,
                    // Alignment.bottomCenter = (0, 1)
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(4),
                      color: Colors.orange[200],
                      child: const Text('Bottom Center'),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // ================================================================
            // SECTION 7: ASPECTRATIO & FITTEDBOX
            // ================================================================
            _buildSectionTitle('7. AspectRatio & FittedBox'),
            const SizedBox(height: 8),
            
            const Text(
              'AspectRatio untuk maintain width:height ratio:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 7a: AspectRatio
            Row(
              children: [
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    // aspectRatio: width / height
                    // 16/9 = widescreen video ratio
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.blue[300],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text(
                          '16:9\nWidescreen',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 1,
                    // aspectRatio: 1 = square (1:1)
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.green[300],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text(
                          '1:1\nSquare',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 4 / 3,
                    // aspectRatio: 4/3 = standard photo ratio
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.orange[300],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text(
                          '4:3\nStandard',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 12),
            
            const Text(
              'FittedBox untuk scale content:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 7b: FittedBox
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: FittedBox(
                      // FittedBox: scale child untuk fit dalam parent
                      fit: BoxFit.contain,
                      // BoxFit.contain: fit dalam parent, maintain aspect ratio
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(
                          Icons.star,
                          size: 200,
                          // size: 200 tapi akan di-scale down untuk fit
                          color: Colors.amber,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      // BoxFit.scaleDown: scale down only (never scale up)
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'LARGE TEXT',
                          style: TextStyle(
                            fontSize: 50,
                            // fontSize: 50 tapi akan di-scale untuk fit
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // ================================================================
            // SECTION 8: WRAP WIDGET
            // ================================================================
            _buildSectionTitle('8. Wrap Widget'),
            const SizedBox(height: 8),
            
            const Text(
              'Wrap otomatis wrap ke baris baru (tidak overflow):',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 8: Wrap
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue[200]!),
              ),
              child: Wrap(
                // Wrap: seperti Row/Column tapi otomatis wrap ke baris/kolom baru
                spacing: 8.0,
                // spacing: jarak horizontal antar items
                runSpacing: 8.0,
                // runSpacing: jarak vertical antar lines
                children: [
                  _buildChip('Flutter', Colors.blue),
                  _buildChip('Dart', Colors.orange),
                  _buildChip('Mobile Dev', Colors.green),
                  _buildChip('UI/UX', Colors.purple),
                  _buildChip('State Management', Colors.red),
                  _buildChip('Navigation', Colors.teal),
                  _buildChip('Animation', Colors.pink),
                  _buildChip('API Integration', Colors.indigo),
                  // Wrap akan otomatis pindah ke baris baru jika tidak cukup space
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            const Text(
              'Wrap dengan Axis.vertical:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 8b: Wrap vertical
            Container(
              height: 120,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green[200]!),
              ),
              child: Wrap(
                direction: Axis.vertical,
                // direction: Axis.vertical membuat wrap vertikal (seperti Column)
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  _buildChip('Item 1', Colors.blue),
                  _buildChip('Item 2', Colors.green),
                  _buildChip('Item 3', Colors.orange),
                  _buildChip('Item 4', Colors.purple),
                  _buildChip('Item 5', Colors.red),
                  // Wrap ke kolom baru jika tinggi tidak cukup
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // ================================================================
            // SECTION 9: SPACER WIDGET
            // ================================================================
            _buildSectionTitle('9. Spacer Widget'),
            const SizedBox(height: 8),
            
            const Text(
              'Spacer untuk flexible spacing:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 9a: Single Spacer
            Container(
              height: 60,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.purple[200]!),
              ),
              child: Row(
                children: [
                  const Text('Left', style: TextStyle(fontWeight: FontWeight.bold)),
                  const Spacer(),
                  // Spacer: mengisi semua space yang tersedia (seperti Expanded kosong)
                  const Text('Right', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            const Text(
              'Multiple Spacer dengan flex ratio:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 9b: Multiple Spacer
            Container(
              height: 60,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange[200]!),
              ),
              child: Row(
                children: [
                  const Text('Start'),
                  const Spacer(flex: 2),
                  // Spacer dengan flex: 2 (mendapat 2 bagian space)
                  const Text('Middle'),
                  const Spacer(flex: 1),
                  // Spacer dengan flex: 1 (mendapat 1 bagian space)
                  const Text('End'),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            const Text(
              'Practical use case - Action buttons:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 9c: Practical Spacer
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Row(
                children: [
                  TextButton(
                    onPressed: () {},
                    child: const Text('Cancel'),
                  ),
                  const Spacer(),
                  // Spacer mendorong button ke edges
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Save'),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // ================================================================
            // SECTION 10: LAYOUTBUILDER
            // ================================================================
            _buildSectionTitle('10. LayoutBuilder'),
            const SizedBox(height: 8),
            
            const Text(
              'LayoutBuilder untuk responsive layout:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            // Example 10: LayoutBuilder
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey),
              ),
              child: LayoutBuilder(
                // LayoutBuilder: memberikan constraint dari parent
                // Berguna untuk membuat responsive layout
                builder: (context, constraints) {
                  // constraints berisi maxWidth, maxHeight, minWidth, minHeight
                  
                  // Responsive logic berdasarkan width
                  bool isWide = constraints.maxWidth > 400;
                  
                  return Container(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.info, color: Colors.blue),
                            const SizedBox(width: 8),
                            Text(
                              'Max Width: ${constraints.maxWidth.toStringAsFixed(0)}px',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          isWide
                              ? 'Layout: Wide (> 400px)'
                              : 'Layout: Narrow (≤ 400px)',
                          style: TextStyle(
                            color: isWide ? Colors.green : Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Conditional layout based on width
                        isWide
                            ? Row(
                                // Wide layout: horizontal
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 60,
                                      color: Colors.blue[100],
                                      child: const Center(child: Text('Column 1')),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Container(
                                      height: 60,
                                      color: Colors.green[100],
                                      child: const Center(child: Text('Column 2')),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Container(
                                      height: 60,
                                      color: Colors.orange[100],
                                      child: const Center(child: Text('Column 3')),
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                                // Narrow layout: vertical
                                children: [
                                  Container(
                                    height: 50,
                                    color: Colors.blue[100],
                                    child: const Center(child: Text('Row 1')),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    height: 50,
                                    color: Colors.green[100],
                                    child: const Center(child: Text('Row 2')),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    height: 50,
                                    color: Colors.orange[100],
                                    child: const Center(child: Text('Row 3')),
                                  ),
                                ],
                              ),
                      ],
                    ),
                  );
                },
              ),
            ),
            
            const SizedBox(height: 24),
            
            // ================================================================
            // SECTION 11: COMPLEX LAYOUT EXAMPLE
            // ================================================================
            _buildSectionTitle('11. Complex Layout Example'),
            const SizedBox(height: 8),
            
            const Text(
              'Kombinasi berbagai layout widgets:',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            
            _buildComplexCard(),
            
            const SizedBox(height: 24),
            
            // ================================================================
            // INFO BOX
            // ================================================================
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue[200]!),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.lightbulb, color: Colors.blue, size: 32),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tips Layouting:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '• Gunakan Expanded untuk fill space\n'
                          '• Stack untuk overlay widgets\n'
                          '• Wrap untuk auto-wrapping\n'
                          '• LayoutBuilder untuk responsive\n'
                          '• Spacer untuk flexible spacing',
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ==========================================================================
  // HELPER METHODS
  // ==========================================================================
  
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
  
  Widget _buildPositionedBox(String label, Color color) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
  
  Widget _buildChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
        ),
      ),
    );
  }
  
  Widget _buildComparisonCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Expanded vs Flexible Comparison:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),
          
          // Expanded example
          const Text('Expanded (always fills):', style: TextStyle(fontSize: 12)),
          const SizedBox(height: 4),
          Container(
            height: 50,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Container(width: 50, color: Colors.grey[300]),
                Expanded(
                  child: Container(
                    color: Colors.blue[200],
                    child: const Center(
                      child: Text('Fills all space', style: TextStyle(fontSize: 10)),
                    ),
                  ),
                ),
                Container(width: 50, color: Colors.grey[300]),
              ],
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Flexible example
          const Text('Flexible (respects size):', style: TextStyle(fontSize: 12)),
          const SizedBox(height: 4),
          Container(
            height: 50,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Container(width: 50, color: Colors.grey[300]),
                Flexible(
                  child: Container(
                    width: 100,
                    color: Colors.green[200],
                    child: const Center(
                      child: Text('Width: 100', style: TextStyle(fontSize: 10)),
                    ),
                  ),
                ),
                Container(width: 50, color: Colors.grey[300]),
                // Empty space karena Flexible tidak force fill
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildComplexCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header dengan Stack (image + overlay)
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Stack(
              children: [
                // Background
                Container(
                  width: double.infinity,
                  height: 120,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.purple[400]!, Colors.blue[400]!],
                    ),
                  ),
                ),
                // Content dengan Positioned
                Positioned(
                  bottom: 12,
                  left: 12,
                  right: 12,
                  child: Row(
                    children: [
                      // Avatar
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(Icons.person, size: 30),
                      ),
                      const SizedBox(width: 12),
                      // Text info
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'John Doe',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Flutter Developer',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Badge
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Active',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Content dengan Padding
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'About',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Passionate Flutter developer with 3+ years of experience building beautiful mobile applications.',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 16),
                
                // Stats dengan Row + Expanded
                Row(
                  children: [
                    Expanded(
                      child: _buildStatItem('120', 'Projects'),
                    ),
                    Expanded(
                      child: _buildStatItem('5.2k', 'Followers'),
                    ),
                    Expanded(
                      child: _buildStatItem('320', 'Following'),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Skills dengan Wrap
                const Text(
                  'Skills',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildChip('Flutter', Colors.blue),
                    _buildChip('Dart', Colors.orange),
                    _buildChip('Firebase', Colors.amber),
                    _buildChip('API', Colors.green),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Actions dengan Spacer
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        child: const Text('Message'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: const Text('Follow'),
                      ),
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
  
  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}

// ==============================================================================
// PENJELASAN TAMBAHAN
// ==============================================================================

/*
KONSEP LAYOUTING FLUTTER:

1. CONSTRAINT SYSTEM
   Flutter menggunakan "Constraints go down, Sizes go up, Parent sets position"
   - Parent memberikan constraint (min/max width & height) ke child
   - Child memilih size dalam constraint tersebut
   - Parent menempatkan child di posisi tertentu

2. EXPANDED
   - Mengisi SEMUA space yang tersedia
   - Hanya bisa digunakan di Row, Column, atau Flex
   - Gunakan flex untuk proportional sizing
   - flex: 2 berarti dapat 2x lipat space dari flex: 1

3. FLEXIBLE
   - Child BISA menggunakan space, tapi tidak harus
   - FlexFit.loose: respect child size preference
   - FlexFit.tight: sama seperti Expanded (force fill)
   - Gunakan untuk widget yang punya ukuran preferensi

4. STACK
   - Children overlap (bertumpuk)
   - Widget terakhir di list berada di atas (z-index tertinggi)
   - Gunakan alignment untuk posisi default semua children
   - Perfect untuk overlay (image + text, badge, dll)

5. POSITIONED
   - Hanya bisa digunakan sebagai direct child dari Stack
   - Mengontrol posisi absolute: top, bottom, left, right
   - Positioned.fill untuk full size
   - Set top + bottom untuk auto-calculate height
   - Set left + right untuk auto-calculate width

6. ALIGN
   - Align child ke posisi tertentu di parent
   - Alignment menggunakan coordinate system (-1 to 1)
   - Center adalah shortcut untuk Align(alignment: Alignment.center)

7. ASPECTRATIO
   - Maintain width:height ratio
   - aspectRatio = width / height
   - 16/9 = widescreen, 1/1 = square, 4/3 = standard
   - Berguna untuk image, video player, dll

8. FITTEDBOX
   - Scale child untuk fit dalam parent
   - Maintain aspect ratio
   - BoxFit.contain: fit dalam parent
   - BoxFit.cover: cover parent (bisa crop)
   - BoxFit.scaleDown: scale down only

9. WRAP
   - Seperti Row/Column tapi otomatis wrap ke baris/kolom baru
   - Tidak overflow (berbeda dengan Row/Column)
   - spacing: jarak antar items
   - runSpacing: jarak antar lines
   - Perfect untuk tags, chips, action buttons

10. SPACER
    - Mengisi space yang tersedia (seperti Expanded kosong)
    - Gunakan untuk distribute space
    - flex untuk proportional spacing
    - Lebih semantic daripada Expanded(child: SizedBox())

11. LAYOUTBUILDER
    - Memberikan constraint dari parent
    - Berguna untuk responsive layout
    - constraints.maxWidth untuk breakpoint
    - builder dipanggil setiap kali constraint berubah


KAPAN MENGGUNAKAN WIDGET APA?

EXPANDED:
- Ingin fill semua space yang tersedia
- Button full width
- Split screen (equal parts)
- Responsive layout tanpa empty space

FLEXIBLE:
- Widget punya ukuran preferensi
- Ingin shrink jika space tidak cukup
- Text yang bisa overflow

STACK:
- Overlay widgets (image + text)
- Badge on icon
- Floating action button
- Card with corner badge

POSITIONED:
- Posisi absolute di Stack
- Corner elements
- Overlay dengan posisi spesifik

WRAP:
- Tags/chips collection
- Multiple buttons yang bisa wrap
- Image gallery
- Any collection yang mungkin overflow

SPACER:
- Space between buttons
- Push widget ke edges
- Flexible spacing distribution

LAYOUTBUILDER:
- Responsive breakpoints
- Adaptive columns
- Dynamic font size
- Conditional widget based on size


COMMON MISTAKES:

1. Menggunakan Expanded di luar Row/Column/Flex
   ❌ Container(child: Expanded(...))
   ✓ Row(children: [Expanded(...)])

2. Positioned di luar Stack
   ❌ Column(children: [Positioned(...)])
   ✓ Stack(children: [Positioned(...)])

3. Hardcode size untuk responsive layout
   ❌ Container(width: 300, ...)
   ✓ Expanded(child: Container(...))

4. Nested Expanded tanpa intermediate flex widget
   ❌ Column(children: [Expanded(child: Row(children: [Expanded(...)]))])
   (This can work but be careful with constraints)

5. Lupa spacing di Wrap
   ❌ Wrap(children: [...])
   ✓ Wrap(spacing: 8, runSpacing: 8, children: [...])


BEST PRACTICES:

1. Gunakan Expanded untuk responsive layout
2. Stack untuk overlay, bukan Column/Row
3. Wrap untuk collections yang bisa overflow
4. LayoutBuilder untuk breakpoints
5. Spacer untuk flexible spacing
6. AspectRatio untuk maintain ratio
7. FittedBox untuk scale content
8. Extract complex layout ke widget terpisah


EXERCISE:

1. Buat layout dengan 3 kolom equal width menggunakan Expanded
2. Buat image dengan text overlay menggunakan Stack + Positioned
3. Buat tag list yang auto-wrap menggunakan Wrap
4. Buat layout yang berubah based on screen width menggunakan LayoutBuilder
5. Buat button row dengan space between menggunakan Spacer
6. Buat square image container menggunakan AspectRatio
7. Experiment dengan flex ratio di Expanded
8. Buat profile card menggunakan kombinasi semua layout widgets


NEXT STEPS:

1. Pelajari State Management (setState, StatefulWidget)
2. Pelajari ListView & GridView
3. Pelajari Custom Scrollable Layouts
4. Pelajari Animation
5. Pelajari Responsive Design Patterns
6. Pelajari Performance Optimization
*/
