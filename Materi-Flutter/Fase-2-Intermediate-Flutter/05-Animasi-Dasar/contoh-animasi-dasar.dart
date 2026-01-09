// ============================================================================
// CONTOH PROGRAM LENGKAP: ANIMASI DASAR FLUTTER
// ============================================================================
// File ini berisi implementasi lengkap dari semua konsep animasi yang
// dipelajari di materi-animasi-dasar.md
//
// Struktur:
// - Main App dengan navigasi ke semua contoh
// - Setiap contoh dalam screen terpisah
// - Kode lengkap dan siap dijalankan
// ============================================================================

/*
══════════════════════════════════════════════════════════════════════════════
DAFTAR ISI IMPLEMENTASI
══════════════════════════════════════════════════════════════════════════════

📱 MAIN APP
   └─ AnimationDemoApp (entry point)
   └─ HomePage (menu navigasi ke semua demo)

📦 BAGIAN 1: IMPLICIT ANIMATIONS (10 Demos)
   1. AnimatedContainerDemo - Animasi size, color, border radius
   2. AnimatedOpacityDemo - Fade in/out effects
   3. AnimatedPositionedDemo - Movement dalam Stack
   4. AnimatedAlignDemo - Perubahan alignment
   5. AnimatedPaddingDemo - Dynamic padding
   6. AnimatedDefaultTextStyleDemo - Text style transitions
   7. AnimatedCrossFadeDemo - Smooth widget switching
   8. AnimatedSwitcherDemo - Widget replacement dengan animasi
   9. TweenAnimationBuilderDemo - Custom implicit animations
   10. CombinedImplicitDemo - Kombinasi multiple implicit animations

📦 BAGIAN 2: EXPLICIT ANIMATIONS (8 Demos)
   11. AnimationControllerDemo - Manual controller usage
   12. AnimatedBuilderDemo - Efficient rebuilds
   13. FadeTransitionDemo - Explicit fade effects
   14. ScaleTransitionDemo - Scale animations
   15. SlideTransitionDemo - Slide in/out
   16. RotationTransitionDemo - Rotation effects
   17. MultipleTransitionsDemo - Kombinasi transitions
   18. CustomTransitionDemo - Build custom transition

📦 BAGIAN 3: TWEEN & CURVES (6 Demos)
   19. BasicTweenDemo - Tween<double>, Color, Size
   20. CurvesComparisonDemo - Visual comparison 10+ curves
   21. TweenSequenceDemo - Sequential animations
   22. ColorTweenDemo - Smooth color transitions
   23. CustomTweenDemo - Custom Tween implementation
   24. IntervalDemo - Staggered timing dengan Interval

📦 BAGIAN 4: HERO ANIMATIONS (4 Demos)
   25. BasicHeroDemo - Image gallery dengan Hero
   26. ProductDetailHeroDemo - E-commerce product transition
   27. ProfileHeroDemo - Avatar → Profile page
   28. CustomFlightHeroDemo - Custom flight animation

📦 BAGIAN 5: ADVANCED ANIMATIONS (5 Demos)
   29. StaggeredAnimationDemo - Waterfall effect
   30. PhysicsAnimationDemo - Spring simulation
   31. AnimatedListDemo - Insert/remove dengan animasi
   32. ComplexSequenceDemo - Multi-step sequence
   33. PerformanceOptimizedDemo - Best practices showcase

📦 BAGIAN 6: REAL-WORLD EXAMPLES (6 Demos)
   34. LoadingAnimationDemo - Custom loading indicators
   35. OnboardingAnimationDemo - Smooth onboarding flow
   36. FABMenuDemo - Expandable FAB menu
   37. BottomSheetDemo - Animated bottom sheet
   38. CardFlipDemo - 3D card flip effect
   39. PageTransitionDemo - Custom page transitions

══════════════════════════════════════════════════════════════════════════════
TOTAL: 39 DEMO SCREENS
══════════════════════════════════════════════════════════════════════════════

Cara menggunakan file ini:
1. Copy seluruh file ini
2. Buat Flutter project baru: flutter create animation_demo
3. Replace file main.dart dengan file ini
4. Run: flutter run
5. Navigate melalui menu untuk explore setiap demo

══════════════════════════════════════════════════════════════════════════════
*/

import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(AnimationDemoApp());
}

// ============================================================================
// MAIN APP
// ============================================================================

class AnimationDemoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Animation Demos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        cardTheme: CardTheme(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      home: HomePage(),
    );
  }
}

// ============================================================================
// HOME PAGE - NAVIGATION MENU
// ============================================================================

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Animation Demos'),
        elevation: 0,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildSectionHeader('📦 BAGIAN 1: IMPLICIT ANIMATIONS'),
          _buildDemoCard(context, '1. AnimatedContainer', AnimatedContainerDemo()),
          _buildDemoCard(context, '2. AnimatedOpacity', AnimatedOpacityDemo()),
          _buildDemoCard(context, '3. AnimatedPositioned', AnimatedPositionedDemo()),
          _buildDemoCard(context, '4. AnimatedAlign', AnimatedAlignDemo()),
          _buildDemoCard(context, '5. AnimatedPadding', AnimatedPaddingDemo()),
          _buildDemoCard(context, '6. AnimatedDefaultTextStyle', AnimatedDefaultTextStyleDemo()),
          _buildDemoCard(context, '7. AnimatedCrossFade', AnimatedCrossFadeDemo()),
          _buildDemoCard(context, '8. AnimatedSwitcher', AnimatedSwitcherDemo()),
          _buildDemoCard(context, '9. TweenAnimationBuilder', TweenAnimationBuilderDemo()),
          _buildDemoCard(context, '10. Combined Implicit', CombinedImplicitDemo()),
          
          SizedBox(height: 24),
          _buildSectionHeader('📦 BAGIAN 2: EXPLICIT ANIMATIONS'),
          _buildDemoCard(context, '11. AnimationController', AnimationControllerDemo()),
          _buildDemoCard(context, '12. AnimatedBuilder', AnimatedBuilderDemo()),
          _buildDemoCard(context, '13. FadeTransition', FadeTransitionDemo()),
          _buildDemoCard(context, '14. ScaleTransition', ScaleTransitionDemo()),
          _buildDemoCard(context, '15. SlideTransition', SlideTransitionDemo()),
          _buildDemoCard(context, '16. RotationTransition', RotationTransitionDemo()),
          _buildDemoCard(context, '17. Multiple Transitions', MultipleTransitionsDemo()),
          _buildDemoCard(context, '18. Custom Transition', CustomTransitionDemo()),
          
          SizedBox(height: 24),
          _buildSectionHeader('📦 BAGIAN 3: TWEEN & CURVES'),
          _buildDemoCard(context, '19. Basic Tween', BasicTweenDemo()),
          _buildDemoCard(context, '20. Curves Comparison', CurvesComparisonDemo()),
          _buildDemoCard(context, '21. TweenSequence', TweenSequenceDemo()),
          _buildDemoCard(context, '22. Color Tween', ColorTweenDemo()),
          _buildDemoCard(context, '23. Custom Tween', CustomTweenDemo()),
          _buildDemoCard(context, '24. Interval Demo', IntervalDemo()),
          
          SizedBox(height: 24),
          _buildSectionHeader('📦 BAGIAN 4: HERO ANIMATIONS'),
          _buildDemoCard(context, '25. Basic Hero', BasicHeroDemo()),
          _buildDemoCard(context, '26. Product Detail Hero', ProductDetailHeroDemo()),
          _buildDemoCard(context, '27. Profile Hero', ProfileHeroDemo()),
          _buildDemoCard(context, '28. Custom Flight Hero', CustomFlightHeroDemo()),
          
          SizedBox(height: 24),
          _buildSectionHeader('📦 BAGIAN 5: ADVANCED ANIMATIONS'),
          _buildDemoCard(context, '29. Staggered Animation', StaggeredAnimationDemo()),
          _buildDemoCard(context, '30. Physics Animation', PhysicsAnimationDemo()),
          _buildDemoCard(context, '31. AnimatedList', AnimatedListDemo()),
          _buildDemoCard(context, '32. Complex Sequence', ComplexSequenceDemo()),
          _buildDemoCard(context, '33. Performance Optimized', PerformanceOptimizedDemo()),
          
          SizedBox(height: 24),
          _buildSectionHeader('📦 BAGIAN 6: REAL-WORLD EXAMPLES'),
          _buildDemoCard(context, '34. Loading Animations', LoadingAnimationDemo()),
          _buildDemoCard(context, '35. Onboarding Animation', OnboardingAnimationDemo()),
          _buildDemoCard(context, '36. FAB Menu', FABMenuDemo()),
          _buildDemoCard(context, '37. Animated Bottom Sheet', BottomSheetDemo()),
          _buildDemoCard(context, '38. Card Flip', CardFlipDemo()),
          _buildDemoCard(context, '39. Page Transitions', PageTransitionDemo()),
          
          SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.blue[700],
        ),
      ),
    );
  }

  Widget _buildDemoCard(BuildContext context, String title, Widget screen) {
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(title),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => screen),
          );
        },
      ),
    );
  }
}

// ============================================================================
// BAGIAN 1: IMPLICIT ANIMATIONS
// ============================================================================

// ============================================================================
// DEMO 1: AnimatedContainer
// ============================================================================
class AnimatedContainerDemo extends StatefulWidget {
  @override
  _AnimatedContainerDemoState createState() => _AnimatedContainerDemoState();
}

class _AnimatedContainerDemoState extends State<AnimatedContainerDemo> {
  bool _isExpanded = false;
  Color _color = Colors.blue;
  double _borderRadius = 8.0;
  double _width = 100;
  double _height = 100;

  void _toggleExpand() {
    setState(() {
      _isExpanded = !_isExpanded;
      _width = _isExpanded ? 200 : 100;
      _height = _isExpanded ? 200 : 100;
      _color = _isExpanded ? Colors.red : Colors.blue;
      _borderRadius = _isExpanded ? 50 : 8;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AnimatedContainer Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated Container
            AnimatedContainer(
              duration: Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              width: _width,
              height: _height,
              decoration: BoxDecoration(
                color: _color,
                borderRadius: BorderRadius.circular(_borderRadius),
                boxShadow: [
                  BoxShadow(
                    color: _color.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  _isExpanded ? Icons.star : Icons.favorite,
                  color: Colors.white,
                  size: _isExpanded ? 80 : 40,
                ),
              ),
            ),
            
            SizedBox(height: 40),
            
            // Button
            ElevatedButton(
              onPressed: _toggleExpand,
              child: Text(_isExpanded ? 'Shrink' : 'Expand'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
            ),
            
            SizedBox(height: 20),
            
            // Info
            Container(
              padding: EdgeInsets.all(16),
              margin: EdgeInsets.symmetric(horizontal: 32),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AnimatedContainer animates:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text('• Size: ${_width.toInt()}x${_height.toInt()}'),
                  Text('• Color: ${_color == Colors.blue ? "Blue" : "Red"}'),
                  Text('• Border Radius: ${_borderRadius.toInt()}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 2: AnimatedOpacity
// ============================================================================
class AnimatedOpacityDemo extends StatefulWidget {
  @override
  _AnimatedOpacityDemoState createState() => _AnimatedOpacityDemoState();
}

class _AnimatedOpacityDemoState extends State<AnimatedOpacityDemo> {
  bool _isVisible = true;
  double _opacity = 1.0;

  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
      _opacity = _isVisible ? 1.0 : 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AnimatedOpacity Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated Opacity Widget
            AnimatedOpacity(
              opacity: _opacity,
              duration: Duration(milliseconds: 800),
              curve: Curves.easeInOut,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.purple, Colors.pink],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.visibility, color: Colors.white, size: 60),
                      SizedBox(height: 12),
                      Text(
                        'Hello!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 40),
            
            // Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _toggleVisibility,
                  icon: Icon(_isVisible ? Icons.visibility_off : Icons.visibility),
                  label: Text(_isVisible ? 'Hide' : 'Show'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 20),
            
            // Opacity Slider
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  Text(
                    'Manual Opacity Control',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Slider(
                    value: _opacity,
                    min: 0.0,
                    max: 1.0,
                    divisions: 10,
                    label: _opacity.toStringAsFixed(1),
                    onChanged: (value) {
                      setState(() {
                        _opacity = value;
                        _isVisible = value > 0.5;
                      });
                    },
                  ),
                  Text('Opacity: ${_opacity.toStringAsFixed(1)}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 3: AnimatedPositioned
// ============================================================================
class AnimatedPositionedDemo extends StatefulWidget {
  @override
  _AnimatedPositionedDemoState createState() => _AnimatedPositionedDemoState();
}

class _AnimatedPositionedDemoState extends State<AnimatedPositionedDemo> {
  bool _isTopLeft = true;

  void _moveBox() {
    setState(() {
      _isTopLeft = !_isTopLeft;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AnimatedPositioned Demo')),
      body: Column(
        children: [
          // Stack with AnimatedPositioned
          Expanded(
            child: Container(
              margin: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Stack(
                children: [
                  // Corner markers
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Text('TOP LEFT', style: TextStyle(color: Colors.grey)),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Text('TOP RIGHT', style: TextStyle(color: Colors.grey)),
                  ),
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: Text('BOTTOM LEFT', style: TextStyle(color: Colors.grey)),
                  ),
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Text('BOTTOM RIGHT', style: TextStyle(color: Colors.grey)),
                  ),
                  
                  // Animated Box
                  AnimatedPositioned(
                    duration: Duration(milliseconds: 600),
                    curve: Curves.elasticOut,
                    top: _isTopLeft ? 50 : null,
                    left: _isTopLeft ? 50 : null,
                    bottom: _isTopLeft ? null : 50,
                    right: _isTopLeft ? null : 50,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.orange, Colors.deepOrange],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.5),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Icon(
                          Icons.rocket_launch,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Controls
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                ElevatedButton.icon(
                  onPressed: _moveBox,
                  icon: Icon(Icons.swap_horiz),
                  label: Text(_isTopLeft ? 'Move to Bottom Right' : 'Move to Top Left'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  ),
                ),
                SizedBox(height: 16),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'AnimatedPositioned animates position changes within a Stack',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// DEMO 4: AnimatedAlign
// ============================================================================
class AnimatedAlignDemo extends StatefulWidget {
  @override
  _AnimatedAlignDemoState createState() => _AnimatedAlignDemoState();
}

class _AnimatedAlignDemoState extends State<AnimatedAlignDemo> {
  int _selectedAlignment = 0;
  
  final List<Alignment> _alignments = [
    Alignment.topLeft,
    Alignment.topCenter,
    Alignment.topRight,
    Alignment.centerLeft,
    Alignment.center,
    Alignment.centerRight,
    Alignment.bottomLeft,
    Alignment.bottomCenter,
    Alignment.bottomRight,
  ];
  
  final List<String> _alignmentNames = [
    'Top Left',
    'Top Center',
    'Top Right',
    'Center Left',
    'Center',
    'Center Right',
    'Bottom Left',
    'Bottom Center',
    'Bottom Right',
  ];

  void _nextAlignment() {
    setState(() {
      _selectedAlignment = (_selectedAlignment + 1) % _alignments.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AnimatedAlign Demo')),
      body: Column(
        children: [
          // Container with AnimatedAlign
          Expanded(
            child: Container(
              margin: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: AnimatedAlign(
                alignment: _alignments[_selectedAlignment],
                duration: Duration(milliseconds: 500),
                curve: Curves.easeInOutCubic,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.teal, Colors.cyan],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.teal.withOpacity(0.5),
                        blurRadius: 15,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Icon(
                      Icons.navigation,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          // Controls
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Current Alignment:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 8),
                Text(
                  _alignmentNames[_selectedAlignment],
                  style: TextStyle(fontSize: 20, color: Colors.teal),
                ),
                SizedBox(height: 16),
                
                ElevatedButton.icon(
                  onPressed: _nextAlignment,
                  icon: Icon(Icons.skip_next),
                  label: Text('Next Position'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  ),
                ),
                
                SizedBox(height: 16),
                
                // Grid of alignment buttons
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Quick Select:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 4,
                          crossAxisSpacing: 4,
                          childAspectRatio: 2.5,
                        ),
                        itemCount: 9,
                        itemBuilder: (context, index) {
                          return ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _selectedAlignment = index;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedAlignment == index
                                  ? Colors.teal
                                  : Colors.grey[300],
                              padding: EdgeInsets.all(4),
                            ),
                            child: FittedBox(
                              child: Text(
                                '${index + 1}',
                                style: TextStyle(
                                  color: _selectedAlignment == index
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// DEMO 5: AnimatedPadding
// ============================================================================
class AnimatedPaddingDemo extends StatefulWidget {
  @override
  _AnimatedPaddingDemoState createState() => _AnimatedPaddingDemoState();
}

class _AnimatedPaddingDemoState extends State<AnimatedPaddingDemo> {
  double _paddingValue = 16.0;
  bool _isExpanded = false;

  void _togglePadding() {
    setState(() {
      _isExpanded = !_isExpanded;
      _paddingValue = _isExpanded ? 60.0 : 16.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AnimatedPadding Demo')),
      body: Column(
        children: [
          // Container with AnimatedPadding
          Expanded(
            child: Container(
              margin: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.indigo[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.indigo[200]!, width: 2),
              ),
              child: AnimatedPadding(
                padding: EdgeInsets.all(_paddingValue),
                duration: Duration(milliseconds: 600),
                curve: Curves.easeInOutBack,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.indigo, Colors.purple],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.indigo.withOpacity(0.5),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.crop_free,
                          color: Colors.white,
                          size: 60,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Content Area',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Padding: ${_paddingValue.toInt()}px',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          // Controls
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                ElevatedButton.icon(
                  onPressed: _togglePadding,
                  icon: Icon(_isExpanded ? Icons.compress : Icons.expand),
                  label: Text(_isExpanded ? 'Decrease Padding' : 'Increase Padding'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                  ),
                ),
                
                SizedBox(height: 16),
                
                // Slider for manual control
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Manual Padding Control',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          Text('0'),
                          Expanded(
                            child: Slider(
                              value: _paddingValue,
                              min: 0,
                              max: 100,
                              divisions: 20,
                              label: _paddingValue.toInt().toString(),
                              onChanged: (value) {
                                setState(() {
                                  _paddingValue = value;
                                  _isExpanded = value > 50;
                                });
                              },
                            ),
                          ),
                          Text('100'),
                        ],
                      ),
                      Text(
                        'Current: ${_paddingValue.toInt()}px',
                        style: TextStyle(color: Colors.indigo),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: 12),
                
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'AnimatedPadding smoothly animates padding changes around the child widget',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.indigo[700]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// DEMO 6: AnimatedDefaultTextStyle
// ============================================================================
class AnimatedDefaultTextStyleDemo extends StatefulWidget {
  @override
  _AnimatedDefaultTextStyleDemoState createState() => _AnimatedDefaultTextStyleDemoState();
}

class _AnimatedDefaultTextStyleDemoState extends State<AnimatedDefaultTextStyleDemo> {
  bool _isLarge = false;
  int _styleIndex = 0;

  final List<TextStyle> _styles = [
    TextStyle(
      fontSize: 20,
      color: Colors.blue,
      fontWeight: FontWeight.normal,
    ),
    TextStyle(
      fontSize: 40,
      color: Colors.red,
      fontWeight: FontWeight.bold,
    ),
    TextStyle(
      fontSize: 30,
      color: Colors.green,
      fontWeight: FontWeight.w300,
      fontStyle: FontStyle.italic,
    ),
    TextStyle(
      fontSize: 50,
      color: Colors.purple,
      fontWeight: FontWeight.w900,
      letterSpacing: 5,
    ),
  ];

  void _toggleStyle() {
    setState(() {
      _isLarge = !_isLarge;
    });
  }

  void _nextStyle() {
    setState(() {
      _styleIndex = (_styleIndex + 1) % _styles.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AnimatedDefaultTextStyle Demo')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 32),
              
              // Example 1: Simple toggle
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Example 1: Size & Color Toggle',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    AnimatedDefaultTextStyle(
                      style: TextStyle(
                        fontSize: _isLarge ? 36 : 20,
                        color: _isLarge ? Colors.orange : Colors.blue,
                        fontWeight: _isLarge ? FontWeight.bold : FontWeight.normal,
                      ),
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                      child: Text('Animated Text!'),
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _toggleStyle,
                      child: Text(_isLarge ? 'Make Small' : 'Make Large'),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 24),
              
              // Example 2: Multiple styles
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Example 2: Style Carousel',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    AnimatedDefaultTextStyle(
                      style: _styles[_styleIndex],
                      duration: Duration(milliseconds: 600),
                      curve: Curves.elasticOut,
                      child: Text(
                        'Style ${_styleIndex + 1}',
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _nextStyle,
                      icon: Icon(Icons.skip_next),
                      label: Text('Next Style'),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 24),
              
              // Style indicators
              Container(
                padding: EdgeInsets.all(16),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Current Style ${_styleIndex + 1}:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text('• Size: ${_styles[_styleIndex].fontSize?.toInt()}'),
                    Text('• Color: ${_styles[_styleIndex].color?.toString().split('(')[1].split(')')[0]}'),
                    Text('• Weight: ${_styles[_styleIndex].fontWeight?.toString().split('.')[1]}'),
                  ],
                ),
              ),
              
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 7: AnimatedCrossFade
// ============================================================================
class AnimatedCrossFadeDemo extends StatefulWidget {
  @override
  _AnimatedCrossFadeDemoState createState() => _AnimatedCrossFadeDemoState();
}

class _AnimatedCrossFadeDemoState extends State<AnimatedCrossFadeDemo> {
  bool _showFirst = true;

  void _toggleWidget() {
    setState(() {
      _showFirst = !_showFirst;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AnimatedCrossFade Demo')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 32),
              
              // Example 1: Simple icon cross fade
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Example 1: Icon Cross Fade',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    AnimatedCrossFade(
                      firstChild: Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.wb_sunny,
                          size: 80,
                          color: Colors.yellow,
                        ),
                      ),
                      secondChild: Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          color: Colors.indigo,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.nightlight_round,
                          size: 80,
                          color: Colors.white,
                        ),
                      ),
                      crossFadeState: _showFirst
                          ? CrossFadeState.showFirst
                          : CrossFadeState.showSecond,
                      duration: Duration(milliseconds: 500),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 24),
              
              // Example 2: Complex widget cross fade
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Example 2: Card Cross Fade',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    AnimatedCrossFade(
                      firstChild: _buildCard(
                        'Profile View',
                        Icons.person,
                        Colors.green,
                        'Name: John Doe\nEmail: john@example.com\nPhone: +1234567890',
                      ),
                      secondChild: _buildCard(
                        'Settings View',
                        Icons.settings,
                        Colors.orange,
                        'Notifications: ON\nTheme: Light\nLanguage: English',
                      ),
                      crossFadeState: _showFirst
                          ? CrossFadeState.showFirst
                          : CrossFadeState.showSecond,
                      duration: Duration(milliseconds: 600),
                      firstCurve: Curves.easeInOut,
                      secondCurve: Curves.easeInOut,
                      sizeCurve: Curves.easeInOut,
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 24),
              
              // Toggle button
              ElevatedButton.icon(
                onPressed: _toggleWidget,
                icon: Icon(_showFirst ? Icons.arrow_forward : Icons.arrow_back),
                label: Text(_showFirst ? 'Show Second' : 'Show First'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
              ),
              
              SizedBox(height: 16),
              
              // Info
              Container(
                padding: EdgeInsets.all(12),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'AnimatedCrossFade smoothly transitions between two widgets with fade effect',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
              ),
              
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(String title, IconData icon, Color color, String content) {
    return Container(
      width: 280,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 50, color: Colors.white),
          SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(color: Colors.white, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// DEMO 8: AnimatedSwitcher
// ============================================================================
class AnimatedSwitcherDemo extends StatefulWidget {
  @override
  _AnimatedSwitcherDemoState createState() => _AnimatedSwitcherDemoState();
}

class _AnimatedSwitcherDemoState extends State<AnimatedSwitcherDemo> {
  int _counter = 0;
  int _iconIndex = 0;

  final List<IconData> _icons = [
    Icons.favorite,
    Icons.star,
    Icons.thumb_up,
    Icons.emoji_emotions,
    Icons.celebration,
  ];

  final List<Color> _colors = [
    Colors.red,
    Colors.amber,
    Colors.blue,
    Colors.green,
    Colors.purple,
  ];

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _nextIcon() {
    setState(() {
      _iconIndex = (_iconIndex + 1) % _icons.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AnimatedSwitcher Demo')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 32),
              
              // Example 1: Counter with AnimatedSwitcher
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Example 1: Counter',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    AnimatedSwitcher(
                      duration: Duration(milliseconds: 300),
                      transitionBuilder: (child, animation) {
                        return ScaleTransition(
                          scale: animation,
                          child: child,
                        );
                      },
                      child: Text(
                        '$_counter',
                        // ⚠️ IMPORTANT: Unique key!
                        key: ValueKey<int>(_counter),
                        style: TextStyle(
                          fontSize: 80,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _incrementCounter,
                      icon: Icon(Icons.add),
                      label: Text('Increment'),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 24),
              
              // Example 2: Icon switcher with rotation
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Example 2: Icon Carousel',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    AnimatedSwitcher(
                      duration: Duration(milliseconds: 400),
                      transitionBuilder: (child, animation) {
                        return RotationTransition(
                          turns: animation,
                          child: FadeTransition(
                            opacity: animation,
                            child: child,
                          ),
                        );
                      },
                      child: Container(
                        key: ValueKey<int>(_iconIndex),
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: _colors[_iconIndex],
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: _colors[_iconIndex].withOpacity(0.5),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Icon(
                          _icons[_iconIndex],
                          size: 60,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _nextIcon,
                      icon: Icon(Icons.skip_next),
                      label: Text('Next Icon'),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 24),
              
              // Example 3: Slide transition
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Example 3: Slide Transition',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    AnimatedSwitcher(
                      duration: Duration(milliseconds: 400),
                      transitionBuilder: (child, animation) {
                        return SlideTransition(
                          position: Tween<Offset>(
                            begin: Offset(1, 0),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        );
                      },
                      child: Container(
                        key: ValueKey<int>(_iconIndex),
                        width: 200,
                        height: 80,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [_colors[_iconIndex], _colors[_iconIndex].withOpacity(0.6)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            'Item ${_iconIndex + 1}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 16),
              
              // Info
              Container(
                padding: EdgeInsets.all(12),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.amber[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Text(
                      '⚠️ Important: Always use unique key!',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'key: ValueKey<int>(value)',
                      style: TextStyle(fontFamily: 'monospace'),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 9: TweenAnimationBuilder
// ============================================================================
class TweenAnimationBuilderDemo extends StatefulWidget {
  @override
  _TweenAnimationBuilderDemoState createState() => _TweenAnimationBuilderDemoState();
}

class _TweenAnimationBuilderDemoState extends State<TweenAnimationBuilderDemo> {
  double _targetValue = 0;
  Color _targetColor = Colors.blue;
  double _targetSize = 100;

  void _animateValue() {
    setState(() {
      _targetValue = _targetValue == 0 ? 100 : 0;
    });
  }

  void _animateColor() {
    setState(() {
      _targetColor = _targetColor == Colors.blue ? Colors.red : Colors.blue;
    });
  }

  void _animateSize() {
    setState(() {
      _targetSize = _targetSize == 100 ? 200 : 100;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('TweenAnimationBuilder Demo')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 32),
              
              // Example 1: Double Tween (Progress bar)
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Example 1: Progress Bar',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0, end: _targetValue),
                      duration: Duration(milliseconds: 800),
                      curve: Curves.easeInOut,
                      builder: (context, value, child) {
                        return Column(
                          children: [
                            // Progress bar
                            Container(
                              width: 300,
                              height: 30,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Stack(
                                children: [
                                  Container(
                                    width: 300 * (value / 100),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [Colors.blue, Colors.purple],
                                      ),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  Center(
                                    child: Text(
                                      '${value.toInt()}%',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _animateValue,
                      child: Text(_targetValue == 0 ? 'Fill' : 'Empty'),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 24),
              
              // Example 2: Color Tween
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Example 2: Color Transition',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    TweenAnimationBuilder<Color?>(
                      tween: ColorTween(begin: Colors.blue, end: _targetColor),
                      duration: Duration(milliseconds: 600),
                      builder: (context, color, child) {
                        return Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: color!.withOpacity(0.5),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.palette,
                            size: 60,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _animateColor,
                      child: Text('Change Color'),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 24),
              
              // Example 3: Combined animation
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Example 3: Size + Rotation',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 100, end: _targetSize),
                      duration: Duration(milliseconds: 500),
                      curve: Curves.elasticOut,
                      builder: (context, size, child) {
                        return TweenAnimationBuilder<double>(
                          tween: Tween<double>(begin: 0, end: _targetSize == 200 ? math.pi * 2 : 0),
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                          builder: (context, rotation, child) {
                            return Transform.rotate(
                              angle: rotation,
                              child: Container(
                                width: size,
                                height: size,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Colors.green, Colors.teal],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  Icons.star,
                                  size: size * 0.5,
                                  color: Colors.white,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _animateSize,
                      child: Text(_targetSize == 100 ? 'Grow & Rotate' : 'Shrink'),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 16),
              
              // Info
              Container(
                padding: EdgeInsets.all(12),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'TweenAnimationBuilder: Custom implicit animations without AnimationController',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
              ),
              
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 10: Combined Implicit Animations
// ============================================================================
class CombinedImplicitDemo extends StatefulWidget {
  @override
  _CombinedImplicitDemoState createState() => _CombinedImplicitDemoState();
}

class _CombinedImplicitDemoState extends State<CombinedImplicitDemo> {
  bool _isExpanded = false;

  void _toggleAnimation() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Combined Implicit Animations')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 32),
              
              Text(
                'Multiple Animations Combined',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              
              SizedBox(height: 32),
              
              // Combined animation container
              Stack(
                alignment: Alignment.center,
                children: [
                  // Background circle (AnimatedContainer)
                  AnimatedContainer(
                    duration: Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                    width: _isExpanded ? 300 : 200,
                    height: _isExpanded ? 300 : 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: _isExpanded
                            ? [Colors.purple, Colors.pink]
                            : [Colors.blue, Colors.cyan],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: (_isExpanded ? Colors.purple : Colors.blue).withOpacity(0.5),
                          blurRadius: 30,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                  ),
                  
                  // Inner content with AnimatedOpacity and AnimatedScale
                  AnimatedOpacity(
                    duration: Duration(milliseconds: 400),
                    opacity: _isExpanded ? 1.0 : 0.7,
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.elasticOut,
                      transform: Matrix4.identity()
                        ..scale(_isExpanded ? 1.2 : 1.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _isExpanded ? Icons.zoom_out : Icons.zoom_in,
                            size: _isExpanded ? 80 : 60,
                            color: Colors.white,
                          ),
                          SizedBox(height: 8),
                          // AnimatedDefaultTextStyle
                          AnimatedDefaultTextStyle(
                            duration: Duration(milliseconds: 400),
                            style: TextStyle(
                              fontSize: _isExpanded ? 24 : 16,
                              fontWeight: _isExpanded ? FontWeight.bold : FontWeight.normal,
                              color: Colors.white,
                            ),
                            child: Text(_isExpanded ? 'EXPANDED!' : 'Tap Me'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 40),
              
              // Control button
              ElevatedButton.icon(
                onPressed: _toggleAnimation,
                icon: Icon(_isExpanded ? Icons.compress : Icons.expand),
                label: Text(_isExpanded ? 'Collapse' : 'Expand'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  backgroundColor: _isExpanded ? Colors.purple : Colors.blue,
                  foregroundColor: Colors.white,
                ),
              ),
              
              SizedBox(height: 32),
              
              // Info panel
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Combined Animations:',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 12),
                    _buildInfoRow(Icons.check_circle, 'AnimatedContainer', 'Size, color, shadow'),
                    _buildInfoRow(Icons.check_circle, 'AnimatedOpacity', 'Fade effect'),
                    _buildInfoRow(Icons.check_circle, 'Transform', 'Scale transformation'),
                    _buildInfoRow(Icons.check_circle, 'AnimatedDefaultTextStyle', 'Text size & weight'),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline, size: 16, color: Colors.blue),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Multiple implicit animations work together seamlessly!',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String title, String description) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.green),
          SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(color: Colors.black),
                children: [
                  TextSpan(
                    text: '$title: ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// BAGIAN 2: EXPLICIT ANIMATIONS
// ============================================================================

// ============================================================================
// DEMO 11: AnimationController
// ============================================================================
class AnimationControllerDemo extends StatefulWidget {
  @override
  _AnimationControllerDemoState createState() => _AnimationControllerDemoState();
}

class _AnimationControllerDemoState extends State<AnimationControllerDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    
    // Create controller
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    
    // Create animation with curve
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    
    // Listen to status changes
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        print('Animation completed!');
      } else if (status == AnimationStatus.dismissed) {
        print('Animation dismissed!');
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose(); // ⚠️ IMPORTANT: Always dispose!
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AnimationController Demo')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 32),
              
              // Animated widget
              AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: 0.5 + (_animation.value * 0.5),
                    child: Opacity(
                      opacity: _animation.value,
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color.lerp(Colors.blue, Colors.purple, _animation.value)!,
                              Color.lerp(Colors.cyan, Colors.pink, _animation.value)!,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Color.lerp(Colors.blue, Colors.purple, _animation.value)!
                                  .withOpacity(0.5),
                              blurRadius: 30,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Icon(
                            Icons.play_circle_filled,
                            size: 80,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              
              SizedBox(height: 32),
              
              // Animation value display
              AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return Text(
                    'Value: ${_animation.value.toStringAsFixed(2)}',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  );
                },
              ),
              
              SizedBox(height: 32),
              
              // Control buttons
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _controller.forward(),
                    icon: Icon(Icons.play_arrow),
                    label: Text('Forward'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _controller.reverse(),
                    icon: Icon(Icons.fast_rewind),
                    label: Text('Reverse'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _controller.reset(),
                    icon: Icon(Icons.refresh),
                    label: Text('Reset'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _controller.repeat(reverse: true),
                    icon: Icon(Icons.repeat),
                    label: Text('Repeat'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _controller.stop(),
                    icon: Icon(Icons.stop),
                    label: Text('Stop'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  ),
                ],
              ),
              
              SizedBox(height: 24),
              
              // Info panel
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AnimationController Methods:',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 8),
                    Text('• forward() - Animate from 0 to 1'),
                    Text('• reverse() - Animate from 1 to 0'),
                    Text('• reset() - Jump to 0'),
                    Text('• repeat() - Loop animation'),
                    Text('• stop() - Stop animation'),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red[200]!),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.warning, color: Colors.red, size: 20),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Always dispose() controller in dispose() method!',
                              style: TextStyle(fontSize: 12, color: Colors.red[900]),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 12: AnimatedBuilder
// ============================================================================
class AnimatedBuilderDemo extends StatefulWidget {
  @override
  _AnimatedBuilderDemoState createState() => _AnimatedBuilderDemoState();
}

class _AnimatedBuilderDemoState extends State<AnimatedBuilderDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AnimatedBuilder Demo')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 32),
              
              Text(
                'AnimatedBuilder Examples',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              
              SizedBox(height: 32),
              
              // Example 1: Rotating logo
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Example 1: Rotation',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 16),
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: _controller.value * 2 * math.pi,
                          child: child, // ✅ Reuse expensive child!
                        );
                      },
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.blue, Colors.purple],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.flutter_dash, size: 60, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 24),
              
              // Example 2: Pulsing effect
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Example 2: Pulse',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 16),
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        final scale = 1.0 + (math.sin(_controller.value * 2 * math.pi) * 0.2);
                        return Transform.scale(
                          scale: scale,
                          child: Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [Colors.red, Colors.pink],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.red.withOpacity(0.5),
                                  blurRadius: 20 * scale,
                                  spreadRadius: 5 * scale,
                                ),
                              ],
                            ),
                            child: Icon(Icons.favorite, size: 60, color: Colors.white),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 24),
              
              // Example 3: Wave effect
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Example 3: Wave',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        return AnimatedBuilder(
                          animation: _controller,
                          builder: (context, child) {
                            final delay = index * 0.2;
                            final value = math.sin((_controller.value + delay) * 2 * math.pi);
                            return Container(
                              margin: EdgeInsets.symmetric(horizontal: 4),
                              width: 20,
                              height: 60 + (value * 30),
                              decoration: BoxDecoration(
                                color: Colors.primaries[index % Colors.primaries.length],
                                borderRadius: BorderRadius.circular(10),
                              ),
                            );
                          },
                        );
                      }),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 24),
              
              // Info
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.lightbulb, color: Colors.green),
                        SizedBox(width: 8),
                        Text(
                          'Performance Tip:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Pass expensive widgets as child parameter to avoid rebuilding them on every animation frame!',
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 13: FadeTransition
// ============================================================================
class FadeTransitionDemo extends StatefulWidget {
  @override
  _FadeTransitionDemoState createState() => _FadeTransitionDemoState();
}

class _FadeTransitionDemoState extends State<FadeTransitionDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('FadeTransition Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.teal, Colors.cyan],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.teal.withOpacity(0.5),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.brightness_5, size: 80, color: Colors.white),
                    SizedBox(height: 16),
                    Text(
                      'Fade Effect',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 40),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _controller.forward(),
                  icon: Icon(Icons.visibility),
                  label: Text('Fade In'),
                ),
                SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () => _controller.reverse(),
                  icon: Icon(Icons.visibility_off),
                  label: Text('Fade Out'),
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            ElevatedButton.icon(
              onPressed: () => _controller.repeat(reverse: true),
              icon: Icon(Icons.loop),
              label: Text('Toggle'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
            ),
            
            SizedBox(height: 24),
            
            Container(
              margin: EdgeInsets.symmetric(horizontal: 32),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'FadeTransition animates opacity using Animation<double> for smooth performance',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 14: ScaleTransition
// ============================================================================
class ScaleTransitionDemo extends StatefulWidget {
  @override
  _ScaleTransitionDemoState createState() => _ScaleTransitionDemoState();
}

class _ScaleTransitionDemoState extends State<ScaleTransitionDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ScaleTransition Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.orange, Colors.red],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.6),
                      blurRadius: 25,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.auto_awesome,
                  size: 100,
                  color: Colors.white,
                ),
              ),
            ),
            
            SizedBox(height: 40),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _controller.forward(),
                  icon: Icon(Icons.zoom_in),
                  label: Text('Scale Up'),
                ),
                SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () => _controller.reverse(),
                  icon: Icon(Icons.zoom_out),
                  label: Text('Scale Down'),
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            ElevatedButton.icon(
              onPressed: () {
                _controller.reset();
                _controller.forward();
              },
              icon: Icon(Icons.replay),
              label: Text('Pop Animation'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            ),
            
            SizedBox(height: 24),
            
            Container(
              margin: EdgeInsets.symmetric(horizontal: 32),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Text(
                    'Using Curves.elasticOut for bouncy effect',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Perfect for popup dialogs and attention-grabbing elements',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 15: SlideTransition
// ============================================================================
class SlideTransitionDemo extends StatefulWidget {
  @override
  _SlideTransitionDemoState createState() => _SlideTransitionDemoState();
}

class _SlideTransitionDemoState extends State<SlideTransitionDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  int _direction = 0; // 0: left, 1: right, 2: top, 3: bottom

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
    
    _updateAnimation();
  }

  void _updateAnimation() {
    Offset begin;
    switch (_direction) {
      case 0:
        begin = Offset(-1, 0); // From left
        break;
      case 1:
        begin = Offset(1, 0); // From right
        break;
      case 2:
        begin = Offset(0, -1); // From top
        break;
      case 3:
        begin = Offset(0, 1); // From bottom
        break;
      default:
        begin = Offset(-1, 0);
    }
    
    _slideAnimation = Tween<Offset>(
      begin: begin,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));
  }

  void _changeDirection() {
    setState(() {
      _direction = (_direction + 1) % 4;
      _updateAnimation();
      _controller.reset();
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SlideTransition Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.indigo, Colors.blue],
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.swipe,
                          size: 80,
                          color: Colors.white,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Sliding!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 32),
            
            Text(
              'Direction: ${["From Left", "From Right", "From Top", "From Bottom"][_direction]}',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            
            SizedBox(height: 16),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _controller.forward(),
                  icon: Icon(Icons.play_arrow),
                  label: Text('Slide In'),
                ),
                SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () => _controller.reverse(),
                  icon: Icon(Icons.undo),
                  label: Text('Slide Out'),
                ),
              ],
            ),
            
            SizedBox(height: 12),
            
            ElevatedButton.icon(
              onPressed: _changeDirection,
              icon: Icon(Icons.rotate_90_degrees_ccw),
              label: Text('Change Direction'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
            ),
            
            SizedBox(height: 24),
            
            Container(
              margin: EdgeInsets.symmetric(horizontal: 32),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.indigo[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Offset values:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text('• Offset(-1, 0) = From left', style: TextStyle(fontSize: 12)),
                  Text('• Offset(1, 0) = From right', style: TextStyle(fontSize: 12)),
                  Text('• Offset(0, -1) = From top', style: TextStyle(fontSize: 12)),
                  Text('• Offset(0, 1) = From bottom', style: TextStyle(fontSize: 12)),
                  Text('• Offset.zero = Final position', style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 16: RotationTransition
// ============================================================================
class RotationTransitionDemo extends StatefulWidget {
  @override
  _RotationTransitionDemoState createState() => _RotationTransitionDemoState();
}

class _RotationTransitionDemoState extends State<RotationTransitionDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  bool _isRepeating = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    
    _rotationAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  void _toggleRepeat() {
    setState(() {
      _isRepeating = !_isRepeating;
      if (_isRepeating) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('RotationTransition Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RotationTransition(
              turns: _rotationAnimation,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  gradient: SweepGradient(
                    colors: [
                      Colors.red,
                      Colors.orange,
                      Colors.yellow,
                      Colors.green,
                      Colors.blue,
                      Colors.purple,
                      Colors.red,
                    ],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withOpacity(0.5),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Center(
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.refresh,
                      size: 60,
                      color: Colors.purple,
                    ),
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 40),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _controller.forward(),
                  icon: Icon(Icons.rotate_right),
                  label: Text('Rotate'),
                ),
                SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () => _controller.reverse(),
                  icon: Icon(Icons.rotate_left),
                  label: Text('Reverse'),
                ),
              ],
            ),
            
            SizedBox(height: 12),
            
            ElevatedButton.icon(
              onPressed: _toggleRepeat,
              icon: Icon(_isRepeating ? Icons.stop : Icons.loop),
              label: Text(_isRepeating ? 'Stop' : 'Continuous Spin'),
              style: ElevatedButton.styleFrom(
                backgroundColor: _isRepeating ? Colors.red : Colors.green,
              ),
            ),
            
            SizedBox(height: 24),
            
            Container(
              margin: EdgeInsets.symmetric(horizontal: 32),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Text(
                    'RotationTransition uses "turns" not radians',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '• 0.0 = 0°\n• 0.5 = 180°\n• 1.0 = 360° (full rotation)',
                    style: TextStyle(fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 17: Multiple Transitions
// ============================================================================
class MultipleTransitionsDemo extends StatefulWidget {
  @override
  _MultipleTransitionsDemoState createState() => _MultipleTransitionsDemoState();
}

class _MultipleTransitionsDemoState extends State<MultipleTransitionsDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );
    
    // Fade: 0-0.5
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );
    
    // Scale: 0.3-0.8
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.3, 0.8, curve: Curves.elasticOut),
      ),
    );
    
    // Rotation: 0.5-1.0
    _rotationAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.5, 1.0, curve: Curves.easeInOut),
      ),
    );
    
    // Slide: 0-0.6
    _slideAnimation = Tween<Offset>(
      begin: Offset(0, -1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Multiple Transitions Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Combined Explicit Animations',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            
            SizedBox(height: 40),
            
            // Stacked transitions
            SlideTransition(
              position: _slideAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: RotationTransition(
                    turns: _rotationAnimation,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.deepPurple, Colors.pinkAccent],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purple.withOpacity(0.6),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.auto_awesome, size: 60, color: Colors.white),
                          SizedBox(height: 12),
                          Text(
                            'WOW!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 40),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    _controller.reset();
                    _controller.forward();
                  },
                  icon: Icon(Icons.play_arrow),
                  label: Text('Play'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                ),
                SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () => _controller.reverse(),
                  icon: Icon(Icons.fast_rewind),
                  label: Text('Reverse'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                ),
              ],
            ),
            
            SizedBox(height: 24),
            
            Container(
              margin: EdgeInsets.symmetric(horizontal: 24),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Animation Timeline (using Interval):',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  _buildTimelineItem('Fade', '0% - 50%', Colors.blue),
                  _buildTimelineItem('Slide', '0% - 60%', Colors.green),
                  _buildTimelineItem('Scale', '30% - 80%', Colors.orange),
                  _buildTimelineItem('Rotation', '50% - 100%', Colors.purple),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineItem(String name, String range, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 8),
          Text(
            '$name: ',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          ),
          Text(range, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

// ============================================================================
// DEMO 18: Custom Transition
// ============================================================================
class CustomTransitionDemo extends StatefulWidget {
  @override
  _CustomTransitionDemoState createState() => _CustomTransitionDemoState();
}

class _CustomTransitionDemoState extends State<CustomTransitionDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Custom Transition Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Custom Flip Card Effect',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            
            SizedBox(height: 40),
            
            // Custom 3D flip transition
            AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                final angle = _animation.value * math.pi;
                final transform = Matrix4.identity()
                  ..setEntry(3, 2, 0.001) // Perspective
                  ..rotateY(angle);
                
                return Transform(
                  transform: transform,
                  alignment: Alignment.center,
                  child: _animation.value < 0.5
                      ? _buildCard(
                          'FRONT',
                          Icons.credit_card,
                          Colors.blue,
                          Colors.cyan,
                        )
                      : Transform(
                          transform: Matrix4.identity()..rotateY(math.pi),
                          alignment: Alignment.center,
                          child: _buildCard(
                            'BACK',
                            Icons.lock,
                            Colors.purple,
                            Colors.pink,
                          ),
                        ),
                );
              },
            ),
            
            SizedBox(height: 40),
            
            ElevatedButton.icon(
              onPressed: () {
                if (_controller.status == AnimationStatus.completed) {
                  _controller.reverse();
                } else {
                  _controller.forward();
                }
              },
              icon: Icon(Icons.flip),
              label: Text('Flip Card'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                backgroundColor: Colors.deepPurple,
              ),
            ),
            
            SizedBox(height: 24),
            
            Container(
              margin: EdgeInsets.symmetric(horizontal: 32),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Text(
                    'Custom 3D Flip Transition',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Using Matrix4 transform with perspective and rotateY',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(String text, IconData icon, Color color1, Color color2) {
    return Container(
      width: 250,
      height: 150,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color1, color2],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color1.withOpacity(0.5),
            blurRadius: 20,
            spreadRadius: 3,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 50, color: Colors.white),
          SizedBox(height: 12),
          Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// BAGIAN 3: TWEEN & CURVES
// ============================================================================

// ============================================================================
// DEMO 19: Basic Tween
// ============================================================================
class BasicTweenDemo extends StatefulWidget {
  @override
  _BasicTweenDemoState createState() => _BasicTweenDemoState();
}

class _BasicTweenDemoState extends State<BasicTweenDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _doubleTween;
  late Animation<Color?> _colorTween;
  late Animation<Size?> _sizeTween;
  late Animation<Offset> _offsetTween;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    
    // Double Tween (0 to 100)
    _doubleTween = Tween<double>(begin: 0, end: 100).animate(_controller);
    
    // Color Tween (blue to red)
    _colorTween = ColorTween(begin: Colors.blue, end: Colors.red).animate(_controller);
    
    // Size Tween
    _sizeTween = SizeTween(
      begin: Size(50, 50),
      end: Size(200, 200),
    ).animate(_controller);
    
    // Offset Tween
    _offsetTween = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(1, 0),
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Basic Tween Demo')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 32),
              
              // Double Tween
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      '1. Tween<double>',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    AnimatedBuilder(
                      animation: _doubleTween,
                      builder: (context, child) {
                        return Column(
                          children: [
                            Text(
                              _doubleTween.value.toStringAsFixed(1),
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                            SizedBox(height: 8),
                            LinearProgressIndicator(
                              value: _doubleTween.value / 100,
                              minHeight: 8,
                              backgroundColor: Colors.grey[300],
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 16),
              
              // Color Tween
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      '2. ColorTween',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    AnimatedBuilder(
                      animation: _colorTween,
                      builder: (context, child) {
                        return Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            color: _colorTween.value,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: _colorTween.value!.withOpacity(0.5),
                                blurRadius: 20,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.palette,
                            size: 60,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 8),
                    Text('Blue → Red', style: TextStyle(fontSize: 12)),
                  ],
                ),
              ),
              
              SizedBox(height: 16),
              
              // Size Tween
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      '3. SizeTween',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    AnimatedBuilder(
                      animation: _sizeTween,
                      builder: (context, child) {
                        return Container(
                          width: _sizeTween.value!.width,
                          height: _sizeTween.value!.height,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.green, Colors.teal],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              '${_sizeTween.value!.width.toInt()}x${_sizeTween.value!.height.toInt()}',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 16),
              
              // Offset Tween (Slide)
              Container(
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      '4. Tween<Offset>',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    Container(
                      width: 300,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Stack(
                        children: [
                          AnimatedBuilder(
                            animation: _offsetTween,
                            builder: (context, child) {
                              return Positioned(
                                left: _offsetTween.value.dx * 200,
                                top: 15,
                                child: Container(
                                  width: 80,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: Colors.orange,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.directions_car,
                                    color: Colors.white,
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 24),
              
              // Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _controller.forward(),
                    icon: Icon(Icons.play_arrow),
                    label: Text('Animate'),
                  ),
                  SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: () => _controller.reverse(),
                    icon: Icon(Icons.fast_rewind),
                    label: Text('Reverse'),
                  ),
                ],
              ),
              
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 20: Curves Comparison
// ============================================================================
class CurvesComparisonDemo extends StatefulWidget {
  @override
  _CurvesComparisonDemoState createState() => _CurvesComparisonDemoState();
}

class _CurvesComparisonDemoState extends State<CurvesComparisonDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  
  final List<Map<String, dynamic>> _curves = [
    {'name': 'linear', 'curve': Curves.linear},
    {'name': 'easeIn', 'curve': Curves.easeIn},
    {'name': 'easeOut', 'curve': Curves.easeOut},
    {'name': 'easeInOut', 'curve': Curves.easeInOut},
    {'name': 'bounceIn', 'curve': Curves.bounceIn},
    {'name': 'bounceOut', 'curve': Curves.bounceOut},
    {'name': 'elasticIn', 'curve': Curves.elasticIn},
    {'name': 'elasticOut', 'curve': Curves.elasticOut},
    {'name': 'fastOutSlowIn', 'curve': Curves.fastOutSlowIn},
    {'name': 'slowMiddle', 'curve': Curves.slowMiddle},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Curves Comparison')),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _curves.length,
        itemBuilder: (context, index) {
          final curveData = _curves[index];
          return _buildCurveRow(curveData['name'], curveData['curve']);
        },
      ),
    );
  }

  Widget _buildCurveRow(String name, Curve curve) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 12),
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Stack(
              children: [
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    final curvedValue = curve.transform(_controller.value);
                    return Positioned(
                      left: _controller.value * (MediaQuery.of(context).size.width - 100),
                      child: Container(
                        width: 40,
                        height: 40,
                        margin: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.primaries[name.hashCode % Colors.primaries.length],
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            curvedValue.toStringAsFixed(1),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// DEMO 21: TweenSequence
// ============================================================================
class TweenSequenceDemo extends StatefulWidget {
  @override
  _TweenSequenceDemoState createState() => _TweenSequenceDemoState();
}

class _TweenSequenceDemoState extends State<TweenSequenceDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;
  late Animation<double> _sizeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 4),
      vsync: this,
    );
    
    // Color sequence: Blue → Green → Yellow → Red
    _colorAnimation = TweenSequence<Color?>([
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.blue, end: Colors.green),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.green, end: Colors.yellow),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.yellow, end: Colors.red),
        weight: 1,
      ),
    ]).animate(_controller);
    
    // Size sequence: Small → Large → Medium → Small
    _sizeAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 50, end: 200), weight: 2),
      TweenSequenceItem(tween: Tween<double>(begin: 200, end: 120), weight: 1),
      TweenSequenceItem(tween: Tween<double>(begin: 120, end: 50), weight: 1),
    ]).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('TweenSequence Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Multi-Step Animation',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            
            SizedBox(height: 40),
            
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Container(
                  width: _sizeAnimation.value,
                  height: _sizeAnimation.value,
                  decoration: BoxDecoration(
                    color: _colorAnimation.value,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: _colorAnimation.value!.withOpacity(0.6),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Icon(
                      Icons.auto_awesome,
                      size: _sizeAnimation.value * 0.4,
                      color: Colors.white,
                    ),
                  ),
                );
              },
            ),
            
            SizedBox(height: 40),
            
            // Progress indicator
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Column(
                  children: [
                    Text(
                      'Progress: ${(_controller.value * 100).toInt()}%',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Container(
                      width: 300,
                      child: LinearProgressIndicator(
                        value: _controller.value,
                        minHeight: 8,
                        backgroundColor: Colors.grey[300],
                      ),
                    ),
                  ],
                );
              },
            ),
            
            SizedBox(height: 32),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _controller.forward(from: 0),
                  icon: Icon(Icons.play_arrow),
                  label: Text('Play Sequence'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                ),
                SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () => _controller.reset(),
                  icon: Icon(Icons.refresh),
                  label: Text('Reset'),
                ),
              ],
            ),
            
            SizedBox(height: 24),
            
            Container(
              margin: EdgeInsets.symmetric(horizontal: 32),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sequence Timeline:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text('Color: Blue → Green → Yellow → Red', style: TextStyle(fontSize: 11)),
                  Text('Size: 50 → 200 → 120 → 50', style: TextStyle(fontSize: 11)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 22: Color Tween
// ============================================================================
class ColorTweenDemo extends StatefulWidget {
  @override
  _ColorTweenDemoState createState() => _ColorTweenDemoState();
}

class _ColorTweenDemoState extends State<ColorTweenDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _backgroundColorAnimation;
  late Animation<Color?> _textColorAnimation;
  late Animation<Color?> _borderColorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
    
    _backgroundColorAnimation = ColorTween(
      begin: Colors.blue[100],
      end: Colors.purple[900],
    ).animate(_controller);
    
    _textColorAnimation = ColorTween(
      begin: Colors.black,
      end: Colors.white,
    ).animate(_controller);
    
    _borderColorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.purple,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: _backgroundColorAnimation.value,
          appBar: AppBar(
            title: Text('Color Tween Demo'),
            backgroundColor: _borderColorAnimation.value,
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(32),
                  margin: EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _borderColorAnimation.value!,
                      width: 4,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: _borderColorAnimation.value!.withOpacity(0.5),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.color_lens,
                        size: 80,
                        color: _textColorAnimation.value,
                      ),
                      SizedBox(height: 20),
                      Text(
                        'Color Transition',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: _textColorAnimation.value,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Watch the colors change!',
                        style: TextStyle(
                          fontSize: 16,
                          color: _textColorAnimation.value,
                        ),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: 32),
                
                Container(
                  padding: EdgeInsets.all(16),
                  margin: EdgeInsets.symmetric(horizontal: 32),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      _buildColorInfo(
                        'Background',
                        _backgroundColorAnimation.value!,
                      ),
                      Divider(),
                      _buildColorInfo(
                        'Text',
                        _textColorAnimation.value!,
                      ),
                      Divider(),
                      _buildColorInfo(
                        'Border',
                        _borderColorAnimation.value!,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildColorInfo(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                '#${color.value.toRadixString(16).substring(2).toUpperCase()}',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// DEMO 23: Custom Tween
// ============================================================================

// Custom Tween class for BorderRadius
class BorderRadiusTween extends Tween<BorderRadius?> {
  BorderRadiusTween({BorderRadius? begin, BorderRadius? end})
      : super(begin: begin, end: end);

  @override
  BorderRadius? lerp(double t) => BorderRadius.lerp(begin, end, t);
}

class CustomTweenDemo extends StatefulWidget {
  @override
  _CustomTweenDemoState createState() => _CustomTweenDemoState();
}

class _CustomTweenDemoState extends State<CustomTweenDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<BorderRadius?> _borderRadiusAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    
    _borderRadiusAnimation = BorderRadiusTween(
      begin: BorderRadius.circular(0),
      end: BorderRadius.circular(100),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Custom Tween Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Custom BorderRadius Tween',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            
            SizedBox(height: 40),
            
            AnimatedBuilder(
              animation: _borderRadiusAnimation,
              builder: (context, child) {
                return Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.pink, Colors.orange],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: _borderRadiusAnimation.value,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.pink.withOpacity(0.5),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Icon(
                      Icons.crop_square,
                      size: 80,
                      color: Colors.white,
                    ),
                  ),
                );
              },
            ),
            
            SizedBox(height: 40),
            
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final radius = _controller.value * 100;
                return Text(
                  'BorderRadius: ${radius.toInt()}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                );
              },
            ),
            
            SizedBox(height: 24),
            
            Container(
              margin: EdgeInsets.symmetric(horizontal: 32),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Custom Tween Implementation:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'class BorderRadiusTween extends Tween<BorderRadius?> {\n'
                      '  @override\n'
                      '  BorderRadius? lerp(double t) =>\n'
                      '    BorderRadius.lerp(begin, end, t);\n'
                      '}',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11,
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Square (0) ↔ Circle (100)',
                    style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 24: Interval Demo
// ============================================================================
class IntervalDemo extends StatefulWidget {
  @override
  _IntervalDemoState createState() => _IntervalDemoState();
}

class _IntervalDemoState extends State<IntervalDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    );
    
    // Create 5 staggered animations using Interval
    _animations = List.generate(5, (index) {
      final start = index * 0.1;
      final end = start + 0.6;
      return Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Interval Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Staggered Animation with Interval',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            
            SizedBox(height: 40),
            
            // Animated cards
            ...List.generate(5, (index) {
              return AnimatedBuilder(
                animation: _animations[index],
                builder: (context, child) {
                  return Opacity(
                    opacity: _animations[index].value,
                    child: Transform.translate(
                      offset: Offset(0, 50 * (1 - _animations[index].value)),
                      child: Transform.scale(
                        scale: _animations[index].value,
                        child: Container(
                          width: 300,
                          height: 60,
                          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 32),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.primaries[index * 2 % Colors.primaries.length],
                                Colors.primaries[index * 3 % Colors.primaries.length],
                              ],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.primaries[index * 2 % Colors.primaries.length]
                                    .withOpacity(0.4),
                                blurRadius: 15,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              'Item ${index + 1}',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
            
            SizedBox(height: 40),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    _controller.reset();
                    _controller.forward();
                  },
                  icon: Icon(Icons.play_arrow),
                  label: Text('Play'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                ),
                SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () => _controller.reverse(),
                  icon: Icon(Icons.fast_rewind),
                  label: Text('Reverse'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                ),
              ],
            ),
            
            SizedBox(height: 24),
            
            Container(
              margin: EdgeInsets.symmetric(horizontal: 32),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Interval Timing:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  ...List.generate(5, (index) {
                    final start = (index * 0.1 * 100).toInt();
                    final end = ((index * 0.1 + 0.6) * 100).toInt();
                    return Text(
                      'Item ${index + 1}: ${start}% - ${end}%',
                      style: TextStyle(fontSize: 11),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// BAGIAN 4: HERO ANIMATIONS
// ============================================================================

// ============================================================================
// DEMO 25: Basic Hero Animation
// ============================================================================
class BasicHeroDemo extends StatelessWidget {
  final List<Map<String, dynamic>> images = [
    {'id': 'hero-1', 'name': 'Mountain', 'color': Colors.blue, 'icon': Icons.landscape},
    {'id': 'hero-2', 'name': 'Beach', 'color': Colors.orange, 'icon': Icons.beach_access},
    {'id': 'hero-3', 'name': 'City', 'color': Colors.grey, 'icon': Icons.location_city},
    {'id': 'hero-4', 'name': 'Forest', 'color': Colors.green, 'icon': Icons.park},
    {'id': 'hero-5', 'name': 'Desert', 'color': Colors.amber, 'icon': Icons.wb_sunny},
    {'id': 'hero-6', 'name': 'Ocean', 'color': Colors.teal, 'icon': Icons.waves},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Basic Hero Demo'),
        backgroundColor: Colors.indigo,
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.indigo[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.indigo, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Hero Animation Basics',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  '• Tap any card to see Hero animation\n'
                  '• Hero tag must be unique and match\n'
                  '• Automatically creates smooth transition\n'
                  '• Works with any widget (Image, Container, etc.)',
                  style: TextStyle(fontSize: 12, height: 1.5),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1,
              ),
              itemCount: images.length,
              itemBuilder: (context, index) {
                final image = images[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BasicHeroDetailPage(
                          heroTag: image['id'],
                          name: image['name'],
                          color: image['color'],
                          icon: image['icon'],
                        ),
                      ),
                    );
                  },
                  child: Hero(
                    tag: image['id'], // 🎯 Unique Hero tag!
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            image['color'],
                            image['color'].withOpacity(0.6),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: image['color'].withOpacity(0.4),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(image['icon'], size: 60, color: Colors.white),
                          SizedBox(height: 12),
                          Text(
                            image['name'],
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class BasicHeroDetailPage extends StatelessWidget {
  final String heroTag;
  final String name;
  final Color color;
  final IconData icon;

  const BasicHeroDetailPage({
    required this.heroTag,
    required this.name,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            backgroundColor: color,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
              background: Hero(
                tag: heroTag, // 🎯 Same tag as source!
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color, color.withOpacity(0.6)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Center(
                    child: Icon(icon, size: 150, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'This is a detailed view of the $name image. '
                    'Notice how the Hero widget smoothly animates from the grid '
                    'to this full-screen view!',
                    style: TextStyle(fontSize: 16, height: 1.6),
                  ),
                  SizedBox(height: 24),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: color.withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.lightbulb_outline, color: color),
                            SizedBox(width: 8),
                            Text(
                              'How Hero Works:',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Text(
                          '1. Both widgets share the same Hero tag\n'
                          '2. Flutter finds matching tags on both routes\n'
                          '3. Creates smooth transition automatically\n'
                          '4. Widget "flies" from start to end position',
                          style: TextStyle(fontSize: 14, height: 1.6),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 200),
                  Center(
                    child: Text(
                      'Scroll to see more content...',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                  SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// DEMO 26: Product Detail Hero Animation
// ============================================================================
class ProductDetailHeroDemo extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      'id': 'product-1',
      'name': 'Wireless Headphones',
      'price': '\$199',
      'icon': Icons.headphones,
      'color': Colors.purple,
      'rating': 4.8,
      'description': 'Premium wireless headphones with noise cancellation, 30-hour battery life, and crystal clear sound quality.',
    },
    {
      'id': 'product-2',
      'name': 'Smart Watch',
      'price': '\$299',
      'icon': Icons.watch,
      'color': Colors.blue,
      'rating': 4.6,
      'description': 'Advanced fitness tracking, heart rate monitoring, GPS, and smartphone notifications in a sleek design.',
    },
    {
      'id': 'product-3',
      'name': 'Laptop Pro',
      'price': '\$1499',
      'icon': Icons.laptop,
      'color': Colors.indigo,
      'rating': 4.9,
      'description': 'Powerful laptop with M2 chip, 16GB RAM, 512GB SSD, stunning Retina display, and all-day battery.',
    },
    {
      'id': 'product-4',
      'name': 'Camera DSLR',
      'price': '\$899',
      'icon': Icons.camera_alt,
      'color': Colors.teal,
      'rating': 4.7,
      'description': 'Professional 24MP camera with 4K video, dual pixel autofocus, and weather-sealed body.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product Detail Hero'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple[50]!, Colors.blue[50]!],
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.shopping_bag, color: Colors.deepPurple, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Multiple Hero Animations',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  '• Product image, name, and price all animate\n'
                  '• Each element has its own Hero tag\n'
                  '• Creates cohesive transition experience',
                  style: TextStyle(fontSize: 12, height: 1.5),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailPage(product: product),
                      ),
                    );
                  },
                  child: Card(
                    margin: EdgeInsets.only(bottom: 16),
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          // Hero 1: Product Image
                          Hero(
                            tag: '${product['id']}-image',
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    product['color'],
                                    product['color'].withOpacity(0.6),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                product['icon'],
                                size: 40,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Hero 2: Product Name
                                Hero(
                                  tag: '${product['id']}-name',
                                  child: Material(
                                    color: Colors.transparent,
                                    child: Text(
                                      product['name'],
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(Icons.star, color: Colors.amber, size: 16),
                                    SizedBox(width: 4),
                                    Text(
                                      product['rating'].toString(),
                                      style: TextStyle(fontSize: 14),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 4),
                                // Hero 3: Price
                                Hero(
                                  tag: '${product['id']}-price',
                                  child: Material(
                                    color: Colors.transparent,
                                    child: Text(
                                      product['price'],
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProductDetailPage extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductDetailPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: product['color'],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: '${product['id']}-image',
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        product['color'],
                        product['color'].withOpacity(0.6),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      product['icon'],
                      size: 120,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Hero(
                    tag: '${product['id']}-name',
                    child: Material(
                      color: Colors.transparent,
                      child: Text(
                        product['name'],
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 24),
                      SizedBox(width: 6),
                      Text(
                        '${product['rating']} (128 reviews)',
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Hero(
                    tag: '${product['id']}-price',
                    child: Material(
                      color: Colors.transparent,
                      child: Text(
                        product['price'],
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  Text(
                    'Description',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  Text(
                    product['description'],
                    style: TextStyle(fontSize: 16, height: 1.6),
                  ),
                  SizedBox(height: 24),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.local_shipping, color: Colors.blue),
                            SizedBox(width: 8),
                            Text(
                              'Free Shipping',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text('Estimated delivery: 3-5 business days'),
                      ],
                    ),
                  ),
                  SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.shopping_cart),
                      label: Text(
                        'Add to Cart',
                        style: TextStyle(fontSize: 18),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: product['color'],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// DEMO 27: Profile Hero Animation
// ============================================================================
class ProfileHeroDemo extends StatelessWidget {
  final List<Map<String, dynamic>> users = [
    {
      'id': 'user-1',
      'name': 'Sarah Johnson',
      'role': 'Senior Developer',
      'email': 'sarah.johnson@example.com',
      'phone': '+1 234 567 8900',
      'bio': 'Passionate Flutter developer with 5 years of experience building beautiful mobile apps.',
      'color': Colors.pink,
      'initial': 'SJ',
      'posts': 124,
      'followers': 1523,
      'following': 432,
    },
    {
      'id': 'user-2',
      'name': 'Michael Chen',
      'role': 'UI/UX Designer',
      'email': 'michael.chen@example.com',
      'phone': '+1 234 567 8901',
      'bio': 'Creating delightful user experiences through thoughtful design and creative solutions.',
      'color': Colors.blue,
      'initial': 'MC',
      'posts': 89,
      'followers': 2341,
      'following': 567,
    },
    {
      'id': 'user-3',
      'name': 'Emma Davis',
      'role': 'Product Manager',
      'email': 'emma.davis@example.com',
      'phone': '+1 234 567 8902',
      'bio': 'Driving product vision and strategy. Love building products that make a difference.',
      'color': Colors.purple,
      'initial': 'ED',
      'posts': 56,
      'followers': 987,
      'following': 234,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile Hero Demo'),
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.teal[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.person, color: Colors.teal, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Profile Card Hero',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  '• Avatar expands smoothly to profile page\n'
                  '• Name transitions with the avatar\n'
                  '• Great for social apps',
                  style: TextStyle(fontSize: 12, height: 1.5),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 16),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProfileDetailPage(user: user),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          // Hero Avatar
                          Hero(
                            tag: '${user['id']}-avatar',
                            child: CircleAvatar(
                              radius: 35,
                              backgroundColor: user['color'],
                              child: Text(
                                user['initial'],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Hero Name
                                Hero(
                                  tag: '${user['id']}-name',
                                  child: Material(
                                    color: Colors.transparent,
                                    child: Text(
                                      user['name'],
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  user['role'],
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 14,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(Icons.email, size: 16, color: Colors.grey),
                                    SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        user['email'],
                                        style: TextStyle(fontSize: 12, color: Colors.grey),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.chevron_right, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileDetailPage extends StatelessWidget {
  final Map<String, dynamic> user;

  const ProfileDetailPage({required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: user['color'],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      user['color'],
                      user['color'].withOpacity(0.7),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                Transform.translate(
                  offset: Offset(0, -50),
                  child: Column(
                    children: [
                      Hero(
                        tag: '${user['id']}-avatar',
                        child: CircleAvatar(
                          radius: 60,
                          backgroundColor: user['color'],
                          child: Text(
                            user['initial'],
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 42,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      Hero(
                        tag: '${user['id']}-name',
                        child: Material(
                          color: Colors.transparent,
                          child: Text(
                            user['name'],
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        user['role'],
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatColumn('Posts', user['posts'].toString()),
                      _buildStatColumn('Followers', user['followers'].toString()),
                      _buildStatColumn('Following', user['following'].toString()),
                    ],
                  ),
                ),
                SizedBox(height: 24),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'About',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            user['bio'],
                            style: TextStyle(fontSize: 15, height: 1.5),
                          ),
                          SizedBox(height: 16),
                          _buildInfoRow(Icons.email, user['email']),
                          SizedBox(height: 8),
                          _buildInfoRow(Icons.phone, user['phone']),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.person_add),
                      label: Text('Follow', style: TextStyle(fontSize: 16)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: user['color'],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey[600]),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// DEMO 28: Custom Hero Flight Animation
// ============================================================================
class CustomFlightHeroDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Custom Hero Flight'),
        backgroundColor: Colors.deepOrange,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.orange[50]!, Colors.red[50]!],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.flight_takeoff, color: Colors.deepOrange, size: 24),
                        SizedBox(width: 8),
                        Text(
                          'Custom Hero Flight',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Advanced Hero customization with:\n'
                      '• createRectTween: Custom path animation\n'
                      '• flightShuttleBuilder: Custom widget during flight\n'
                      '• Perfect for unique transition effects',
                      style: TextStyle(fontSize: 13, height: 1.5),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
              Text(
                'Tap any card to see custom flight:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 24),
              
              // Example 1: Custom curve flight
              _buildCustomHeroCard(
                context,
                heroTag: 'custom-hero-1',
                title: 'Curved Flight',
                subtitle: 'Uses custom MaterialRectArcTween',
                icon: Icons.airplanemode_active,
                color1: Colors.blue,
                color2: Colors.purple,
                description: 'This hero flies in a curved arc path instead of straight line.',
              ),
              
              SizedBox(height: 16),
              
              // Example 2: Rotating during flight
              _buildRotatingHeroCard(
                context,
                heroTag: 'custom-hero-2',
                title: 'Rotating Flight',
                subtitle: 'Custom flightShuttleBuilder',
                icon: Icons.sync,
                color1: Colors.green,
                color2: Colors.teal,
                description: 'This hero rotates 360° during the flight animation.',
              ),
              
              SizedBox(height: 16),
              
              // Example 3: Scaling during flight
              _buildScalingHeroCard(
                context,
                heroTag: 'custom-hero-3',
                title: 'Scaling Flight',
                subtitle: 'Dynamic size transformation',
                icon: Icons.zoom_out_map,
                color1: Colors.orange,
                color2: Colors.red,
                description: 'This hero scales up during flight, then down at destination.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCustomHeroCard(
    BuildContext context, {
    required String heroTag,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color1,
    required Color color2,
    required String description,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CustomFlightDetailPage(
              heroTag: heroTag,
              title: title,
              icon: icon,
              color1: color1,
              color2: color2,
              description: description,
            ),
          ),
        );
      },
      child: Hero(
        tag: heroTag,
        // 🎯 Custom flight path with MaterialRectArcTween
        createRectTween: (begin, end) {
          return MaterialRectArcTween(begin: begin, end: end);
        },
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color1, color2],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 32, color: Colors.white),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRotatingHeroCard(
    BuildContext context, {
    required String heroTag,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color1,
    required Color color2,
    required String description,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CustomFlightDetailPage(
              heroTag: heroTag,
              title: title,
              icon: icon,
              color1: color1,
              color2: color2,
              description: description,
            ),
          ),
        );
      },
      child: Hero(
        tag: heroTag,
        // 🎯 Custom widget during flight
        flightShuttleBuilder: (flightContext, animation, direction, fromContext, toContext) {
          return RotationTransition(
            turns: animation,
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color1, color2],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: color1.withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 32, color: Colors.white),
                    SizedBox(width: 16),
                    Text(
                      title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color1, color2],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 32, color: Colors.white),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScalingHeroCard(
    BuildContext context, {
    required String heroTag,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color1,
    required Color color2,
    required String description,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CustomFlightDetailPage(
              heroTag: heroTag,
              title: title,
              icon: icon,
              color1: color1,
              color2: color2,
              description: description,
            ),
          ),
        );
      },
      child: Hero(
        tag: heroTag,
        // 🎯 Both custom path and custom shuttle
        createRectTween: (begin, end) {
          return MaterialRectArcTween(begin: begin, end: end);
        },
        flightShuttleBuilder: (flightContext, animation, direction, fromContext, toContext) {
          final curvedAnimation = CurvedAnimation(
            parent: animation,
            curve: Curves.elasticOut,
          );
          
          return ScaleTransition(
            scale: Tween<double>(begin: 1.0, end: 1.5).animate(curvedAnimation),
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color1, color2],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: color1.withOpacity(0.6),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 32, color: Colors.white),
                    SizedBox(width: 16),
                    Text(
                      title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color1, color2],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 32, color: Colors.white),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomFlightDetailPage extends StatelessWidget {
  final String heroTag;
  final String title;
  final IconData icon;
  final Color color1;
  final Color color2;
  final String description;

  const CustomFlightDetailPage({
    required this.heroTag,
    required this.title,
    required this.icon,
    required this.color1,
    required this.color2,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: color1,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(title),
              background: Hero(
                tag: heroTag,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color1, color2],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Center(
                    child: Icon(icon, size: 100, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Text(
                    description,
                    style: TextStyle(fontSize: 16, height: 1.6),
                  ),
                  SizedBox(height: 24),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.code, color: color1),
                            SizedBox(width: 8),
                            Text(
                              'Code Example:',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Hero(\n'
                            '  tag: "unique-tag",\n'
                            '  createRectTween: (begin, end) {\n'
                            '    return MaterialRectArcTween(\n'
                            '      begin: begin, end: end\n'
                            '    );\n'
                            '  },\n'
                            '  flightShuttleBuilder: (\n'
                            '    context, animation, direction,\n'
                            '    fromContext, toContext\n'
                            '  ) {\n'
                            '    return RotationTransition(\n'
                            '      turns: animation,\n'
                            '      child: toContext.widget,\n'
                            '    );\n'
                            '  },\n'
                            '  child: YourWidget(),\n'
                            ')',
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [color1.withOpacity(0.1), color2.withOpacity(0.1)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.lightbulb_outline, color: color1),
                            SizedBox(width: 8),
                            Text(
                              'Key Points:',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Text(
                          '• createRectTween: Defines the flight path\n'
                          '• flightShuttleBuilder: Custom widget during flight\n'
                          '• MaterialRectArcTween: Creates curved path\n'
                          '• Can combine with any transition\n'
                          '• Great for unique user experiences',
                          style: TextStyle(fontSize: 14, height: 1.6),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// BAGIAN 5: ADVANCED ANIMATIONS (Placeholders)
// ============================================================================

// ============================================================================
// DEMO 29: Staggered Animation
// ============================================================================
class StaggeredAnimationDemo extends StatefulWidget {
  @override
  _StaggeredAnimationDemoState createState() => _StaggeredAnimationDemoState();
}

class _StaggeredAnimationDemoState extends State<StaggeredAnimationDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _opacityAnimations;
  late List<Animation<Offset>> _slideAnimations;
  late List<Animation<double>> _scaleAnimations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 2000),
      vsync: this,
    );

    // Create staggered animations for 6 items
    _opacityAnimations = [];
    _slideAnimations = [];
    _scaleAnimations = [];

    for (int i = 0; i < 6; i++) {
      final startTime = i * 0.1; // Delay each item by 10%
      final endTime = startTime + 0.5; // Each animation takes 50% of duration

      // Opacity animation
      _opacityAnimations.add(
        Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Interval(startTime, endTime, curve: Curves.easeOut),
          ),
        ),
      );

      // Slide animation
      _slideAnimations.add(
        Tween<Offset>(begin: Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Interval(startTime, endTime, curve: Curves.easeOutCubic),
          ),
        ),
      );

      // Scale animation
      _scaleAnimations.add(
        Tween<double>(begin: 0.5, end: 1.0).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Interval(startTime, endTime, curve: Curves.elasticOut),
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _playAnimation() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      {'icon': Icons.home, 'title': 'Home', 'color': Colors.blue},
      {'icon': Icons.search, 'title': 'Search', 'color': Colors.green},
      {'icon': Icons.favorite, 'title': 'Favorites', 'color': Colors.red},
      {'icon': Icons.person, 'title': 'Profile', 'color': Colors.purple},
      {'icon': Icons.settings, 'title': 'Settings', 'color': Colors.orange},
      {'icon': Icons.notifications, 'title': 'Notifications', 'color': Colors.teal},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Staggered Animation Demo'),
        backgroundColor: Colors.indigo,
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo[50]!, Colors.purple[50]!],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.waterfall_chart, color: Colors.indigo, size: 24),
                    SizedBox(width: 8),
                    Text(
                      'Staggered Animation',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  '⚡ Waterfall Effect:\n'
                  '• Each item animates with a delay\n'
                  '• Uses Interval to control timing\n'
                  '• Combines opacity + slide + scale\n'
                  '• Creates smooth, professional entrance',
                  style: TextStyle(fontSize: 13, height: 1.5),
                ),
              ],
            ),
          ),
          Expanded(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return FadeTransition(
                      opacity: _opacityAnimations[index],
                      child: SlideTransition(
                        position: _slideAnimations[index],
                        child: ScaleTransition(
                          scale: _scaleAnimations[index],
                          child: Card(
                            margin: EdgeInsets.only(bottom: 16),
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Container(
                              padding: EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    items[index]['color'] as Color,
                                    (items[index]['color'] as Color).withOpacity(0.6),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.3),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      items[index]['icon'] as IconData,
                                      size: 32,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 16),
                                  Text(
                                    items[index]['title'] as String,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: _playAnimation,
                    icon: Icon(Icons.play_arrow),
                    label: Text('Play Staggered Animation', style: TextStyle(fontSize: 16)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Timing Intervals:',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                      SizedBox(height: 4),
                      ...List.generate(6, (i) {
                        final start = (i * 10).toString();
                        final end = (i * 10 + 50).toString();
                        return Text(
                          'Item ${i + 1}: ${start}% - ${end}%',
                          style: TextStyle(fontSize: 11),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// DEMO 30: Physics Animation
// ============================================================================
class PhysicsAnimationDemo extends StatefulWidget {
  @override
  _PhysicsAnimationDemoState createState() => _PhysicsAnimationDemoState();
}

class _PhysicsAnimationDemoState extends State<PhysicsAnimationDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  
  // Physics parameters
  double _mass = 1.0;
  double _stiffness = 100.0;
  double _damping = 10.0;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
    _updatePhysics();
  }

  void _updatePhysics() {
    final spring = SpringDescription(
      mass: _mass,
      stiffness: _stiffness,
      damping: _damping,
    );

    final simulation = SpringSimulation(spring, 0, 1, 0);

    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.linear,
      ),
    );

    // Reset and run with new physics
    _controller.reset();
  }

  void _playAnimation() {
    _controller.reset();
    _controller.animateWith(
      SpringSimulation(
        SpringDescription(
          mass: _mass,
          stiffness: _stiffness,
          damping: _damping,
        ),
        0, // start
        1, // end
        0, // velocity
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Physics Animation Demo'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purple[50]!, Colors.blue[50]!],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.science, color: Colors.deepPurple, size: 24),
                      SizedBox(width: 8),
                      Text(
                        'Physics-Based Animation',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    '🔬 Spring Simulation:\n'
                    '• Mass: Object weight (heavier = slower)\n'
                    '• Stiffness: Spring strength (higher = bouncier)\n'
                    '• Damping: Friction (higher = less oscillation)',
                    style: TextStyle(fontSize: 13, height: 1.5),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 20),
            
            // Animated ball
            Container(
              height: 300,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Align(
                    alignment: Alignment(_controller.value * 2 - 1, 0),
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          colors: [
                            Colors.purple[300]!,
                            Colors.purple[600]!,
                          ],
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purple.withOpacity(0.5),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Icon(Icons.sports_basketball, color: Colors.white, size: 40),
                    ),
                  );
                },
              ),
            ),
            
            SizedBox(height: 20),
            
            // Controls
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Mass slider
                  Text(
                    'Mass: ${_mass.toStringAsFixed(1)}',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Text('Light', style: TextStyle(fontSize: 12)),
                      Expanded(
                        child: Slider(
                          value: _mass,
                          min: 0.1,
                          max: 5.0,
                          divisions: 49,
                          activeColor: Colors.purple,
                          onChanged: (value) {
                            setState(() {
                              _mass = value;
                            });
                          },
                        ),
                      ),
                      Text('Heavy', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  
                  SizedBox(height: 8),
                  
                  // Stiffness slider
                  Text(
                    'Stiffness: ${_stiffness.toStringAsFixed(0)}',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Text('Soft', style: TextStyle(fontSize: 12)),
                      Expanded(
                        child: Slider(
                          value: _stiffness,
                          min: 10.0,
                          max: 500.0,
                          divisions: 49,
                          activeColor: Colors.blue,
                          onChanged: (value) {
                            setState(() {
                              _stiffness = value;
                            });
                          },
                        ),
                      ),
                      Text('Stiff', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  
                  SizedBox(height: 8),
                  
                  // Damping slider
                  Text(
                    'Damping: ${_damping.toStringAsFixed(1)}',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Text('Bouncy', style: TextStyle(fontSize: 12)),
                      Expanded(
                        child: Slider(
                          value: _damping,
                          min: 1.0,
                          max: 50.0,
                          divisions: 49,
                          activeColor: Colors.green,
                          onChanged: (value) {
                            setState(() {
                              _damping = value;
                            });
                          },
                        ),
                      ),
                      Text('Damped', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  
                  SizedBox(height: 24),
                  
                  // Play button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed: _playAnimation,
                      icon: Icon(Icons.play_arrow),
                      label: Text('Play Animation', style: TextStyle(fontSize: 16)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  
                  SizedBox(height: 16),
                  
                  // Presets
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Quick Presets:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _buildPresetChip('Bouncy', 1.0, 200.0, 5.0),
                            _buildPresetChip('Smooth', 1.0, 100.0, 20.0),
                            _buildPresetChip('Stiff', 0.5, 400.0, 25.0),
                            _buildPresetChip('Gentle', 2.0, 50.0, 15.0),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 16),
                  
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.info_outline, size: 16, color: Colors.blue),
                            SizedBox(width: 6),
                            Text(
                              'Physics Formula:',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                          ],
                        ),
                        SizedBox(height: 6),
                        Text(
                          'SpringSimulation uses F = -kx - cv\n'
                          'where k=stiffness, c=damping, x=displacement, v=velocity',
                          style: TextStyle(fontSize: 11, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPresetChip(String label, double mass, double stiffness, double damping) {
    return ActionChip(
      label: Text(label, style: TextStyle(fontSize: 12)),
      onPressed: () {
        setState(() {
          _mass = mass;
          _stiffness = stiffness;
          _damping = damping;
        });
        _playAnimation();
      },
      backgroundColor: Colors.purple[100],
    );
  }
}

// ============================================================================
// DEMO 31: AnimatedList
// ============================================================================
class AnimatedListDemo extends StatefulWidget {
  @override
  _AnimatedListDemoState createState() => _AnimatedListDemoState();
}

class _AnimatedListDemoState extends State<AnimatedListDemo> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<String> _items = ['Item 1', 'Item 2', 'Item 3'];
  int _counter = 4;

  void _addItem() {
    final index = _items.length;
    _items.add('Item $_counter');
    _listKey.currentState?.insertItem(index, duration: Duration(milliseconds: 400));
    _counter++;
  }

  void _removeItem(int index) {
    final removedItem = _items[index];
    _items.removeAt(index);
    
    _listKey.currentState?.removeItem(
      index,
      (context, animation) => _buildItem(removedItem, animation, index),
      duration: Duration(milliseconds: 400),
    );
  }

  void _insertAtPosition(int index) {
    _items.insert(index, 'Item $_counter');
    _listKey.currentState?.insertItem(index, duration: Duration(milliseconds: 400));
    _counter++;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AnimatedList Demo'),
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal[50]!, Colors.cyan[50]!],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.list, color: Colors.teal, size: 24),
                    SizedBox(width: 8),
                    Text(
                      'AnimatedList Widget',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  '📋 Smart List Management:\n'
                  '• Automatically animates insertions\n'
                  '• Smooth removal with size transition\n'
                  '• Uses GlobalKey for state control\n'
                  '• Perfect for dynamic lists',
                  style: TextStyle(fontSize: 13, height: 1.5),
                ),
              ],
            ),
          ),
          Expanded(
            child: AnimatedList(
              key: _listKey,
              initialItemCount: _items.length,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index, animation) {
                return _buildItem(_items[index], animation, index);
              },
            ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _addItem,
                        icon: Icon(Icons.add),
                        label: Text('Add Item'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _items.isNotEmpty ? () => _removeItem(_items.length - 1) : null,
                        icon: Icon(Icons.remove),
                        label: Text('Remove Last'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  'Tap any item to remove it, or long-press to insert after it',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItem(String item, Animation<double> animation, int index) {
    return SizeTransition(
      sizeFactor: animation,
      child: FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: Offset(0.5, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: Curves.easeOut,
          )),
          child: Card(
            margin: EdgeInsets.only(bottom: 12),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: InkWell(
              onTap: () {
                if (_items.contains(item)) {
                  _removeItem(_items.indexOf(item));
                }
              },
              onLongPress: () {
                if (_items.contains(item)) {
                  final currentIndex = _items.indexOf(item);
                  _insertAtPosition(currentIndex + 1);
                }
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.teal[300]!,
                      Colors.teal[500]!,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.drag_handle, color: Colors.white),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        item,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Icon(Icons.close, color: Colors.white.withOpacity(0.7)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 32: Complex Animation Sequence
// ============================================================================
class ComplexSequenceDemo extends StatefulWidget {
  @override
  _ComplexSequenceDemoState createState() => _ComplexSequenceDemoState();
}

class _ComplexSequenceDemoState extends State<ComplexSequenceDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  
  // Phase 1: Scale up (0% - 25%)
  late Animation<double> _scaleAnimation1;
  
  // Phase 2: Rotate (25% - 50%)
  late Animation<double> _rotationAnimation;
  
  // Phase 3: Color change (50% - 75%)
  late Animation<Color?> _colorAnimation;
  
  // Phase 4: Slide down (75% - 100%)
  late Animation<Offset> _slideAnimation;
  
  // Background animation (runs throughout)
  late Animation<double> _backgroundAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 4),
      vsync: this,
    );

    // Phase 1: Scale animation (0% - 25%)
    _scaleAnimation1 = Tween<double>(begin: 0.0, end: 1.5).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.0, 0.25, curve: Curves.elasticOut),
      ),
    );

    // Phase 2: Rotation animation (25% - 50%)
    _rotationAnimation = Tween<double>(begin: 0.0, end: 2.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.25, 0.5, curve: Curves.easeInOut),
      ),
    );

    // Phase 3: Color animation (50% - 75%)
    _colorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.orange,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.5, 0.75, curve: Curves.easeInOut),
      ),
    );

    // Phase 4: Slide animation (75% - 100%)
    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(0, 0.5),
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.75, 1.0, curve: Curves.bounceOut),
      ),
    );

    // Background pulse (continuous)
    _backgroundAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _playSequence() {
    _controller.reset();
    _controller.forward();
  }

  void _playLoop() {
    _controller.reset();
    _controller.repeat();
  }

  void _stop() {
    _controller.stop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Complex Sequence Demo'),
        backgroundColor: Colors.deepOrange,
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orange[50]!, Colors.red[50]!],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.movie_filter, color: Colors.deepOrange, size: 24),
                    SizedBox(width: 8),
                    Text(
                      'Multi-Phase Sequence',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  '🎬 4-Phase Animation:\n'
                  '1. Scale up (0-25%) - Elastic entrance\n'
                  '2. Rotate (25-50%) - 720° spin\n'
                  '3. Color shift (50-75%) - Blue to orange\n'
                  '4. Slide down (75-100%) - Bounce landing',
                  style: TextStyle(fontSize: 13, height: 1.5),
                ),
              ],
            ),
          ),
          Expanded(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Stack(
                  children: [
                    // Background pulse effect
                    Center(
                      child: Transform.scale(
                        scale: _backgroundAnimation.value,
                        child: Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                _colorAnimation.value?.withOpacity(0.1) ?? Colors.blue.withOpacity(0.1),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    
                    // Main animated element
                    Center(
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: RotationTransition(
                          turns: _rotationAnimation,
                          child: ScaleTransition(
                            scale: _scaleAnimation1,
                            child: Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                color: _colorAnimation.value ?? Colors.blue,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: (_colorAnimation.value ?? Colors.blue).withOpacity(0.5),
                                    blurRadius: 30,
                                    spreadRadius: 10,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.star,
                                size: 60,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          
          // Timeline indicator
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildPhaseIndicator('Scale', 0.0, 0.25),
                        _buildPhaseIndicator('Rotate', 0.25, 0.5),
                        _buildPhaseIndicator('Color', 0.5, 0.75),
                        _buildPhaseIndicator('Slide', 0.75, 1.0),
                      ],
                    ),
                    SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: _controller.value,
                      backgroundColor: Colors.grey[300],
                      valueColor: AlwaysStoppedAnimation(Colors.deepOrange),
                      minHeight: 8,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Progress: ${(_controller.value * 100).toStringAsFixed(0)}%',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                );
              },
            ),
          ),
          
          SizedBox(height: 16),
          
          // Controls
          Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _playSequence,
                        icon: Icon(Icons.play_arrow),
                        label: Text('Play Once'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _playLoop,
                        icon: Icon(Icons.repeat),
                        label: Text('Loop'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _stop,
                    icon: Icon(Icons.stop),
                    label: Text('Stop'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhaseIndicator(String label, double start, double end) {
    final isActive = _controller.value >= start && _controller.value <= end;
    return Column(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? Colors.deepOrange : Colors.grey[300],
          ),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            color: isActive ? Colors.deepOrange : Colors.grey[600],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// DEMO 33: Performance Optimization
// ============================================================================
class PerformanceOptimizedDemo extends StatefulWidget {
  @override
  _PerformanceOptimizedDemoState createState() => _PerformanceOptimizedDemoState();
}

class _PerformanceOptimizedDemoState extends State<PerformanceOptimizedDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _useRepaintBoundary = true;
  bool _useConstWidgets = true;
  bool _useChildParameter = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Performance Optimization'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green[50]!, Colors.teal[50]!],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.speed, color: Colors.green, size: 24),
                      SizedBox(width: 8),
                      Text(
                        'Animation Performance Tips',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    '⚡ Optimization Techniques:\n'
                    '1. RepaintBoundary: Isolate repaints\n'
                    '2. const Widgets: Prevent rebuilds\n'
                    '3. Child Parameter: Reuse static widgets\n'
                    '4. Avoid expensive operations in build',
                    style: TextStyle(fontSize: 13, height: 1.5),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 16),
            
            // Toggle switches
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  SwitchListTile(
                    title: Text('Use RepaintBoundary'),
                    subtitle: Text('Isolates animation repaints'),
                    value: _useRepaintBoundary,
                    activeColor: Colors.green,
                    onChanged: (value) {
                      setState(() {
                        _useRepaintBoundary = value;
                      });
                    },
                  ),
                  SwitchListTile(
                    title: Text('Use const Widgets'),
                    subtitle: Text('Static widgets won\'t rebuild'),
                    value: _useConstWidgets,
                    activeColor: Colors.green,
                    onChanged: (value) {
                      setState(() {
                        _useConstWidgets = value;
                      });
                    },
                  ),
                  SwitchListTile(
                    title: Text('Use Child Parameter'),
                    subtitle: Text('Reuse widget in AnimatedBuilder'),
                    value: _useChildParameter,
                    activeColor: Colors.green,
                    onChanged: (value) {
                      setState(() {
                        _useChildParameter = value;
                      });
                    },
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 24),
            
            // Demo animation
            Container(
              height: 300,
              child: _useRepaintBoundary
                  ? RepaintBoundary(
                      child: _buildAnimatedContent(),
                    )
                  : _buildAnimatedContent(),
            ),
            
            SizedBox(height: 24),
            
            // Code examples
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Code Examples:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  
                  // Example 1: RepaintBoundary
                  _buildCodeExample(
                    '1. RepaintBoundary',
                    'RepaintBoundary(\n'
                    '  child: AnimatedBuilder(\n'
                    '    animation: controller,\n'
                    '    builder: (context, child) {\n'
                    '      return Transform.rotate(\n'
                    '        angle: controller.value * 2 * pi,\n'
                    '        child: child,\n'
                    '      );\n'
                    '    },\n'
                    '  ),\n'
                    ')',
                    'Isolates animation repaints from rest of UI',
                    Colors.blue,
                  ),
                  
                  SizedBox(height: 12),
                  
                  // Example 2: const widgets
                  _buildCodeExample(
                    '2. const Widgets',
                    'const Text(\n'
                    '  "This never rebuilds",\n'
                    '  style: const TextStyle(\n'
                    '    fontSize: 16,\n'
                    '  ),\n'
                    ')',
                    'Compiler optimizes - widget reused, not rebuilt',
                    Colors.orange,
                  ),
                  
                  SizedBox(height: 12),
                  
                  // Example 3: child parameter
                  _buildCodeExample(
                    '3. Child Parameter',
                    'AnimatedBuilder(\n'
                    '  animation: controller,\n'
                    '  child: ExpensiveWidget(), // Built once!\n'
                    '  builder: (context, child) {\n'
                    '    return Transform.rotate(\n'
                    '      angle: controller.value,\n'
                    '      child: child, // Reused\n'
                    '    );\n'
                    '  },\n'
                    ')',
                    'Static child widget built only once, reused each frame',
                    Colors.green,
                  ),
                  
                  SizedBox(height: 24),
                  
                  // Performance tips
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.amber[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.amber),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.tips_and_updates, color: Colors.amber[700]),
                            SizedBox(width: 8),
                            Text(
                              'Performance Tips:',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Text(
                          '✓ Use RepaintBoundary for complex animations\n'
                          '✓ Mark static widgets as const\n'
                          '✓ Leverage AnimatedBuilder child parameter\n'
                          '✓ Avoid setState() with large widget trees\n'
                          '✓ Use Opacity widget sparingly (expensive)\n'
                          '✓ Prefer Transform over Padding for animations\n'
                          '✓ Profile with DevTools Performance tab',
                          style: TextStyle(fontSize: 13, height: 1.6),
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedContent() {
    return AnimatedBuilder(
      animation: _animation,
      child: _useChildParameter
          ? (_useConstWidgets
              ? const Icon(Icons.star, size: 80, color: Colors.amber)
              : Icon(Icons.star, size: 80, color: Colors.amber))
          : null,
      builder: (context, child) {
        return Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background circle (always rebuilds)
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Colors.green.withOpacity(0.3),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              
              // Rotating animated element
              Transform.rotate(
                angle: _animation.value * 2 * 3.14159,
                child: Transform.scale(
                  scale: 1.0 + (_animation.value * 0.3),
                  child: _useChildParameter
                      ? child // Reuses the child built above
                      : (_useConstWidgets
                          ? const Icon(Icons.star, size: 80, color: Colors.amber)
                          : Icon(Icons.star, size: 80, color: Colors.amber)),
                ),
              ),
              
              // Static label (should be const)
              Positioned(
                bottom: 20,
                child: _useConstWidgets
                    ? const Text(
                        'Optimized Animation',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      )
                    : Text(
                        'Optimized Animation',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCodeExample(String title, String code, String description, Color color) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: color,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              code,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                height: 1.4,
              ),
            ),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.info_outline, size: 14, color: Colors.grey[600]),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[700],
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// BAGIAN 6: REAL-WORLD EXAMPLES
// ============================================================================

// ============================================================================
// DEMO 34: Loading Animations
// ============================================================================
class LoadingAnimationDemo extends StatefulWidget {
  @override
  _LoadingAnimationDemoState createState() => _LoadingAnimationDemoState();
}

class _LoadingAnimationDemoState extends State<LoadingAnimationDemo>
    with TickerProviderStateMixin {
  late AnimationController _spinnerController;
  late AnimationController _pulseController;
  late AnimationController _dotsController;
  
  @override
  void initState() {
    super.initState();
    
    _spinnerController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    )..repeat();
    
    _pulseController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);
    
    _dotsController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _spinnerController.dispose();
    _pulseController.dispose();
    _dotsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Loading Animations'),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.indigo[50]!, Colors.purple[50]!],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.hourglass_empty, color: Colors.indigo, size: 24),
                        SizedBox(width: 8),
                        Text(
                          'Custom Loading Indicators',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text(
                      '🔄 Professional loading states:\n'
                      '• Rotating spinner with gradient\n'
                      '• Pulsing circle animation\n'
                      '• Bouncing dots sequence\n'
                      '• Skeleton shimmer effect',
                      style: TextStyle(fontSize: 13, height: 1.5),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 32),
              
              // Loading 1: Circular Spinner
              _buildLoadingSection(
                'Circular Spinner',
                Colors.blue,
                AnimatedBuilder(
                  animation: _spinnerController,
                  builder: (context, child) {
                    return Transform.rotate(
                      angle: _spinnerController.value * 2 * 3.14159,
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: SweepGradient(
                            colors: [
                              Colors.blue,
                              Colors.blue.withOpacity(0.1),
                            ],
                            stops: [0.7, 1.0],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              
              SizedBox(height: 24),
              
              // Loading 2: Pulsing Circle
              _buildLoadingSection(
                'Pulsing Circle',
                Colors.green,
                AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        // Outer pulse
                        Transform.scale(
                          scale: 1.0 + (_pulseController.value * 0.5),
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.green.withOpacity(
                                0.3 * (1 - _pulseController.value),
                              ),
                            ),
                          ),
                        ),
                        // Inner circle
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                Colors.green[300]!,
                                Colors.green[600]!,
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.green.withOpacity(0.5),
                                blurRadius: 15,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              
              SizedBox(height: 24),
              
              // Loading 3: Bouncing Dots
              _buildLoadingSection(
                'Bouncing Dots',
                Colors.purple,
                AnimatedBuilder(
                  animation: _dotsController,
                  builder: (context, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (index) {
                        final delay = index * 0.2;
                        final value = (_dotsController.value - delay) % 1.0;
                        final bounce = value < 0.5
                            ? Curves.easeOut.transform(value * 2)
                            : Curves.easeIn.transform((1 - value) * 2);
                        
                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6),
                          child: Transform.translate(
                            offset: Offset(0, -20 * bounce),
                            child: Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.purple,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.purple.withOpacity(0.5),
                                    blurRadius: 8,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  },
                ),
              ),
              
              SizedBox(height: 24),
              
              // Loading 4: Skeleton Shimmer
              _buildLoadingSection(
                'Skeleton Shimmer',
                Colors.orange,
                AnimatedBuilder(
                  animation: _spinnerController,
                  builder: (context, child) {
                    return Container(
                      width: double.infinity,
                      child: Column(
                        children: [
                          _buildShimmerBox(200, 16),
                          SizedBox(height: 8),
                          _buildShimmerBox(double.infinity, 12),
                          SizedBox(height: 6),
                          _buildShimmerBox(double.infinity, 12),
                          SizedBox(height: 6),
                          _buildShimmerBox(150, 12),
                        ],
                      ),
                    );
                  },
                ),
              ),
              
              SizedBox(height: 32),
              
              // Usage example
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.code, color: Colors.indigo, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Usage Example:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'FutureBuilder(\n'
                        '  future: fetchData(),\n'
                        '  builder: (context, snapshot) {\n'
                        '    if (snapshot.connectionState == \n'
                        '        ConnectionState.waiting) {\n'
                        '      return CustomLoadingSpinner();\n'
                        '    }\n'
                        '    return DataWidget(snapshot.data);\n'
                        '  },\n'
                        ')',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 11,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingSection(String title, Color color, Widget animation) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: color,
            ),
          ),
          SizedBox(height: 20),
          Container(
            height: 80,
            child: Center(child: animation),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerBox(double width, double height) {
    final shimmerGradient = LinearGradient(
      colors: [
        Colors.grey[300]!,
        Colors.grey[100]!,
        Colors.grey[300]!,
      ],
      stops: [
        0.0,
        _spinnerController.value,
        1.0,
      ],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: shimmerGradient,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}

// ============================================================================
// DEMO 35: Onboarding Animation
// ============================================================================
class OnboardingAnimationDemo extends StatefulWidget {
  @override
  _OnboardingAnimationDemoState createState() => _OnboardingAnimationDemoState();
}

class _OnboardingAnimationDemoState extends State<OnboardingAnimationDemo>
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _animationController;
  int _currentPage = 0;
  
  final List<Map<String, dynamic>> _pages = [
    {
      'icon': Icons.rocket_launch,
      'title': 'Welcome to Flutter',
      'description': 'Build beautiful, natively compiled applications for mobile, web, and desktop from a single codebase.',
      'color': Colors.blue,
    },
    {
      'icon': Icons.speed,
      'title': 'Fast Development',
      'description': 'Hot reload helps you quickly and easily experiment, build UIs, add features, and fix bugs.',
      'color': Colors.green,
    },
    {
      'icon': Icons.phone_android,
      'title': 'Expressive UI',
      'description': 'Quickly ship features with a focus on native end-user experiences for both iOS and Android.',
      'color': Colors.purple,
    },
    {
      'icon': Icons.check_circle,
      'title': 'Ready to Start!',
      'description': 'Join millions of developers building apps with Flutter. Let\'s create something amazing!',
      'color': Colors.orange,
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
    
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page?.round() ?? 0;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.animateToPage(
        _currentPage + 1,
        duration: Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.animateToPage(
        _currentPage - 1,
        duration: Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pages[_currentPage]['color'].withOpacity(0.1),
      appBar: AppBar(
        title: Text('Onboarding Animation'),
        backgroundColor: _pages[_currentPage]['color'],
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _pages.length,
              itemBuilder: (context, index) {
                return _buildPage(_pages[index], index);
              },
            ),
          ),
          
          // Page indicators
          Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => _buildIndicator(index),
              ),
            ),
          ),
          
          // Navigation buttons
          Padding(
            padding: EdgeInsets.all(24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Back button
                AnimatedOpacity(
                  opacity: _currentPage > 0 ? 1.0 : 0.0,
                  duration: Duration(milliseconds: 200),
                  child: TextButton.icon(
                    onPressed: _currentPage > 0 ? _previousPage : null,
                    icon: Icon(Icons.arrow_back),
                    label: Text('Back'),
                    style: TextButton.styleFrom(
                      foregroundColor: _pages[_currentPage]['color'],
                    ),
                  ),
                ),
                
                // Next/Finish button
                ElevatedButton.icon(
                  onPressed: _nextPage,
                  icon: Icon(
                    _currentPage == _pages.length - 1
                        ? Icons.check
                        : Icons.arrow_forward,
                  ),
                  label: Text(
                    _currentPage == _pages.length - 1 ? 'Get Started' : 'Next',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _pages[_currentPage]['color'],
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(Map<String, dynamic> page, int index) {
    return AnimatedBuilder(
      animation: _pageController,
      builder: (context, child) {
        double value = 1.0;
        if (_pageController.position.haveDimensions) {
          value = (_pageController.page ?? 0) - index;
          value = (1 - (value.abs() * 0.3)).clamp(0.0, 1.0);
        }
        
        return Opacity(
          opacity: value,
          child: Transform.scale(
            scale: value,
            child: child,
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    page['color'].withOpacity(0.3),
                    page['color'].withOpacity(0.1),
                  ],
                ),
              ),
              child: Icon(
                page['icon'],
                size: 80,
                color: page['color'],
              ),
            ),
            SizedBox(height: 50),
            Text(
              page['title'],
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: page['color'],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Text(
              page['description'],
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicator(int index) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      margin: EdgeInsets.symmetric(horizontal: 4),
      width: _currentPage == index ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: _currentPage == index
            ? _pages[_currentPage]['color']
            : Colors.grey[300],
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

// ============================================================================
// DEMO 36: FAB Menu Animation
// ============================================================================
class FABMenuDemo extends StatefulWidget {
  @override
  _FABMenuDemoState createState() => _FABMenuDemoState();
}

class _FABMenuDemoState extends State<FABMenuDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _expandAnimation;
  late Animation<double> _rotationAnimation;
  bool _isExpanded = false;

  final List<Map<String, dynamic>> _menuItems = [
    {'icon': Icons.photo_camera, 'label': 'Camera', 'color': Colors.blue},
    {'icon': Icons.photo_library, 'label': 'Gallery', 'color': Colors.green},
    {'icon': Icons.videocam, 'label': 'Video', 'color': Colors.purple},
    {'icon': Icons.attach_file, 'label': 'File', 'color': Colors.orange},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );

    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _rotationAnimation = Tween<double>(begin: 0.0, end: 0.75).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('FAB Menu Animation'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Stack(
        children: [
          // Content
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.purple[50]!, Colors.blue[50]!],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.menu, color: Colors.deepPurple, size: 24),
                            SizedBox(width: 8),
                            Text(
                              'Expandable FAB Menu',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Text(
                          '⭐ Floating Action Button Features:\n'
                          '• Smooth expand/collapse animation\n'
                          '• Staggered menu items entrance\n'
                          '• Rotating main button icon\n'
                          '• Backdrop overlay with tap to close',
                          style: TextStyle(fontSize: 13, height: 1.5),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32),
                  Text(
                    'Tap the floating button in the bottom-right corner to see the expandable menu!',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 24),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.code, color: Colors.deepPurple, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Implementation Tips:',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Text(
                          '• Use Stack to position menu items\n'
                          '• AnimationController for expand/collapse\n'
                          '• Interval for staggered animations\n'
                          '• Transform.scale for item entrance\n'
                          '• RotationTransition for main button',
                          style: TextStyle(fontSize: 13, height: 1.6),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 200), // Space for FAB menu
                ],
              ),
            ),
          ),
          
          // Backdrop overlay
          if (_isExpanded)
            GestureDetector(
              onTap: _toggleMenu,
              child: AnimatedOpacity(
                opacity: _isExpanded ? 1.0 : 0.0,
                duration: Duration(milliseconds: 300),
                child: Container(
                  color: Colors.black54,
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Menu items
          ..._menuItems.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return _buildMenuItem(
              icon: item['icon'],
              label: item['label'],
              color: item['color'],
              index: index,
            );
          }).toList(),
          
          SizedBox(height: 16),
          
          // Main FAB
          FloatingActionButton(
            onPressed: _toggleMenu,
            backgroundColor: Colors.deepPurple,
            child: RotationTransition(
              turns: _rotationAnimation,
              child: Icon(
                _isExpanded ? Icons.close : Icons.add,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required Color color,
    required int index,
  }) {
    // Staggered animation: each item starts slightly later
    final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(
          index * 0.1,
          0.5 + (index * 0.1),
          curve: Curves.easeOut,
        ),
      ),
    );

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Transform.scale(
          scale: animation.value,
          child: Transform.translate(
            offset: Offset(0, (1 - animation.value) * 20),
            child: Opacity(
              opacity: animation.value,
              child: child,
            ),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Label
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
            SizedBox(width: 12),
            
            // Icon button
            FloatingActionButton(
              mini: true,
              heroTag: label,
              backgroundColor: color,
              onPressed: () {
                // Handle menu item tap
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$label tapped!'),
                    duration: Duration(seconds: 1),
                  ),
                );
                _toggleMenu();
              },
              child: Icon(icon, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 37: Animated Bottom Sheet
// ============================================================================
class BottomSheetDemo extends StatelessWidget {
  void _showAnimatedBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AnimatedBottomSheetContent(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Animated Bottom Sheet'),
        backgroundColor: Colors.cyan,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.cyan[50]!, Colors.blue[50]!],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.swipe_up, color: Colors.cyan, size: 24),
                        SizedBox(width: 8),
                        Text(
                          'Animated Modal Bottom Sheet',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text(
                      '📋 Features:\n'
                      '• Smooth slide-up animation\n'
                      '• Draggable handle\n'
                      '• Rounded top corners\n'
                      '• Custom content with animations\n'
                      '• Backdrop blur effect',
                      style: TextStyle(fontSize: 13, height: 1.5),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32),
              
              // Example buttons
              _buildExampleCard(
                context,
                icon: Icons.shopping_cart,
                title: 'Shopping Cart',
                description: 'View items in your cart',
                color: Colors.blue,
                onTap: () => _showAnimatedBottomSheet(context),
              ),
              
              SizedBox(height: 16),
              
              _buildExampleCard(
                context,
                icon: Icons.filter_list,
                title: 'Filter Options',
                description: 'Apply filters to your search',
                color: Colors.green,
                onTap: () => _showAnimatedBottomSheet(context),
              ),
              
              SizedBox(height: 16),
              
              _buildExampleCard(
                context,
                icon: Icons.share,
                title: 'Share Content',
                description: 'Share with your friends',
                color: Colors.purple,
                onTap: () => _showAnimatedBottomSheet(context),
              ),
              
              SizedBox(height: 32),
              
              // Usage example
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.code, color: Colors.cyan, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Code Example:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'showModalBottomSheet(\n'
                        '  context: context,\n'
                        '  isScrollControlled: true,\n'
                        '  backgroundColor: Colors.transparent,\n'
                        '  builder: (context) {\n'
                        '    return CustomBottomSheet();\n'
                        '  },\n'
                        ')',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 11,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExampleCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_upward, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

class AnimatedBottomSheetContent extends StatefulWidget {
  @override
  _AnimatedBottomSheetContentState createState() => _AnimatedBottomSheetContentState();
}

class _AnimatedBottomSheetContentState extends State<AnimatedBottomSheetContent>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 400),
      vsync: this,
    );
    
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 100 * (1 - _animation.value)),
          child: Opacity(
            opacity: _animation.value,
            child: child,
          ),
        );
      },
      child: Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            // Draggable handle
            Container(
              margin: EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            
            SizedBox(height: 24),
            
            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.cyan, Colors.blue],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.shopping_bag, color: Colors.white, size: 24),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Shopping Cart',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '3 items',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 16),
            Divider(),
            
            // Content
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: 3,
                itemBuilder: (context, index) {
                  return TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: Duration(milliseconds: 400 + (index * 100)),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return Transform.translate(
                        offset: Offset(50 * (1 - value), 0),
                        child: Opacity(
                          opacity: value,
                          child: child,
                        ),
                      );
                    },
                    child: Card(
                      margin: EdgeInsets.only(bottom: 12),
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.primaries[index * 3],
                                    Colors.primaries[index * 3].withOpacity(0.6),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.shopping_bag,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Product ${index + 1}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    '\$${(index + 1) * 29}.99',
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.remove_circle_outline),
                              color: Colors.red,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // Footer
            Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '\$179.97',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Checkout completed!')),
                        );
                      },
                      child: Text(
                        'Checkout',
                        style: TextStyle(fontSize: 18),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyan,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 38: Card Flip Animation
// ============================================================================
class CardFlipDemo extends StatefulWidget {
  @override
  _CardFlipDemoState createState() => _CardFlipDemoState();
}

class _CardFlipDemoState extends State<CardFlipDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _showFront = true;

  final List<Map<String, dynamic>> _cards = [
    {
      'frontIcon': Icons.credit_card,
      'frontTitle': 'Credit Card',
      'frontColor': Colors.blue,
      'backInfo': 'Card Number:\n**** **** **** 1234\n\nExpiry: 12/26\nCVV: ***',
      'backColor': Colors.blueGrey,
    },
    {
      'frontIcon': Icons.account_balance,
      'frontTitle': 'Bank Account',
      'frontColor': Colors.green,
      'backInfo': 'Account Number:\n1234567890\n\nIFSC: ABCD0123456\nBranch: Main',
      'backColor': Colors.teal,
    },
    {
      'frontIcon': Icons.local_offer,
      'frontTitle': 'Gift Card',
      'frontColor': Colors.purple,
      'backInfo': 'Code: GIFT2026\n\nBalance: \$100\n\nValid until: 12/31/26',
      'backColor': Colors.deepPurple,
    },
  ];
  
  int _selectedCard = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flipCard() {
    if (_showFront) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    setState(() {
      _showFront = !_showFront;
    });
  }

  void _changeCard(int index) {
    setState(() {
      _selectedCard = index;
      _showFront = true;
      _controller.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    final card = _cards[_selectedCard];
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Card Flip Animation'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.purple[50]!, Colors.pink[50]!],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.flip, color: Colors.deepPurple, size: 24),
                        SizedBox(width: 8),
                        Text(
                          '3D Card Flip Animation',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text(
                      '🎴 Features:\n'
                      '• 3D perspective transformation\n'
                      '• Smooth front-to-back flip\n'
                      '• Matrix4 rotateY animation\n'
                      '• Tap to flip card\n'
                      '• Multiple card selection',
                      style: TextStyle(fontSize: 13, height: 1.5),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 40),
              
              // Animated card
              GestureDetector(
                onTap: _flipCard,
                child: AnimatedBuilder(
                  animation: _animation,
                  builder: (context, child) {
                    final angle = _animation.value * 3.14159; // π radians
                    final transform = Matrix4.identity()
                      ..setEntry(3, 2, 0.001) // perspective
                      ..rotateY(angle);
                    
                    return Transform(
                      transform: transform,
                      alignment: Alignment.center,
                      child: angle < 1.5708 // π/2
                          ? _buildCardFront(card)
                          : Transform(
                              transform: Matrix4.identity()..rotateY(3.14159),
                              alignment: Alignment.center,
                              child: _buildCardBack(card),
                            ),
                    );
                  },
                ),
              ),
              
              SizedBox(height: 32),
              
              // Instruction
              Center(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.purple[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.touch_app, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Tap card to flip',
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ),
              
              SizedBox(height: 32),
              
              // Card selector
              Text(
                'Select Card:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  _cards.length,
                  (index) => GestureDetector(
                    onTap: () => _changeCard(index),
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _selectedCard == index
                            ? _cards[index]['frontColor'].withOpacity(0.2)
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedCard == index
                              ? _cards[index]['frontColor']
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        _cards[index]['frontIcon'],
                        size: 32,
                        color: _cards[index]['frontColor'],
                      ),
                    ),
                  ),
                ),
              ),
              
              SizedBox(height: 32),
              
              // Code example
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.code, color: Colors.deepPurple, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Matrix4 Transform:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'final transform = Matrix4.identity()\n'
                        '  ..setEntry(3, 2, 0.001)\n'
                        '  ..rotateY(angle);\n\n'
                        'Transform(\n'
                        '  transform: transform,\n'
                        '  alignment: Alignment.center,\n'
                        '  child: yourWidget,\n'
                        ')',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 11,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardFront(Map<String, dynamic> card) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            card['frontColor'],
            card['frontColor'].withOpacity(0.7),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: card['frontColor'].withOpacity(0.5),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  card['frontIcon'],
                  size: 50,
                  color: Colors.white,
                ),
                Icon(
                  Icons.contactless,
                  size: 40,
                  color: Colors.white.withOpacity(0.7),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card['frontTitle'],
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Tap to see details',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardBack(Map<String, dynamic> card) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            card['backColor'],
            card['backColor'].withOpacity(0.7),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: card['backColor'].withOpacity(0.5),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 40,
              color: Colors.black.withOpacity(0.5),
            ),
            Text(
              card['backInfo'],
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                height: 1.5,
                fontFamily: 'monospace',
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Tap to flip back',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// DEMO 39: Custom Page Transitions
// ============================================================================
class PageTransitionDemo extends StatelessWidget {
  final List<Map<String, dynamic>> _transitions = [
    {
      'name': 'Slide Transition',
      'description': 'Slide from right to left',
      'icon': Icons.arrow_forward,
      'color': Colors.blue,
      'type': 'slide',
    },
    {
      'name': 'Fade Transition',
      'description': 'Fade in/out effect',
      'icon': Icons.opacity,
      'color': Colors.green,
      'type': 'fade',
    },
    {
      'name': 'Scale Transition',
      'description': 'Scale from center',
      'icon': Icons.zoom_in,
      'color': Colors.purple,
      'type': 'scale',
    },
    {
      'name': 'Rotation Transition',
      'description': 'Rotate while entering',
      'icon': Icons.rotate_right,
      'color': Colors.orange,
      'type': 'rotation',
    },
    {
      'name': 'Slide + Fade',
      'description': 'Combined animation',
      'icon': Icons.layers,
      'color': Colors.teal,
      'type': 'slide-fade',
    },
    {
      'name': 'Custom 3D',
      'description': '3D flip transition',
      'icon': Icons.threed_rotation,
      'color': Colors.red,
      'type': '3d',
    },
  ];

  void _navigateWithTransition(BuildContext context, String type, Map<String, dynamic> transition) {
    Route route;
    
    switch (type) {
      case 'slide':
        route = _slideTransition(transition);
        break;
      case 'fade':
        route = _fadeTransition(transition);
        break;
      case 'scale':
        route = _scaleTransition(transition);
        break;
      case 'rotation':
        route = _rotationTransition(transition);
        break;
      case 'slide-fade':
        route = _slideFadeTransition(transition);
        break;
      case '3d':
        route = _3dTransition(transition);
        break;
      default:
        route = MaterialPageRoute(
          builder: (context) => TransitionDetailPage(transition: transition),
        );
    }
    
    Navigator.push(context, route);
  }

  Route _slideTransition(Map<String, dynamic> transition) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) {
        return TransitionDetailPage(transition: transition);
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;
        
        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );
        
        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
    );
  }

  Route _fadeTransition(Map<String, dynamic> transition) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) {
        return TransitionDetailPage(transition: transition);
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    );
  }

  Route _scaleTransition(Map<String, dynamic> transition) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) {
        return TransitionDetailPage(transition: transition);
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutBack,
            ),
          ),
          child: child,
        );
      },
    );
  }

  Route _rotationTransition(Map<String, dynamic> transition) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) {
        return TransitionDetailPage(transition: transition);
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return RotationTransition(
          turns: Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
          ),
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
    );
  }

  Route _slideFadeTransition(Map<String, dynamic> transition) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) {
        return TransitionDetailPage(transition: transition);
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 0.3);
        const end = Offset.zero;
        const curve = Curves.easeOut;
        
        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );
        
        return SlideTransition(
          position: animation.drive(tween),
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
    );
  }

  Route _3dTransition(Map<String, dynamic> transition) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) {
        return TransitionDetailPage(transition: transition);
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            final angle = animation.value * 3.14159 / 2; // 90 degrees
            final transform = Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle);
            
            return Transform(
              transform: transform,
              alignment: Alignment.center,
              child: child,
            );
          },
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Custom Page Transitions'),
        backgroundColor: Colors.indigo,
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo[50]!, Colors.purple[50]!],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.navigation, color: Colors.indigo, size: 24),
                    SizedBox(width: 8),
                    Text(
                      'Custom Route Transitions',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  '🎬 PageRouteBuilder Features:\n'
                  '• Custom animation timing\n'
                  '• Combined transitions\n'
                  '• transitionsBuilder callback\n'
                  '• Primary & secondary animations\n'
                  '• Full control over page entrance',
                  style: TextStyle(fontSize: 13, height: 1.5),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.9,
              ),
              itemCount: _transitions.length,
              itemBuilder: (context, index) {
                final transition = _transitions[index];
                return GestureDetector(
                  onTap: () => _navigateWithTransition(
                    context,
                    transition['type'],
                    transition,
                  ),
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            transition['color'],
                            transition['color'].withOpacity(0.7),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.3),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              transition['icon'],
                              size: 40,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 16),
                          Text(
                            transition['name'],
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 6),
                          Text(
                            transition['description'],
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 12,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class TransitionDetailPage extends StatelessWidget {
  final Map<String, dynamic> transition;

  const TransitionDetailPage({required this.transition});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: transition['color'].withOpacity(0.1),
      appBar: AppBar(
        title: Text(transition['name']),
        backgroundColor: transition['color'],
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(32),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      transition['color'],
                      transition['color'].withOpacity(0.7),
                    ],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: transition['color'].withOpacity(0.5),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: Icon(
                  transition['icon'],
                  size: 80,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 40),
              Text(
                transition['name'],
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: transition['color'],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Text(
                transition['description'],
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[700],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 40),
                    SizedBox(height: 12),
                    Text(
                      'Transition Successful!',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'This page was opened using ${transition['name']}',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 13,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back),
                label: Text('Go Back'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: transition['color'],
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// STATUS IMPLEMENTASI
// ============================================================================
/*

PROGRESS:
✅ Struktur file & daftar isi
✅ Main app & navigation
✅ Placeholder untuk 39 demo screens

BELUM DIIMPLEMENTASI (akan dibuat satu per satu):
⏳ Demo 1-10: Implicit Animations
⏳ Demo 11-18: Explicit Animations
⏳ Demo 19-24: Tween & Curves
⏳ Demo 25-28: Hero Animations
⏳ Demo 29-33: Advanced Animations
⏳ Demo 34-39: Real-World Examples

Siap untuk implementasi bertahap!

*/