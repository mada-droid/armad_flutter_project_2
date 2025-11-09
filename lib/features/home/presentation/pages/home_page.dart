import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/widgets/glass_button.dart';
import '../../../../core/widgets/wipe_clipper.dart';
import '../widgets/exterior_view.dart';
import '../widgets/interior_view.dart';
import '../widgets/exterior_outdoor_overlay.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

enum HomeViewMode { exterior, interior, outdoor }

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  HomeViewMode _viewMode = HomeViewMode.exterior;
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _imagesPreCached = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000), // Reduced to 1s for snappier feel
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutQuart, // Smoother curve
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_imagesPreCached) {
      _precacheImages();
    }
  }

  /// Pre-cache images for instant transitions (PERFORMANCE CRITICAL)
  Future<void> _precacheImages() async {
    try {
      await Future.wait([
        precacheImage(const AssetImage('assets/images/exterior.png'), context),
        precacheImage(const AssetImage('assets/images/Interior.png'), context),
        precacheImage(const AssetImage('assets/images/ARMAD_Logo.png'), context),
      ]);
      if (mounted) {
        setState(() {
          _imagesPreCached = true;
        });
      }
    } catch (e) {
      debugPrint('Error pre-caching images: $e');
      if (mounted) {
        setState(() {
          _imagesPreCached = true; // Continue anyway
        });
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _setViewMode(HomeViewMode mode) {
    if (_viewMode == mode) return; // Prevent redundant changes

    // Haptic feedback for better UX
    HapticFeedback.lightImpact();

    setState(() {
      _viewMode = mode;
    });

    // Handle interior wipe animation
    if (mode == HomeViewMode.interior) {
      _controller.forward();
    } else if (_viewMode == HomeViewMode.exterior) {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show loading indicator while images are pre-caching
    if (!_imagesPreCached) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      body: RepaintBoundary( // Isolate expensive repaints
        child: Stack(
          children: [
            // Base background gradient (always visible)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: _viewMode == HomeViewMode.interior
                        ? [
                            const Color(0xFFF5DEB3), // Wheat for interior
                            const Color(0xFFDEB887),
                          ]
                        : [
                            const Color(0xFF87CEEB), // Sky blue for exterior/outdoor
                            const Color(0xFFB0E0E6),
                          ],
                  ),
                ),
              ),
            ),
            // Background Images with Wipe Transition (overlaid on gradient)
            RepaintBoundary(
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return Stack(
                    children: [
                      // Exterior Background Image
                      Positioned.fill(
                        child: Opacity(
                          opacity: 0.7, // Semi-transparent to show gradient underneath
                          child: Image.asset(
                            'assets/images/exterior.png',
                            fit: BoxFit.contain,
                            alignment: Alignment.center,
                            errorBuilder: (context, error, stackTrace) {
                              debugPrint('Error loading exterior image: $error');
                              return const SizedBox.shrink(); // Hide if image fails to load
                            },
                          ),
                        ),
                      ),
                      // Interior Background with Wipe Effect
                      ClipRect(
                        clipper: WipeClipper(_animation.value),
                        child: Opacity(
                          opacity: 0.7, // Semi-transparent
                          child: Image.asset(
                            'assets/images/Interior.png',
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.contain,
                            alignment: Alignment.center,
                            errorBuilder: (context, error, stackTrace) {
                              debugPrint('Error loading interior image: $error');
                              return const SizedBox.shrink(); // Hide if image fails to load
                            },
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            // Overlay Content
            SafeArea(
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  switch (_viewMode) {
                    case HomeViewMode.interior:
                      return InteriorView(
                        onBack: () => _setViewMode(HomeViewMode.exterior),
                      );
                    case HomeViewMode.outdoor:
                      return ExteriorOutdoorOverlay(
                        onBack: () => _setViewMode(HomeViewMode.exterior),
                      );
                    case HomeViewMode.exterior:
                    default:
                      return ExteriorView(
                        onIndoorSelected: () => _setViewMode(HomeViewMode.interior),
                        onOutdoorSelected: () => _setViewMode(HomeViewMode.outdoor),
                      );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}