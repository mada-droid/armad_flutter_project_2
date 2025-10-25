import 'package:flutter/material.dart';
import '../../../../app/routes.dart';
import '../../../../core/widgets/glass_button.dart';

class ExteriorView extends StatelessWidget {
  final VoidCallback onIndoorSelected;

  const ExteriorView({Key? key, required this.onIndoorSelected})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top Bar
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Sani3y',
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
              Row(
                children: [
                  GlassButton(
                    text: 'Login',
                    onPressed: () => Navigator.pushNamed(context, Routes.login),
                    isSmall: true,
                    isFullWidth: false,
                  ),
                  const SizedBox(width: 10),
                  GlassButton(
                    text: 'Sign Up',
                    onPressed: () => Navigator.pushNamed(context, Routes.signup),
                    isSmall: true,
                    isPrimary: true,
                    isFullWidth: false,
                  ),
                ],
              ),
            ],
          ),
        ),
        const Spacer(),
        // Welcome Text
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            children: [
              const Text(
                'Find Your Perfect',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w300,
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
              const Text(
                'Handyman',
                style: TextStyle(
                  fontSize: 42,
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
              const SizedBox(height: 16),
              Text(
                'Professional home services at your fingertips',
                textAlign: TextAlign.center,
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
        const SizedBox(height: 40),
        // Post an Issue Button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: GlassButton(
            text: 'Post an Issue',
            onPressed: () => Navigator.pushNamed(context, Routes.postJob),
            icon: Icons.add_circle_outline,
            isPrimary: true,
          ),
        ),
        const SizedBox(height: 30),
        // Indoor/Outdoor Selection
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            children: [
              const Text(
                'Or Browse Services',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      blurRadius: 8.0,
                      color: Colors.black45,
                      offset: Offset(1, 1),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: GlassButton(
                      text: 'Indoors',
                      onPressed: onIndoorSelected,
                      icon: Icons.home_outlined,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: GlassButton(
                      text: 'Outdoors',
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          Routes.browseServices,
                          arguments: {'isIndoor': false},
                        );
                      },
                      icon: Icons.yard_outlined,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Spacer(flex: 2),
      ],
    );
  }
}