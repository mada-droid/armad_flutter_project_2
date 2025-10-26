// FILE: lib/features/home/presentation/widgets/interior_view.dart (REDESIGNED)
import 'package:flutter/material.dart';
import 'dart:ui';
import '../../../../core/widgets/glass_button.dart';

class InteriorView extends StatelessWidget {
  final VoidCallback onBack;

  const InteriorView({Key? key, required this.onBack}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        // Back Button (Top Left)
        Positioned(
          top: 20,
          left: 20,
          child: GlassButton(
            text: 'Back',
            onPressed: onBack,
            isSmall: true,
            icon: Icons.arrow_back,
            isFullWidth: false,
          ),
        ),

        // CIRCULAR ICON BUTTONS OVERLAY
        // Kitchen Area - Refrigerator (Left Side)
        Positioned(
          left: screenWidth * 0.12,
          top: screenHeight * 0.48,
          child: _CircularServiceButton(
            icon: Icons.kitchen_outlined,
            label: 'Fridge',
            onTap: () => _onServiceTap(context, 'Refrigerator'),
          ),
        ),

        // Stove/Oven (Kitchen - Left)
        Positioned(
          left: screenWidth * 0.06,
          top: screenHeight * 0.56,
          child: _CircularServiceButton(
            icon: Icons.local_fire_department_outlined,
            label: 'Stove',
            onTap: () => _onServiceTap(context, 'Stove'),
          ),
        ),

        // Washing Machine (Kitchen - Left Bottom)
        Positioned(
          left: screenWidth * 0.08,
          top: screenHeight * 0.64,
          child: _CircularServiceButton(
            icon: Icons.local_laundry_service_outlined,
            label: 'Washer',
            onTap: () => _onServiceTap(context, 'Washing Machine'),
          ),
        ),

        // Kitchen Hood/Ventilation (Top Kitchen)
        Positioned(
          left: screenWidth * 0.18,
          top: screenHeight * 0.42,
          child: _CircularServiceButton(
            icon: Icons.air_outlined,
            label: 'Hood',
            onTap: () => _onServiceTap(context, 'Ventilation'),
          ),
        ),

        // Bathtub/Plumbing (Center)
        Positioned(
          left: screenWidth * 0.35,
          top: screenHeight * 0.50,
          child: _CircularServiceButton(
            icon: Icons.plumbing_outlined,
            label: 'Plumbing',
            onTap: () => _onServiceTap(context, 'Plumbing'),
          ),
        ),

        // Shower/Glass (Center-Top)
        Positioned(
          left: screenWidth * 0.38,
          top: screenHeight * 0.40,
          child: _CircularServiceButton(
            icon: Icons.shower_outlined,
            label: 'Shower',
            onTap: () => _onServiceTap(context, 'Shower'),
          ),
        ),

        // Ceiling Lights (Center Top)
        Positioned(
          left: screenWidth * 0.46,
          top: screenHeight * 0.28,
          child: _CircularServiceButton(
            icon: Icons.lightbulb_outline,
            label: 'Lights',
            onTap: () => _onServiceTap(context, 'Electrical'),
          ),
        ),

        // TV/Entertainment (Center-Right)
        Positioned(
          left: screenWidth * 0.52,
          top: screenHeight * 0.58,
          child: _CircularServiceButton(
            icon: Icons.tv_outlined,
            label: 'TV',
            onTap: () => _onServiceTap(context, 'TV Mount'),
          ),
        ),

        // AC/HVAC Unit (Right Wall - Upper)
        Positioned(
          right: screenWidth * 0.12,
          top: screenHeight * 0.36,
          child: _CircularServiceButton(
            icon: Icons.ac_unit_outlined,
            label: 'HVAC',
            onTap: () => _onServiceTap(context, 'HVAC'),
          ),
        ),

        // Window (Right Wall)
        Positioned(
          right: screenWidth * 0.08,
          top: screenHeight * 0.48,
          child: _CircularServiceButton(
            icon: Icons.window_outlined,
            label: 'Windows',
            onTap: () => _onServiceTap(context, 'Windows'),
          ),
        ),

        // Bed/Furniture (Right Side)
        Positioned(
          right: screenWidth * 0.16,
          top: screenHeight * 0.62,
          child: _CircularServiceButton(
            icon: Icons.bed_outlined,
            label: 'Bed',
            onTap: () => _onServiceTap(context, 'Furniture'),
          ),
        ),

        // Nightstand/Dresser (Right Bottom)
        Positioned(
          right: screenWidth * 0.06,
          top: screenHeight * 0.70,
          child: _CircularServiceButton(
            icon: Icons.chair_outlined,
            label: 'Furniture',
            onTap: () => _onServiceTap(context, 'Carpentry'),
          ),
        ),

        // Flooring (Bottom Center)
        Positioned(
          left: screenWidth * 0.42,
          bottom: screenHeight * 0.18,
          child: _CircularServiceButton(
            icon: Icons.layers_outlined,
            label: 'Flooring',
            onTap: () => _onServiceTap(context, 'Flooring'),
          ),
        ),

        // Ceiling Fan (If visible)
        Positioned(
          left: screenWidth * 0.60,
          top: screenHeight * 0.32,
          child: _CircularServiceButton(
            icon: Icons.mode_fan_off_outlined,
            label: 'Fan',
            onTap: () => _onServiceTap(context, 'Ceiling Fan'),
          ),
        ),

        // View All Services Button (Bottom - Full Width)
        Positioned(
          bottom: 40,
          left: 20,
          right: 20,
          child: GlassButton(
            text: 'View All Services',
            onPressed: () {
              // Navigate to all services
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

// Circular Service Button Widget
class _CircularServiceButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _CircularServiceButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Circular Glass Button
          ClipOval(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withOpacity(0.3),
                      Colors.white.withOpacity(0.1),
                    ],
                  ),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                    width: 2,
                  ),
                  boxShadow: [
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
                  size: 28,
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
          const SizedBox(height: 4),
          // Label with background
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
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