import 'package:flutter/material.dart';
import '../../domain/entities/portfolio_item.dart' as portfolio;

class PortfolioPage extends StatefulWidget {
  final String userId;

  const PortfolioPage({Key? key, required this.userId}) : super(key: key);

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  // Mock data - replace with BLoC
  final List<portfolio.PortfolioItem> _portfolioItems = [
    portfolio.PortfolioItem(
      id: '1',
      userId: 'user1',
      title: 'Kitchen Renovation',
      description: 'Complete kitchen makeover with new cabinets and appliances',
      imageUrls: ['https://via.placeholder.com/400'],
      category: 'Carpentry',
      completedDate: DateTime.now().subtract(const Duration(days: 30)),
      rating: 5.0,
      clientReview: 'Excellent work!',
    ),
    portfolio.PortfolioItem(
      id: '2',
      userId: 'user1',
      title: 'Plumbing Repair',
      description: 'Fixed leaking pipes and installed new fixtures',
      imageUrls: ['https://via.placeholder.com/400'],
      category: 'Plumbing',
      completedDate: DateTime.now().subtract(const Duration(days: 60)),
      rating: 4.8,
      clientReview: 'Very professional',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Portfolio'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addPortfolioItem,
          ),
        ],
      ),
      body: _portfolioItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.photo_library,
                      size: 64, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  const Text(
                    'No portfolio items yet',
                    style: TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Add your completed work',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.75,
              ),
              itemCount: _portfolioItems.length,
              itemBuilder: (context, index) {
                final item = _portfolioItems[index];
                return _PortfolioCard(item: item);
              },
            ),
    );
  }

  void _addPortfolioItem() {
    // TODO: Navigate to add portfolio item page
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add portfolio item coming soon')),
    );
  }
}

class _PortfolioCard extends StatelessWidget {
  final portfolio.PortfolioItem item;

  const _PortfolioCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  item.imageUrls.first,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.image, size: 48),
                    );
                  },
                ),
                if (item.rating != null)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            item.rating!.toStringAsFixed(1),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  item.category,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
