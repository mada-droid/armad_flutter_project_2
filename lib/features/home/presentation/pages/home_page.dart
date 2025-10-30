import 'package:flutter/material.dart';
import '../../../../core/widgets/glass_button.dart';
import '../../../../core/widgets/wipe_clipper.dart';
import '../widgets/exterior_view.dart';
import '../widgets/interior_view.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  bool _showInterior = false;
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _imagesPreloaded = false;

  // Replace with your actual image URLs or use Image.asset for local images
  final String exteriorImageUrl = 'https://via.placeholder.com/800x600/87CEEB/FFFFFF?text=Exterior';
  final String interiorImageUrl = 'https://via.placeholder.com/800x600/F5DEB3/FFFFFF?text=Interior';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
    );

    // Preload images to avoid lag
    _preloadImages();
  }

  Future<void> _preloadImages() async {
    await Future.wait([
      precacheImage(NetworkImage(exteriorImageUrl), context),
      precacheImage(NetworkImage(interiorImageUrl), context),
    ]);
    setState(() {
      _imagesPreloaded = true;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleView(bool isIndoor) {
    if (!_imagesPreloaded) return; // Don't allow transition until images are loaded
    
    setState(() {
      _showInterior = isIndoor;
    });
    if (isIndoor) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_imagesPreloaded) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              const Text('Loading...'),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          // Background Images with Wipe Transition
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Stack(
                children: [
                  // Exterior Image - Always rendered
                  Positioned.fill(
                    child: Image.network(
                      exteriorImageUrl,
                      fit: BoxFit.contain,
                      // Cached after preload, no loading widget needed
                    ),
                  ),
                  // Interior Image with Wipe Effect
                  ClipRect(
                    clipper: WipeClipper(_animation.value),
                    child: Image.network(
                      interiorImageUrl,
                      fit: BoxFit.contain,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                ],
              );
            },
          ),
          // Overlay Content
          SafeArea(
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return _showInterior
                    ? InteriorView(onBack: () => _toggleView(false))
                    : ExteriorView(onIndoorSelected: () => _toggleView(true));
              },
            ),
          ),
        ],
      ),
    );
  }
}