// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuestionModelImpl _$$QuestionModelImplFromJson(Map<String, dynamic> json) =>
    _$QuestionModelImpl(
      active: json['active'] as bool?,
      areOptionsAppropriate: json['areOptionsAppropriate'] as bool?,
      assessedAt: json['assessedAt'] as String?,
      batchNumber: json['batchNumber'] as String?,
      batchQuestionNumber: json['batchQuestionNumber'] as String?,
      createdAt: json['createdAt'] as String?,
      createdBy: json['createdBy'] as String?,
      difficulty: json['difficulty'] as String?,
      generalExplanation: json['generalExplanation'] as String?,
      hint: json['hint'] as String?,
      id: json['id'],
      imageUrls: (json['imageUrls'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      isCorrectAnswerValid: json['isCorrectAnswerValid'] as bool?,
      isDifficultyAccurate: json['isDifficultyAccurate'] as bool?,
      isPremium: json['isPremium'] as bool?,
      isQualityAcceptable: json['isQualityAcceptable'] as bool?,
      needsModification: json['needsModification'] as bool?,
      notes: json['notes'] as String?,
      options: (json['options'] as List<dynamic>?)
          ?.map((e) => OptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      questionAssessment: json['questionAssessment'] as String?,
      questionNumber: json['questionNumber'] as String?,
      status: json['status'] as String?,
      text: json['text'] as String?,
      updatedAt: json['updatedAt'] as String?,
      article: json['article'] == null
          ? null
          : ArticleModel.fromJson(json['article'] as Map<String, dynamic>),
      category: json['category'] == null
          ? null
          : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      section: json['section'] == null
          ? null
          : SectionModel.fromJson(json['section'] as Map<String, dynamic>),
      assessedBy: json['assessedBy'] == null
          ? null
          : AssessedByModel.fromJson(
              json['assessedBy'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$$QuestionModelImplToJson(_$QuestionModelImpl instance) =>
    <String, dynamic>{
      'active': instance.active,
      'areOptionsAppropriate': instance.areOptionsAppropriate,
      'assessedAt': instance.assessedAt,
      'batchNumber': instance.batchNumber,
      'batchQuestionNumber': instance.batchQuestionNumber,
      'createdAt': instance.createdAt,
      'createdBy': instance.createdBy,
      'difficulty': instance.difficulty,
      'generalExplanation': instance.generalExplanation,
      'hint': instance.hint,
      'id': instance.id,
      'imageUrls': instance.imageUrls,
      'isCorrectAnswerValid': instance.isCorrectAnswerValid,
      'isDifficultyAccurate': instance.isDifficultyAccurate,
      'isPremium': instance.isPremium,
      'isQualityAcceptable': instance.isQualityAcceptable,
      'needsModification': instance.needsModification,
      'notes': instance.notes,
      'options': instance.options,
      'questionAssessment': instance.questionAssessment,
      'questionNumber': instance.questionNumber,
      'status': instance.status,
      'text': instance.text,
      'updatedAt': instance.updatedAt,
      'article': instance.article,
      'category': instance.category,
      'section': instance.section,
      'assessedBy': instance.assessedBy,
    };

_$ArticleModelImpl _$$ArticleModelImplFromJson(Map<String, dynamic> json) =>
    _$ArticleModelImpl(
      active: json['active'] as bool?,
      articleText: json['articleText'] as String?,
      createdAt: json['createdAt'] as String?,
      id: json['id'],
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$$ArticleModelImplToJson(_$ArticleModelImpl instance) =>
    <String, dynamic>{
      'active': instance.active,
      'articleText': instance.articleText,
      'createdAt': instance.createdAt,
      'id': instance.id,
      'updatedAt': instance.updatedAt,
    };

_$SectionModelImpl _$$SectionModelImplFromJson(Map<String, dynamic> json) =>
    _$SectionModelImpl(
      active: json['active'] as bool?,
      createdAt: json['createdAt'] as String?,
      description: json['description'] as String?,
      iconUrl: json['iconUrl'] as String?,
      id: json['id'],
      imageUrls: (json['imageUrls'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      name: json['name'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$$SectionModelImplToJson(_$SectionModelImpl instance) =>
    <String, dynamic>{
      'active': instance.active,
      'createdAt': instance.createdAt,
      'description': instance.description,
      'iconUrl': instance.iconUrl,
      'id': instance.id,
      'imageUrls': instance.imageUrls,
      'name': instance.name,
      'updatedAt': instance.updatedAt,
    };

_$AssessedByModelImpl _$$AssessedByModelImplFromJson(
  Map<String, dynamic> json,
) => _$AssessedByModelImpl(
  active: json['active'] as bool?,
  createdAt: json['createdAt'] as String?,
  email: json['email'] as String?,
  id: json['id'],
  isAdmin: json['isAdmin'] as bool?,
  name: json['name'] as String?,
  password: json['password'] as String?,
  updatedAt: json['updatedAt'] as String?,
);

Map<String, dynamic> _$$AssessedByModelImplToJson(
  _$AssessedByModelImpl instance,
) => <String, dynamic>{
  'active': instance.active,
  'createdAt': instance.createdAt,
  'email': instance.email,
  'id': instance.id,
  'isAdmin': instance.isAdmin,
  'name': instance.name,
  'password': instance.password,
  'updatedAt': instance.updatedAt,
};

_$OptionModelImpl _$$OptionModelImplFromJson(Map<String, dynamic> json) =>
    _$OptionModelImpl(
      id: json['id'],
      text: json['text'] as String?,
      isCorrect: json['isCorrect'] as bool?,
      explanation: json['explanation'] as String?,
    );

Map<String, dynamic> _$$OptionModelImplToJson(_$OptionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'isCorrect': instance.isCorrect,
      'explanation': instance.explanation,
    };
