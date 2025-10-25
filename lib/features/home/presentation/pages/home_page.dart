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
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleView(bool isIndoor) {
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
    return Scaffold(
      body: Stack(
        children: [
          // Background Images with Wipe Transition
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Stack(
                children: [
                  // Exterior Image
                Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/exterior.png'),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                  // Interior Image with Wipe Effect
                ClipRect(
                  clipper: WipeClipper(_animation.value),
                  child: Container(
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/interior.png'),
                        fit: BoxFit.contain,
                      ),
                    ),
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