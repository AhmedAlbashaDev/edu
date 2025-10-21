import 'package:edu_app/modules/questions/models/question_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_model.freezed.dart';
part 'category_model.g.dart';

@freezed
class CategoryModel with _$CategoryModel {
  factory CategoryModel({
    dynamic id,
    String? name,
    bool? active,
    String? description,
    String? iconUrl,
    List<String>? imageUrls,
    DateTime? updatedAt,
    DateTime? createdAt,
    SectionModel? section,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);
}


