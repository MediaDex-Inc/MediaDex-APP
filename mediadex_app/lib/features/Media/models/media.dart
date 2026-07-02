import 'package:freezed_annotation/freezed_annotation.dart';
part 'media.freezed.dart';
part 'media.g.dart';

@freezed
abstract class Media with _$Media {
  factory Media({
    @JsonKey(name: "completion_date") required String completionDate,
    @JsonKey(name: "description") required String description,
    @JsonKey(name: "genre") required String genre,
    @JsonKey(name: "img_url") required String image,
    @JsonKey(name: "media_id") required String id,
    @JsonKey(name: "media_type") required String type,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "notes") required String notes,
    @JsonKey(name: "rating") required double rating,
    @JsonKey(name: "start_date") required String startDate,
    @JsonKey(name: "status") required String status,
    @JsonKey(name: "user_id") required String userId,
    }) = _Media;

    factory Media.fromJson(Map<String, dynamic> json) => _$MediaFromJson(json);
}