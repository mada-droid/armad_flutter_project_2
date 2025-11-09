import 'package:flutter/material.dart';

class BrowseServicesPage extends StatefulWidget {
  final bool isIndoor;

  const BrowseServicesPage({Key? key, required this.isIndoor}) : super(key: key);

  @override
  State<BrowseServicesPage> createState() => _BrowseServicesPageState();
}

class _BrowseServicesPageState extends State<BrowseServicesPage> {
  late bool _isIndoor;

  @override
  void initState() {
    super.initState();
    _isIndoor = widget.isIndoor;
  }

  List<Map<String, dynamic>> get _services {
    return _isIndoor
        ? [
            {'name': 'Plumbing', 'icon': Icons.plumbing, 'color': const Color(0xFF4A90E2)},
            {'name': 'Electrical', 'icon': Icons.electrical_services, 'color': const Color(0xFFF5A623)},
            {'name': 'HVAC', 'icon': Icons.ac_unit, 'color': const Color(0xFF7ED321)},
            {'name': 'Appliances', 'icon': Icons.kitchen, 'color': const Color(0xFF9013FE)},
            {'name': 'Painting', 'icon': Icons.format_paint, 'color': const Color(0xFFE91E63)},
            {'name': 'Flooring', 'icon': Icons.layers, 'color': const Color(0xFF00BCD4)},
            {'name': 'Carpentry', 'icon': Icons.carpenter, 'color': const Color(0xFF795548)},
            {'name': 'Drywall', 'icon': Icons.construction, 'color': const Color(0xFF9E9E9E)},
          ]
        : [
            {'name': 'Landscaping', 'icon': Icons.yard, 'color': const Color(0xFF4CAF50)},
            {'name': 'Roofing', 'icon': Icons.roofing, 'color': const Color(0xFF795548)},
            {'name': 'Fencing', 'icon': Icons.fence, 'color': const Color(0xFF607D8B)},
            {'name': 'Driveway', 'icon': Icons.garage, 'color': const Color(0xFF9E9E9E)},
            {'name': 'Pool Service', 'icon': Icons.pool, 'color': const Color(0xFF03A9F4)},
            {'name': 'Exterior Painting', 'icon': Icons.brush, 'color': const Color(0xFFFF5722)},
            {'name': 'Gutter Cleaning', 'icon': Icons.water_drop, 'color': const Color(0xFF00BCD4)},
            {'name': 'Deck/Patio', 'icon': Icons.deck, 'color': const Color(0xFF8D6E63)},
          ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          _isIndoor ? 'Indoor Services' : 'Outdoor Services',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: _isIndoor
                  ? [const Color(0xFF667eea), const Color(0xFF764ba2)]
                  : [const Color(0xFF56ab2f), const Color(0xFFa8e063)],
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: _isIndoor
                ? [const Color(0xFF667eea).withOpacity(0.1), const Color(0xFF764ba2).withOpacity(0.05)]
                : [const Color(0xFF56ab2f).withOpacity(0.1), const Color(0xFFa8e063).withOpacity(0.05)],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Indoor/Outdoor Toggle
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _isIndoor = true;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              gradient: _isIndoor
                                  ? const LinearGradient(
                                      colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                                    )
                                  : null,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.home_outlined,
                                  color: _isIndoor ? Colors.white : Colors.grey[600],
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Indoors',
                                  style: TextStyle(
                                    color: _isIndoor ? Colors.white : Colors.grey[600],
                                    fontWeight: _isIndoor ? FontWeight.bold : FontWeight.normal,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _isIndoor = false;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              gradient: !_isIndoor
                                  ? const LinearGradient(
                                      colors: [Color(0xFF56ab2f), Color(0xFFa8e063)],
                                    )
                                  : null,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.yard_outlined,
                                  color: !_isIndoor ? Colors.white : Colors.grey[600],
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Outdoors',
                                  style: TextStyle(
                                    color: !_isIndoor ? Colors.white : Colors.grey[600],
                                    fontWeight: !_isIndoor ? FontWeight.bold : FontWeight.normal,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Browse ${_isIndoor ? 'Indoor' : 'Outdoor'} Services',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2C3E50),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Select a service category to get started',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Services Grid
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(
                        scale: Tween<double>(begin: 0.95, end: 1.0).animate(animation),
                        child: child,
                      ),
                    );
                  },
                  child: GridView.builder(
                    key: ValueKey(_isIndoor), // Key for AnimatedSwitcher
                    padding: const EdgeInsets.all(20),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.1,
                    ),
                    itemCount: _services.length,
                    itemBuilder: (context, index) {
                      final service = _services[index];
                      final color = service['color'] as Color;

                      return _ModernServiceCard(
                        name: service['name'] as String,
                        icon: service['icon'] as IconData,
                        color: color,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${service['name']} selected'),
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                          // TODO: Navigate to service details or post job with category
                        },
                      );
                    },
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

class _ModernServiceCard extends StatefulWidget {
  final String name;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ModernServiceCard({
    required this.name,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  State<_ModernServiceCard> createState() => _ModernServiceCardState();
}

class _ModernServiceCardState extends State<_ModernServiceCard>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        transform: Matrix4.identity()..scale(_isPressed ? 0.95 : 1.0),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                widget.color.withOpacity(0.8),
                widget.color,
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 6),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onTap,
              borderRadius: BorderRadius.circular(20),
              splashColor: Colors.white.withOpacity(0.3),
              highlightColor: Colors.white.withOpacity(0.1),
              child: Container(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        widget.icon,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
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
        ),
      ),
    );
  }
}
