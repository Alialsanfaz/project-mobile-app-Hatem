// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'yoga_pose.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

YogaPose _$YogaPoseFromJson(Map<String, dynamic> json) => YogaPose(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  imageUrl: json['imageUrl'] as String?,
  createdAt: YogaPose._dateTimeFromTimestamp(json['createdAt']),
  lastModified: YogaPose._dateTimeFromTimestamp(json['lastModified']),
  difficulty: json['difficulty'] as String,
  category: json['category'] as String,
  benefits: (json['benefits'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  instructions: (json['instructions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  isFavorite: json['isFavorite'] as bool? ?? false,
  userId: json['userId'] as String,
);

Map<String, dynamic> _$YogaPoseToJson(YogaPose instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'imageUrl': instance.imageUrl,
  'createdAt': YogaPose._dateTimeToTimestamp(instance.createdAt),
  'lastModified': YogaPose._dateTimeToTimestamp(instance.lastModified),
  'difficulty': instance.difficulty,
  'category': instance.category,
  'benefits': instance.benefits,
  'instructions': instance.instructions,
  'isFavorite': instance.isFavorite,
  'userId': instance.userId,
};
