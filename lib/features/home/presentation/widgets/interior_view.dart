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
        // Back Button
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
        // Service Buttons - ADJUST THESE POSITIONS
        Positioned(
          left: screenWidth * 0.12,
          top: screenHeight * 0.48,
          child: _ServiceButton(text: 'Fridge', icon: Icons.kitchen_outlined),
        ),
        Positioned(
          left: screenWidth * 0.05,
          top: screenHeight * 0.55,
          child: _ServiceButton(
              text: 'Stove', icon: Icons.local_fire_department_outlined),
        ),
        Positioned(
          left: screenWidth * 0.08,
          top: screenHeight * 0.63,
          child: _ServiceButton(
              text: 'Washer', icon: Icons.local_laundry_service_outlined),
        ),
        Positioned(
          left: screenWidth * 0.35,
          top: screenHeight * 0.50,
          child: _ServiceButton(text: 'Plumbing', icon: Icons.plumbing_outlined),
        ),
        Positioned(
          left: screenWidth * 0.45,
          top: screenHeight * 0.28,
          child:
              _ServiceButton(text: 'Electrical', icon: Icons.lightbulb_outline),
        ),
        Positioned(
          left: screenWidth * 0.52,
          top: screenHeight * 0.58,
          child: _ServiceButton(text: 'TV Mount', icon: Icons.tv_outlined),
        ),
        Positioned(
          right: screenWidth * 0.12,
          top: screenHeight * 0.35,
          child: _ServiceButton(text: 'HVAC', icon: Icons.ac_unit_outlined),
        ),
        Positioned(
          right: screenWidth * 0.15,
          top: screenHeight * 0.62,
          child: _ServiceButton(text: 'Furniture', icon: Icons.chair_outlined),
        ),
        // View All Services Button
        Positioned(
          bottom: 40,
          left: 20,
          right: 20,
          child: GlassButton(
            text: 'View All Services',
            onPressed: () {},
            isPrimary: true,
            icon: Icons.grid_view_outlined,
          ),
        ),
      ],
    );
  }
}

class _ServiceButton extends StatelessWidget {
  final String text;
  final IconData icon;

  const _ServiceButton({required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$text service selected'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.25),
                  Colors.white.withOpacity(0.15),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white, size: 18),
                const SizedBox(width: 6),
                Text(
                  text,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}