import 'dart:math' as math; //calculate roation angles easier
import 'package:flutter/material.dart';
import 'screens/daily_clip_screen.dart';
import 'screens/calendar_screen.dart';

void main() async {
  //async and ensureInit because i kept crashing loading the spraypaint.
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  //declaring controllers and animations for the logo and text
  late final AnimationController _controller;
  late final AnimationController _textController;
  late final Animation<double> _riseAnimation;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _textRevealAnimation;

  @override
  void initState() {
    super.initState();
    //initializing the animation controllers and and making the animations on init
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _riseAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
      ),
    );

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _textRevealAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeOut));

    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) {
        _controller.forward().then((_) {
          if (mounted) {
            _textController.forward();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _textController.dispose();
    super.dispose();
  }
  //disposing controllers after page is closed. I believe this is good practice to prevent memory leaks?

  @override
  Widget build(BuildContext context) {
    const double logoW = 300;
    const double logoH = 150;
    const double topPad = 24;

    return Scaffold(
      backgroundColor: Colors.grey[900],
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenW = constraints.maxWidth;
          final screenH = constraints.maxHeight;

          final centerTop = (screenH - logoH) / 2;
          final endTop = topPad;
          final logoLeft = (screenW - logoW) / 2;

          return AnimatedBuilder(
            animation: Listenable.merge([_controller, _textController]),
            builder: (context, child) {
              final currentTop =
                  centerTop + (endTop - centerTop) * _riseAnimation.value;

              return Stack(
                children: [
                  // GIF background
                  Positioned.fill(
                    child: Image.asset(
                      'lib/assets/AcceleracersCompilation.gif',
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Dark overlay to grey out the GIF
                  Positioned.fill(
                    child: Container(color: Colors.black.withOpacity(0.6)),
                  ),
                  // Logo
                  Positioned(
                    top: currentTop,
                    left: logoLeft,
                    width: logoW,
                    height: logoH,
                    child: Image.asset(
                      'lib/assets/Acceleracers.png',
                      fit: BoxFit.contain,
                    ),
                  ),

                  // "daily" text over the logo
                  Positioned(
                    top: currentTop,
                    left: logoLeft,
                    width: logoW,
                    height: logoH,
                    child: Center(
                      child: Transform.rotate(
                        angle: -math.pi / 6,
                        child: ClipRect(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            widthFactor: _textRevealAnimation.value,
                            child: const Text(
                              'daily',
                              style: TextStyle(
                                fontFamily: 'Adrip',
                                fontSize: 64,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Buttons fade in after the logo animation
                  Align(
                    alignment: Alignment.center,
                    child: Opacity(
                      opacity: _fadeAnimation.value,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const DailyClipScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(
                                255,
                                16,
                                66,
                                132,
                              ),
                              foregroundColor: Colors.white,
                              minimumSize: const Size(200, 50),
                            ),
                            child: const Text('Daily Clip'),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const CalendarScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey[700],
                              foregroundColor: Colors.white,
                              minimumSize: const Size(200, 50),
                            ),
                            child: const Text('Browse All Clips'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
