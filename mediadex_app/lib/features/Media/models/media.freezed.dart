// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Media {

@JsonKey(name: "completion_date") String get completionDate;@JsonKey(name: "description") String get description;@JsonKey(name: "genre") String get genre;@JsonKey(name: "img_url") String get image;@JsonKey(name: "media_id") String get id;@JsonKey(name: "media_type") String get type;@JsonKey(name: "name") String get name;@JsonKey(name: "notes") String get notes;@JsonKey(name: "rating") double get rating;@JsonKey(name: "start_date") String get startDate;@JsonKey(name: "status") String get status;@JsonKey(name: "user_id") String get userId;
/// Create a copy of Media
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaCopyWith<Media> get copyWith => _$MediaCopyWithImpl<Media>(this as Media, _$identity);

  /// Serializes this Media to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Media&&(identical(other.completionDate, completionDate) || other.completionDate == completionDate)&&(identical(other.description, description) || other.description == description)&&(identical(other.genre, genre) || other.genre == genre)&&(identical(other.image, image) || other.image == image)&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,completionDate,description,genre,image,id,type,name,notes,rating,startDate,status,userId);

@override
String toString() {
  return 'Media(completionDate: $completionDate, description: $description, genre: $genre, image: $image, id: $id, type: $type, name: $name, notes: $notes, rating: $rating, startDate: $startDate, status: $status, userId: $userId)';
}


}

/// @nodoc
abstract mixin class $MediaCopyWith<$Res>  {
  factory $MediaCopyWith(Media value, $Res Function(Media) _then) = _$MediaCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "completion_date") String completionDate,@JsonKey(name: "description") String description,@JsonKey(name: "genre") String genre,@JsonKey(name: "img_url") String image,@JsonKey(name: "media_id") String id,@JsonKey(name: "media_type") String type,@JsonKey(name: "name") String name,@JsonKey(name: "notes") String notes,@JsonKey(name: "rating") double rating,@JsonKey(name: "start_date") String startDate,@JsonKey(name: "status") String status,@JsonKey(name: "user_id") String userId
});




}
/// @nodoc
class _$MediaCopyWithImpl<$Res>
    implements $MediaCopyWith<$Res> {
  _$MediaCopyWithImpl(this._self, this._then);

  final Media _self;
  final $Res Function(Media) _then;

/// Create a copy of Media
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? completionDate = null,Object? description = null,Object? genre = null,Object? image = null,Object? id = null,Object? type = null,Object? name = null,Object? notes = null,Object? rating = null,Object? startDate = null,Object? status = null,Object? userId = null,}) {
  return _then(_self.copyWith(
completionDate: null == completionDate ? _self.completionDate : completionDate // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,genre: null == genre ? _self.genre : genre // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Media].
extension MediaPatterns on Media {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Media value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Media() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Media value)  $default,){
final _that = this;
switch (_that) {
case _Media():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Media value)?  $default,){
final _that = this;
switch (_that) {
case _Media() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "completion_date")  String completionDate, @JsonKey(name: "description")  String description, @JsonKey(name: "genre")  String genre, @JsonKey(name: "img_url")  String image, @JsonKey(name: "media_id")  String id, @JsonKey(name: "media_type")  String type, @JsonKey(name: "name")  String name, @JsonKey(name: "notes")  String notes, @JsonKey(name: "rating")  double rating, @JsonKey(name: "start_date")  String startDate, @JsonKey(name: "status")  String status, @JsonKey(name: "user_id")  String userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Media() when $default != null:
return $default(_that.completionDate,_that.description,_that.genre,_that.image,_that.id,_that.type,_that.name,_that.notes,_that.rating,_that.startDate,_that.status,_that.userId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "completion_date")  String completionDate, @JsonKey(name: "description")  String description, @JsonKey(name: "genre")  String genre, @JsonKey(name: "img_url")  String image, @JsonKey(name: "media_id")  String id, @JsonKey(name: "media_type")  String type, @JsonKey(name: "name")  String name, @JsonKey(name: "notes")  String notes, @JsonKey(name: "rating")  double rating, @JsonKey(name: "start_date")  String startDate, @JsonKey(name: "status")  String status, @JsonKey(name: "user_id")  String userId)  $default,) {final _that = this;
switch (_that) {
case _Media():
return $default(_that.completionDate,_that.description,_that.genre,_that.image,_that.id,_that.type,_that.name,_that.notes,_that.rating,_that.startDate,_that.status,_that.userId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "completion_date")  String completionDate, @JsonKey(name: "description")  String description, @JsonKey(name: "genre")  String genre, @JsonKey(name: "img_url")  String image, @JsonKey(name: "media_id")  String id, @JsonKey(name: "media_type")  String type, @JsonKey(name: "name")  String name, @JsonKey(name: "notes")  String notes, @JsonKey(name: "rating")  double rating, @JsonKey(name: "start_date")  String startDate, @JsonKey(name: "status")  String status, @JsonKey(name: "user_id")  String userId)?  $default,) {final _that = this;
switch (_that) {
case _Media() when $default != null:
return $default(_that.completionDate,_that.description,_that.genre,_that.image,_that.id,_that.type,_that.name,_that.notes,_that.rating,_that.startDate,_that.status,_that.userId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Media implements Media {
   _Media({@JsonKey(name: "completion_date") required this.completionDate, @JsonKey(name: "description") required this.description, @JsonKey(name: "genre") required this.genre, @JsonKey(name: "img_url") required this.image, @JsonKey(name: "media_id") required this.id, @JsonKey(name: "media_type") required this.type, @JsonKey(name: "name") required this.name, @JsonKey(name: "notes") required this.notes, @JsonKey(name: "rating") required this.rating, @JsonKey(name: "start_date") required this.startDate, @JsonKey(name: "status") required this.status, @JsonKey(name: "user_id") required this.userId});
  factory _Media.fromJson(Map<String, dynamic> json) => _$MediaFromJson(json);

@override@JsonKey(name: "completion_date") final  String completionDate;
@override@JsonKey(name: "description") final  String description;
@override@JsonKey(name: "genre") final  String genre;
@override@JsonKey(name: "img_url") final  String image;
@override@JsonKey(name: "media_id") final  String id;
@override@JsonKey(name: "media_type") final  String type;
@override@JsonKey(name: "name") final  String name;
@override@JsonKey(name: "notes") final  String notes;
@override@JsonKey(name: "rating") final  double rating;
@override@JsonKey(name: "start_date") final  String startDate;
@override@JsonKey(name: "status") final  String status;
@override@JsonKey(name: "user_id") final  String userId;

/// Create a copy of Media
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaCopyWith<_Media> get copyWith => __$MediaCopyWithImpl<_Media>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Media&&(identical(other.completionDate, completionDate) || other.completionDate == completionDate)&&(identical(other.description, description) || other.description == description)&&(identical(other.genre, genre) || other.genre == genre)&&(identical(other.image, image) || other.image == image)&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,completionDate,description,genre,image,id,type,name,notes,rating,startDate,status,userId);

@override
String toString() {
  return 'Media(completionDate: $completionDate, description: $description, genre: $genre, image: $image, id: $id, type: $type, name: $name, notes: $notes, rating: $rating, startDate: $startDate, status: $status, userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$MediaCopyWith<$Res> implements $MediaCopyWith<$Res> {
  factory _$MediaCopyWith(_Media value, $Res Function(_Media) _then) = __$MediaCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "completion_date") String completionDate,@JsonKey(name: "description") String description,@JsonKey(name: "genre") String genre,@JsonKey(name: "img_url") String image,@JsonKey(name: "media_id") String id,@JsonKey(name: "media_type") String type,@JsonKey(name: "name") String name,@JsonKey(name: "notes") String notes,@JsonKey(name: "rating") double rating,@JsonKey(name: "start_date") String startDate,@JsonKey(name: "status") String status,@JsonKey(name: "user_id") String userId
});




}
/// @nodoc
class __$MediaCopyWithImpl<$Res>
    implements _$MediaCopyWith<$Res> {
  __$MediaCopyWithImpl(this._self, this._then);

  final _Media _self;
  final $Res Function(_Media) _then;

/// Create a copy of Media
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? completionDate = null,Object? description = null,Object? genre = null,Object? image = null,Object? id = null,Object? type = null,Object? name = null,Object? notes = null,Object? rating = null,Object? startDate = null,Object? status = null,Object? userId = null,}) {
  return _then(_Media(
completionDate: null == completionDate ? _self.completionDate : completionDate // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,genre: null == genre ? _self.genre : genre // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
