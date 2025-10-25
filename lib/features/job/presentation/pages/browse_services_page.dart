import 'package:flutter/material.dart';

class BrowseServicesPage extends StatelessWidget {
  final bool isIndoor;

  const BrowseServicesPage({Key? key, required this.isIndoor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final services = isIndoor
        ? [
            {'name': 'Plumbing', 'icon': Icons.plumbing},
            {'name': 'Electrical', 'icon': Icons.electrical_services},
            {'name': 'HVAC', 'icon': Icons.ac_unit},
            {'name': 'Appliances', 'icon': Icons.kitchen},
            {'name': 'Painting', 'icon': Icons.format_paint},
            {'name': 'Flooring', 'icon': Icons.layers},
          ]
        : [
            {'name': 'Landscaping', 'icon': Icons.yard},
            {'name': 'Roofing', 'icon': Icons.roofing},
            {'name': 'Fencing', 'icon': Icons.fence},
            {'name': 'Driveway', 'icon': Icons.garage},
            {'name': 'Pool Service', 'icon': Icons.pool},
            {'name': 'Exterior Painting', 'icon': Icons.brush},
          ];

    return Scaffold(
      appBar: AppBar(
        title: Text(isIndoor ? 'Indoor Services' : 'Outdoor Services'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.2,
        ),
        itemCount: services.length,
        itemBuilder: (context, index) {
          final service = services[index];
          return Card(
            elevation: 2,
            child: InkWell(
              onTap: () {
                // Navigate to service details or post job with category
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    service['icon'] as IconData,
                    size: 48,
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    service['name'] as String,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}