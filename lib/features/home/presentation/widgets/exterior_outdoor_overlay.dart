import 'package:flutter/material.dart';
import 'dart:ui';
import '../../../../core/widgets/glass_button.dart';
import '../../../../app/routes.dart';

/// Outdoor services overlay that appears on the homepage when "Outdoors" is clicked
/// Shows outdoor service options with rising star animation effect
class ExteriorOutdoorOverlay extends StatefulWidget {
  final VoidCallback onBack;

  const ExteriorOutdoorOverlay({Key? key, required this.onBack}) : super(key: key);

  @override
  State<ExteriorOutdoorOverlay> createState() => _ExteriorOutdoorOverlayState();
}

class _ExteriorOutdoorOverlayState extends State<ExteriorOutdoorOverlay>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _scaleAnimations;
  late List<Animation<double>> _opacityAnimations;
  late List<Animation<Offset>> _slideAnimations;

  final List<Map<String, dynamic>> outdoorServices = [
    {'name': 'Landscaping', 'icon': Icons.yard_outlined, 'color': const Color(0xFF4CAF50)},
    {'name': 'Roofing', 'icon': Icons.roofing_outlined, 'color': const Color(0xFF795548)},
    {'name': 'Fencing', 'icon': Icons.fence_outlined, 'color': const Color(0xFF607D8B)},
    {'name': 'Driveway', 'icon': Icons.garage_outlined, 'color': const Color(0xFF9E9E9E)},
    {'name': 'Pool Service', 'icon': Icons.pool_outlined, 'color': const Color(0xFF03A9F4)},
    {'name': 'Exterior Painting', 'icon': Icons.brush_outlined, 'color': const Color(0xFFFF5722)},
    {'name': 'Gutter Cleaning', 'icon': Icons.water_drop_outlined, 'color': const Color(0xFF00BCD4)},
    {'name': 'Deck/Patio', 'icon': Icons.deck_outlined, 'color': const Color(0xFF8D6E63)},
  ];

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      outdoorServices.length,
      (index) => AnimationController(
        duration: Duration(milliseconds: 300 + (index * 100)), // Staggered animation
        vsync: this,
      ),
    );

    _scaleAnimations = _controllers
        .map((controller) => Tween<double>(begin: 0.0, end: 1.0).animate(
              CurvedAnimation(parent: controller, curve: Curves.easeOutBack),
            ))
        .toList();

    _opacityAnimations = _controllers
        .map((controller) => Tween<double>(begin: 0.0, end: 1.0).animate(
              CurvedAnimation(parent: controller, curve: Curves.easeIn),
            ))
        .toList();

    _slideAnimations = _controllers
        .map((controller) => Tween<Offset>(
              begin: const Offset(0, 0.5),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
            ))
        .toList();

    // Start animations with delay (rising star effect)
    Future.delayed(const Duration(milliseconds: 200), () {
      for (var i = 0; i < _controllers.length; i++) {
        Future.delayed(Duration(milliseconds: i * 80), () {
          if (mounted) {
            _controllers[i].forward();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Back Button (Top Left) - Small circular glassy style
        Positioned(
          top: 20,
          left: 20,
          child: _CircularGlassButton(
            icon: Icons.arrow_back,
            onTap: widget.onBack,
          ),
        ),

        // Post an Issue Button (Top Right) - Small circular glassy style
        Positioned(
          top: 20,
          right: 20,
          child: _CircularGlassButton(
            icon: Icons.add_circle_outline,
            onTap: () => Navigator.pushNamed(context, Routes.postJob),
            isPrimary: true,
          ),
        ),

        // Title
        Positioned(
          top: 100,
          left: 0,
          right: 0,
          child: Center(
            child: Column(
              children: [
                const Text(
                  'Outdoor Services',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        blurRadius: 10.0,
                        color: Colors.black45,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Select a service to get started',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.9),
                    shadows: const [
                      Shadow(
                        blurRadius: 8.0,
                        color: Colors.black45,
                        offset: Offset(1, 1),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Service Options Grid with Rising Star Animation
        Positioned(
          top: 200,
          left: 20,
          right: 20,
          bottom: 100,
          child: GridView.builder(
            padding: const EdgeInsets.all(0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.2,
            ),
            itemCount: outdoorServices.length,
            itemBuilder: (context, index) {
              final service = outdoorServices[index];
              return AnimatedBuilder(
                animation: _controllers[index],
                builder: (context, child) {
                  return SlideTransition(
                    position: _slideAnimations[index],
                    child: FadeTransition(
                      opacity: _opacityAnimations[index],
                      child: ScaleTransition(
                        scale: _scaleAnimations[index],
                        child: _OutdoorServiceButton(
                          name: service['name'] as String,
                          icon: service['icon'] as IconData,
                          color: service['color'] as Color,
                          onTap: () => _onServiceTap(context, service['name'] as String),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),

        // View All Services Button (Bottom)
        Positioned(
          bottom: 30,
          left: 20,
          right: 20,
          child: GlassButton(
            text: 'View All Outdoor Services',
            onPressed: () {
              Navigator.pushNamed(
                context,
                Routes.browseServices,
                arguments: {'isIndoor': false},
              );
            },
            isPrimary: true,
            icon: Icons.grid_view_outlined,
          ),
        ),
      ],
    );
  }

  void _onServiceTap(BuildContext context, String service) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$service service selected'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
    // TODO: Navigate to service-specific page or post job with pre-filled category
  }
}

/// Circular glass button with icon only (small style)
class _CircularGlassButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isPrimary;

  const _CircularGlassButton({
    required this.icon,
    required this.onTap,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isPrimary
                    ? [
                        const Color(0xFF4CAF50).withOpacity(0.5),
                        const Color(0xFF388E3C).withOpacity(0.3),
                      ]
                    : [
                        Colors.white.withOpacity(0.3),
                        Colors.white.withOpacity(0.1),
                      ],
              ),
              border: Border.all(
                color: Colors.white.withOpacity(0.4),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 24,
              shadows: const [
                Shadow(
                  blurRadius: 4.0,
                  color: Colors.black26,
                  offset: Offset(1, 1),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Outdoor service button with glassy circular style
class _OutdoorServiceButton extends StatelessWidget {
  final String name;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _OutdoorServiceButton({
    required this.name,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Circular Glass Button
          ClipOval(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      color.withOpacity(0.4),
                      color.withOpacity(0.2),
                    ],
                  ),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.4),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 36,
                  shadows: const [
                    Shadow(
                      blurRadius: 4.0,
                      color: Colors.black26,
                      offset: Offset(1, 1),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Label with background
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Text(
              name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                shadows: [
                  Shadow(
                    blurRadius: 4.0,
                    color: Colors.black26,
                    offset: Offset(1, 1),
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
