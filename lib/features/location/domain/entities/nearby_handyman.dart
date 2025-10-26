class NearbyHandyman {
  final String id;
  final String name;
  final String? profileImage;
  final double rating;
  final int completedJobs;
  final double distance;
  final double latitude;
  final double longitude;
  final List<String> skills;

  NearbyHandyman({
    required this.id,
    required this.name,
    this.profileImage,
    required this.rating,
    required this.completedJobs,
    required this.distance,
    required this.latitude,
    required this.longitude,
    required this.skills,
  });
}
