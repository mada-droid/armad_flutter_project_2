class PortfolioItem {
  final String id;
  final String userId;
  final String title;
  final String description;
  final List<String> imageUrls;
  final String category;
  final DateTime completedDate;
  final double? rating;
  final String? clientReview;

  PortfolioItem({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.imageUrls,
    required this.category,
    required this.completedDate,
    this.rating,
    this.clientReview,
  });
}