import 'package:flutter/material.dart';
import '../../domain/entities/offer.dart';
import '../widgets/offer_card.dart';

class AuctionPage extends StatelessWidget {
  final String jobId;

  const AuctionPage({Key? key, required this.jobId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Mock data - replace with actual BLoC data
    final offers = [
      Offer(
        id: '1',
        jobId: jobId,
        handymanId: 'h1',
        handymanName: 'John Smith',
        proposedPrice: 85.0,
        message: 'I have 5 years experience in plumbing. Can start tomorrow.',
        status: OfferStatus.pending,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        rating: 4.8,
        completedJobs: 127,
      ),
      Offer(
        id: '2',
        jobId: jobId,
        handymanId: 'h2',
        handymanName: 'Mike Johnson',
        proposedPrice: 75.0,
        message: 'Certified plumber with all necessary tools. Available today.',
        status: OfferStatus.pending,
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        rating: 4.9,
        completedJobs: 203,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Offers'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sort),
            onPressed: () {
              // Sort offers
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: Colors.blue),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '${offers.length} handymen have submitted offers. Review and chat with them before accepting.',
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: offers.length,
              itemBuilder: (context, index) {
                return OfferCard(offer: offers[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}