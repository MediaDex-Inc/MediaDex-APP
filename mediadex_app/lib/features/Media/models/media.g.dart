// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Media _$MediaFromJson(Map<String, dynamic> json) => _Media(
  completionDate: json['completion_date'] as String,
  description: json['description'] as String,
  genre: json['genre'] as String,
  image: json['img_url'] as String,
  id: json['media_id'] as String,
  type: json['media_type'] as String,
  name: json['name'] as String,
  notes: json['notes'] as String,
  rating: (json['rating'] as num).toDouble(),
  startDate: json['start_date'] as String,
  status: json['status'] as String,
  userId: json['user_id'] as String,
);

Map<String, dynamic> _$MediaToJson(_Media instance) => <String, dynamic>{
  'completion_date': instance.completionDate,
  'description': instance.description,
  'genre': instance.genre,
  'img_url': instance.image,
  'media_id': instance.id,
  'media_type': instance.type,
  'name': instance.name,
  'notes': instance.notes,
  'rating': instance.rating,
  'start_date': instance.startDate,
  'status': instance.status,
  'user_id': instance.userId,
};
