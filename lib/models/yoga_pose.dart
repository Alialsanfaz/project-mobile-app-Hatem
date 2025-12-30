import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

part 'yoga_pose.g.dart';

@JsonSerializable()
class YogaPose {
  final String id;
  final String name;
  final String description;
  final String? imageUrl;
  @JsonKey(fromJson: _dateTimeFromTimestamp, toJson: _dateTimeToTimestamp)
  final DateTime createdAt;
  @JsonKey(fromJson: _dateTimeFromTimestamp, toJson: _dateTimeToTimestamp)
  final DateTime lastModified;
  final String difficulty; // Beginner, Intermediate, Advanced
  final String category; // Standing, Seated, Inversion, etc.
  final List<String> benefits;
  final List<String> instructions;
  final bool isFavorite;
  final String userId; // Firebase user ID

  YogaPose({
    required this.id,
    required this.name,
    required this.description,
    this.imageUrl,
    required this.createdAt,
    required this.lastModified,
    required this.difficulty,
    required this.category,
    required this.benefits,
    required this.instructions,
    this.isFavorite = false,
    required this.userId,
  });

  // Helper methods for Firestore Timestamp conversion
  static DateTime _dateTimeFromTimestamp(dynamic timestamp) {
    if (timestamp is Timestamp) {
      return timestamp.toDate();
    } else if (timestamp is String) {
      return DateTime.parse(timestamp);
    } else if (timestamp is Map) {
      final seconds = timestamp['_seconds'] as int?;
      final nanoseconds = timestamp['_nanoseconds'] as int? ?? 0;
      if (seconds != null) {
        return Timestamp(seconds, nanoseconds).toDate();
      }
    }
    return DateTime.now();
  }

  static dynamic _dateTimeToTimestamp(DateTime dateTime) {
    return Timestamp.fromDate(dateTime);
  }

  factory YogaPose.fromJson(Map<String, dynamic> json) =>
      _$YogaPoseFromJson(json);

  Map<String, dynamic> toJson() => _$YogaPoseToJson(this);

  YogaPose copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? lastModified,
    String? difficulty,
    String? category,
    List<String>? benefits,
    List<String>? instructions,
    bool? isFavorite,
    String? userId,
  }) {
    return YogaPose(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      lastModified: lastModified ?? this.lastModified,
      difficulty: difficulty ?? this.difficulty,
      category: category ?? this.category,
      benefits: benefits ?? this.benefits,
      instructions: instructions ?? this.instructions,
      isFavorite: isFavorite ?? this.isFavorite,
      userId: userId ?? this.userId,
    );
  }
}

