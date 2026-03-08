// lib/models/activity.model.dart
class Activity {
  String name;
  String image;
  String? id;
  String city;
  bool checked;

  Activity({
    required this.name,
    required this.city,
    this.id,
    required this.image,
    this.checked = false,
  });
}
