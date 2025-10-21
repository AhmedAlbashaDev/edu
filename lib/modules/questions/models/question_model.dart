import 'package:freezed_annotation/freezed_annotation.dart';

import '../../home/models/category_model.dart';

part 'question_model.freezed.dart';
part 'question_model.g.dart';

@freezed
class QuestionModel with _$QuestionModel {
  
  factory QuestionModel({
    bool? active,
    bool? areOptionsAppropriate,
    String? assessedAt,
    String? batchNumber,
    String? batchQuestionNumber,
    String? createdAt,
    String? createdBy,
    String? difficulty,
    String? generalExplanation,
    String? hint,
    dynamic id,
    List<String>? imageUrls,
    bool? isCorrectAnswerValid,
    bool? isDifficultyAccurate,
    bool? isPremium,
    bool? isQualityAcceptable,
    bool? needsModification,
    String? notes,
    List<OptionModel>? options,
    String? questionAssessment,
    String? questionNumber,
    String? status,
    String? text,
    String? updatedAt,
    ArticleModel? article,
    CategoryModel? category,
    SectionModel? section,
    AssessedByModel? assessedBy,
  }) = _QuestionModel;

  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);
}

@freezed
class ArticleModel with _$ArticleModel {
  
  factory ArticleModel({
    bool? active,
    String? articleText,
    String? createdAt,
    dynamic id,
    String? updatedAt,
  }) = _ArticleModel;

  factory ArticleModel.fromJson(Map<String, dynamic> json) =>
      _$ArticleModelFromJson(json);
}

@freezed
class SectionModel with _$SectionModel {
  
  factory SectionModel({
    bool? active,
    String? createdAt,
    String? description,
    String? iconUrl,
    dynamic id,
    List<String>? imageUrls,
    String? name,
    String? updatedAt,
  }) = _SectionModel;

  factory SectionModel.fromJson(Map<String, dynamic> json) =>
      _$SectionModelFromJson(json);
}

@freezed
class AssessedByModel with _$AssessedByModel {
  
  factory AssessedByModel({
    bool? active,
    String? createdAt,
    String? email,
    dynamic id,
    bool? isAdmin,
    String? name,
    String? password,
    String? updatedAt,
  }) = _AssessedByModel;

  factory AssessedByModel.fromJson(Map<String, dynamic> json) =>
      _$AssessedByModelFromJson(json);
}

@freezed
class OptionModel with _$OptionModel {

  factory OptionModel({
    dynamic id,
    String? text,
    bool? isCorrect,
    String? explanation,
  }) = _OptionModel;

  factory OptionModel.fromJson(Map<String, dynamic> json) =>
      _$OptionModelFromJson(json);
}
