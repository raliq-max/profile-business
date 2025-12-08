import 'dart:html' as html;

import 'package:flutter/material.dart';
import 'package:raviportfolio/responsive_widget.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  List<Widget> navButtons() => [
        OutlinedButton(
          onPressed: () {
            html.window.open("https://about.me/", "Vebora.ID");
          },
          child: Text('About Us'),
        ),
        OutlinedButton(
          onPressed: () {
            html.window.open(
              "https://www.instagram.com/vebora.id?igsh=MXBmNzI2anZxbTlpdA==",
              "Vebora",
            );
          },
          child: Text('Work'),
        ),
        OutlinedButton(
          onPressed: () {
            html.window.open(
              "https://wa.me/qr/PB3RQWZRLSD6F1",
              "Vebora",
            );
          },
          child: Text('Contact'),
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: ResponsiveWidget.isSmallScreen(context)
          ? AppBar(elevation: 0.0, backgroundColor: Colors.transparent)
          : null,
      drawer: ResponsiveWidget.isSmallScreen(context)
          ? Drawer(
              elevation: 10,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: navButtons(),
              ),
            )
          : null,
      body: HeroSection(navButtons: navButtons()),
    );
  }
}

// Hero Section with animated background
class HeroSection extends StatefulWidget {
  final List<Widget> navButtons;

  const HeroSection({Key? key, required this.navButtons}) : super(key: key);

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 30),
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
    final isSmallScreen = ResponsiveWidget.isSmallScreen(context);
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight,
      width: double.infinity,
      color: Colors.transparent,
      child: Stack(
        children: [
          // Content
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isSmallScreen ? 20 : 80,
              vertical: isSmallScreen ? 40 : 60,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'web/assets/logo.png',
                          height: 50,
                          width: 50,
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Vebora.ID',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    if (!isSmallScreen)
                      Row(
                        children: widget.navButtons
                            .map((btn) => Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  child: btn,
                                ))
                            .toList(),
                      ),
                  ],
                ),
                // Main content - centered
                Expanded(
                  child: Center(
                    child: isSmallScreen
                        ? SingleChildScrollView(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(height: 20),
                                Text(
                                  'BUILDING MODERN\nWEBSITES FOR GROWING\nBUSINESSES',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize:
                                        MediaQuery.of(context).size.width < 360
                                            ? 28
                                            : 32,
                                    fontWeight: FontWeight.bold,
                                    height: 1.2,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 40),
                                SizedBox(
                                  height: 250,
                                  width:
                                      MediaQuery.of(context).size.width * 0.8,
                                  child: AnimatedImageWithSkew(),
                                ),
                                SizedBox(height: 20),
                              ],
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 1,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'BUILDING MODERN\nWEBSITES FOR GROWING\nBUSINESSES',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize:
                                            MediaQuery.of(context).size.width >
                                                    1200
                                                ? 64
                                                : 56,
                                        fontWeight: FontWeight.bold,
                                        height: 1.15,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 60),
                              Expanded(
                                flex: 1,
                                child: AnimatedImageWithSkew(),
                              ),
                            ],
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
}

// Animated image with triangular skew effect (like Squarespace)
class AnimatedImageWithSkew extends StatefulWidget {
  @override
  State<AnimatedImageWithSkew> createState() => _AnimatedImageWithSkewState();
}

class _AnimatedImageWithSkewState extends State<AnimatedImageWithSkew>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..forward();

    _slideAnimation = Tween<double>(begin: 100, end: 0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _opacityAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _rotateAnimation = Tween<double>(begin: -0.15, end: 0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = ResponsiveWidget.isSmallScreen(context);
    final imageHeight = isSmallScreen ? 250.0 : 400.0;
    final imageWidth = isSmallScreen ? 280.0 : 350.0;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateZ(_rotateAnimation.value)
            ..translate(_slideAnimation.value, 0),
          child: Opacity(
            opacity: _opacityAnimation.value,
            child: Container(
              height: imageHeight,
              width: imageWidth,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: isSmallScreen ? 20 : 30,
                    offset:
                        Offset(isSmallScreen ? 5 : 10, isSmallScreen ? 5 : 10),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Main image with skew
                  Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateY(0.2),
                    child: Image.asset(
                      'web/assets/urbancore.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[700],
                          child: Center(
                            child: Icon(
                              Icons.image,
                              color: Colors.grey[600],
                              size: 80,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // Triangle overlay for Squarespace-like effect
                  Positioned(
                    top: 0,
                    right: 0,
                    child: ClipPath(
                      clipper: TriangleClipper(),
                      child: Container(
                        width: 150,
                        height: 150,
                        color: Colors.white.withOpacity(0.05),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// Custom triangle clipper for Squarespace effect
class TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
