import 'dart:typed_data';

class Activity {
  String id;
  double latitude;
  double longitude;
  String timestamp;

  // For Web image
  Uint8List? imageBytes;

  Activity({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.timestamp,
    this.imageBytes,
  });

  Map<String, dynamic> toJson() => {
    "id": id,
    "latitude": latitude,
    "longitude": longitude,
    "timestamp": timestamp,
    "imageBytes": imageBytes,
  };

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
    id: json["id"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    timestamp: json["timestamp"],
    imageBytes: json["imageBytes"],
  );
}
