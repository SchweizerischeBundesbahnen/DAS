import 'package:json_annotation/json_annotation.dart';

part 'user_property_model.g.dart';

@JsonSerializable()
class UserPropertyModel({
  required final String key,
  required final Object? value,
  final DateTime? lastUpdated,
}) {
  factory UserPropertyModel.fromJson(Map<String, dynamic> json) {
    return _$UserPropertyModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$UserPropertyModelToJson(this);
}
