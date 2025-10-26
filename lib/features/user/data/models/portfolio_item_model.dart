import '../../domain/entities/portfolio_item.dart';

class PortfolioItemModel extends PortfolioItem {
  PortfolioItemModel({
    required String id,
    required String userId,
    required String title,
    required String description,
    required List<String> imageUrls,
    required String category,
    required DateTime completedDate,
    double? rating,
    String? clientReview,
  }) : super(
          id: id,
          userId: userId,
          title: title,
          description: description,
          imageUrls: imageUrls,
          category: category,
          completedDate: completedDate,
          rating: rating,
          clientReview: clientReview,
        );

  factory PortfolioItemModel.fromJson(Map<String, dynamic> json) {
    return PortfolioItemModel(
      id: json['id'],
      userId: json['userId'],
      title: json['title'],
      description: json['description'],
      imageUrls: List<String>.from(json['imageUrls']),
      category: json['category'],
      completedDate: DateTime.parse(json['completedDate']),
      rating: json['rating']?.toDouble(),
      clientReview: json['clientReview'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'description': description,
      'imageUrls': imageUrls,
      'category': category,
      'completedDate': completedDate.toIso8601String(),
      'rating': rating,
      'clientReview': clientReview,
    };
  }
}