// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

QuestionModel _$QuestionModelFromJson(Map<String, dynamic> json) {
  return _QuestionModel.fromJson(json);
}

/// @nodoc
mixin _$QuestionModel {
  bool? get active => throw _privateConstructorUsedError;
  bool? get areOptionsAppropriate => throw _privateConstructorUsedError;
  String? get assessedAt => throw _privateConstructorUsedError;
  String? get batchNumber => throw _privateConstructorUsedError;
  String? get batchQuestionNumber => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get createdBy => throw _privateConstructorUsedError;
  String? get difficulty => throw _privateConstructorUsedError;
  String? get generalExplanation => throw _privateConstructorUsedError;
  String? get hint => throw _privateConstructorUsedError;
  dynamic get id => throw _privateConstructorUsedError;
  List<String>? get imageUrls => throw _privateConstructorUsedError;
  bool? get isCorrectAnswerValid => throw _privateConstructorUsedError;
  bool? get isDifficultyAccurate => throw _privateConstructorUsedError;
  bool? get isPremium => throw _privateConstructorUsedError;
  bool? get isQualityAcceptable => throw _privateConstructorUsedError;
  bool? get needsModification => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  List<OptionModel>? get options => throw _privateConstructorUsedError;
  String? get questionAssessment => throw _privateConstructorUsedError;
  String? get questionNumber => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get text => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;
  ArticleModel? get article => throw _privateConstructorUsedError;
  CategoryModel? get category => throw _privateConstructorUsedError;
  SectionModel? get section => throw _privateConstructorUsedError;
  AssessedByModel? get assessedBy => throw _privateConstructorUsedError;

  /// Serializes this QuestionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionModelCopyWith<QuestionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionModelCopyWith<$Res> {
  factory $QuestionModelCopyWith(
    QuestionModel value,
    $Res Function(QuestionModel) then,
  ) = _$QuestionModelCopyWithImpl<$Res, QuestionModel>;
  @useResult
  $Res call({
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
  });

  $ArticleModelCopyWith<$Res>? get article;
  $CategoryModelCopyWith<$Res>? get category;
  $SectionModelCopyWith<$Res>? get section;
  $AssessedByModelCopyWith<$Res>? get assessedBy;
}

/// @nodoc
class _$QuestionModelCopyWithImpl<$Res, $Val extends QuestionModel>
    implements $QuestionModelCopyWith<$Res> {
  _$QuestionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? active = freezed,
    Object? areOptionsAppropriate = freezed,
    Object? assessedAt = freezed,
    Object? batchNumber = freezed,
    Object? batchQuestionNumber = freezed,
    Object? createdAt = freezed,
    Object? createdBy = freezed,
    Object? difficulty = freezed,
    Object? generalExplanation = freezed,
    Object? hint = freezed,
    Object? id = freezed,
    Object? imageUrls = freezed,
    Object? isCorrectAnswerValid = freezed,
    Object? isDifficultyAccurate = freezed,
    Object? isPremium = freezed,
    Object? isQualityAcceptable = freezed,
    Object? needsModification = freezed,
    Object? notes = freezed,
    Object? options = freezed,
    Object? questionAssessment = freezed,
    Object? questionNumber = freezed,
    Object? status = freezed,
    Object? text = freezed,
    Object? updatedAt = freezed,
    Object? article = freezed,
    Object? category = freezed,
    Object? section = freezed,
    Object? assessedBy = freezed,
  }) {
    return _then(
      _value.copyWith(
            active: freezed == active
                ? _value.active
                : active // ignore: cast_nullable_to_non_nullable
                      as bool?,
            areOptionsAppropriate: freezed == areOptionsAppropriate
                ? _value.areOptionsAppropriate
                : areOptionsAppropriate // ignore: cast_nullable_to_non_nullable
                      as bool?,
            assessedAt: freezed == assessedAt
                ? _value.assessedAt
                : assessedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            batchNumber: freezed == batchNumber
                ? _value.batchNumber
                : batchNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            batchQuestionNumber: freezed == batchQuestionNumber
                ? _value.batchQuestionNumber
                : batchQuestionNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdBy: freezed == createdBy
                ? _value.createdBy
                : createdBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            difficulty: freezed == difficulty
                ? _value.difficulty
                : difficulty // ignore: cast_nullable_to_non_nullable
                      as String?,
            generalExplanation: freezed == generalExplanation
                ? _value.generalExplanation
                : generalExplanation // ignore: cast_nullable_to_non_nullable
                      as String?,
            hint: freezed == hint
                ? _value.hint
                : hint // ignore: cast_nullable_to_non_nullable
                      as String?,
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            imageUrls: freezed == imageUrls
                ? _value.imageUrls
                : imageUrls // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            isCorrectAnswerValid: freezed == isCorrectAnswerValid
                ? _value.isCorrectAnswerValid
                : isCorrectAnswerValid // ignore: cast_nullable_to_non_nullable
                      as bool?,
            isDifficultyAccurate: freezed == isDifficultyAccurate
                ? _value.isDifficultyAccurate
                : isDifficultyAccurate // ignore: cast_nullable_to_non_nullable
                      as bool?,
            isPremium: freezed == isPremium
                ? _value.isPremium
                : isPremium // ignore: cast_nullable_to_non_nullable
                      as bool?,
            isQualityAcceptable: freezed == isQualityAcceptable
                ? _value.isQualityAcceptable
                : isQualityAcceptable // ignore: cast_nullable_to_non_nullable
                      as bool?,
            needsModification: freezed == needsModification
                ? _value.needsModification
                : needsModification // ignore: cast_nullable_to_non_nullable
                      as bool?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            options: freezed == options
                ? _value.options
                : options // ignore: cast_nullable_to_non_nullable
                      as List<OptionModel>?,
            questionAssessment: freezed == questionAssessment
                ? _value.questionAssessment
                : questionAssessment // ignore: cast_nullable_to_non_nullable
                      as String?,
            questionNumber: freezed == questionNumber
                ? _value.questionNumber
                : questionNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            text: freezed == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            article: freezed == article
                ? _value.article
                : article // ignore: cast_nullable_to_non_nullable
                      as ArticleModel?,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as CategoryModel?,
            section: freezed == section
                ? _value.section
                : section // ignore: cast_nullable_to_non_nullable
                      as SectionModel?,
            assessedBy: freezed == assessedBy
                ? _value.assessedBy
                : assessedBy // ignore: cast_nullable_to_non_nullable
                      as AssessedByModel?,
          )
          as $Val,
    );
  }

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ArticleModelCopyWith<$Res>? get article {
    if (_value.article == null) {
      return null;
    }

    return $ArticleModelCopyWith<$Res>(_value.article!, (value) {
      return _then(_value.copyWith(article: value) as $Val);
    });
  }

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CategoryModelCopyWith<$Res>? get category {
    if (_value.category == null) {
      return null;
    }

    return $CategoryModelCopyWith<$Res>(_value.category!, (value) {
      return _then(_value.copyWith(category: value) as $Val);
    });
  }

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SectionModelCopyWith<$Res>? get section {
    if (_value.section == null) {
      return null;
    }

    return $SectionModelCopyWith<$Res>(_value.section!, (value) {
      return _then(_value.copyWith(section: value) as $Val);
    });
  }

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AssessedByModelCopyWith<$Res>? get assessedBy {
    if (_value.assessedBy == null) {
      return null;
    }

    return $AssessedByModelCopyWith<$Res>(_value.assessedBy!, (value) {
      return _then(_value.copyWith(assessedBy: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuestionModelImplCopyWith<$Res>
    implements $QuestionModelCopyWith<$Res> {
  factory _$$QuestionModelImplCopyWith(
    _$QuestionModelImpl value,
    $Res Function(_$QuestionModelImpl) then,
  ) = __$$QuestionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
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
  });

  @override
  $ArticleModelCopyWith<$Res>? get article;
  @override
  $CategoryModelCopyWith<$Res>? get category;
  @override
  $SectionModelCopyWith<$Res>? get section;
  @override
  $AssessedByModelCopyWith<$Res>? get assessedBy;
}

/// @nodoc
class __$$QuestionModelImplCopyWithImpl<$Res>
    extends _$QuestionModelCopyWithImpl<$Res, _$QuestionModelImpl>
    implements _$$QuestionModelImplCopyWith<$Res> {
  __$$QuestionModelImplCopyWithImpl(
    _$QuestionModelImpl _value,
    $Res Function(_$QuestionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? active = freezed,
    Object? areOptionsAppropriate = freezed,
    Object? assessedAt = freezed,
    Object? batchNumber = freezed,
    Object? batchQuestionNumber = freezed,
    Object? createdAt = freezed,
    Object? createdBy = freezed,
    Object? difficulty = freezed,
    Object? generalExplanation = freezed,
    Object? hint = freezed,
    Object? id = freezed,
    Object? imageUrls = freezed,
    Object? isCorrectAnswerValid = freezed,
    Object? isDifficultyAccurate = freezed,
    Object? isPremium = freezed,
    Object? isQualityAcceptable = freezed,
    Object? needsModification = freezed,
    Object? notes = freezed,
    Object? options = freezed,
    Object? questionAssessment = freezed,
    Object? questionNumber = freezed,
    Object? status = freezed,
    Object? text = freezed,
    Object? updatedAt = freezed,
    Object? article = freezed,
    Object? category = freezed,
    Object? section = freezed,
    Object? assessedBy = freezed,
  }) {
    return _then(
      _$QuestionModelImpl(
        active: freezed == active
            ? _value.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool?,
        areOptionsAppropriate: freezed == areOptionsAppropriate
            ? _value.areOptionsAppropriate
            : areOptionsAppropriate // ignore: cast_nullable_to_non_nullable
                  as bool?,
        assessedAt: freezed == assessedAt
            ? _value.assessedAt
            : assessedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        batchNumber: freezed == batchNumber
            ? _value.batchNumber
            : batchNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        batchQuestionNumber: freezed == batchQuestionNumber
            ? _value.batchQuestionNumber
            : batchQuestionNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdBy: freezed == createdBy
            ? _value.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        difficulty: freezed == difficulty
            ? _value.difficulty
            : difficulty // ignore: cast_nullable_to_non_nullable
                  as String?,
        generalExplanation: freezed == generalExplanation
            ? _value.generalExplanation
            : generalExplanation // ignore: cast_nullable_to_non_nullable
                  as String?,
        hint: freezed == hint
            ? _value.hint
            : hint // ignore: cast_nullable_to_non_nullable
                  as String?,
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        imageUrls: freezed == imageUrls
            ? _value._imageUrls
            : imageUrls // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        isCorrectAnswerValid: freezed == isCorrectAnswerValid
            ? _value.isCorrectAnswerValid
            : isCorrectAnswerValid // ignore: cast_nullable_to_non_nullable
                  as bool?,
        isDifficultyAccurate: freezed == isDifficultyAccurate
            ? _value.isDifficultyAccurate
            : isDifficultyAccurate // ignore: cast_nullable_to_non_nullable
                  as bool?,
        isPremium: freezed == isPremium
            ? _value.isPremium
            : isPremium // ignore: cast_nullable_to_non_nullable
                  as bool?,
        isQualityAcceptable: freezed == isQualityAcceptable
            ? _value.isQualityAcceptable
            : isQualityAcceptable // ignore: cast_nullable_to_non_nullable
                  as bool?,
        needsModification: freezed == needsModification
            ? _value.needsModification
            : needsModification // ignore: cast_nullable_to_non_nullable
                  as bool?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        options: freezed == options
            ? _value._options
            : options // ignore: cast_nullable_to_non_nullable
                  as List<OptionModel>?,
        questionAssessment: freezed == questionAssessment
            ? _value.questionAssessment
            : questionAssessment // ignore: cast_nullable_to_non_nullable
                  as String?,
        questionNumber: freezed == questionNumber
            ? _value.questionNumber
            : questionNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        text: freezed == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        article: freezed == article
            ? _value.article
            : article // ignore: cast_nullable_to_non_nullable
                  as ArticleModel?,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as CategoryModel?,
        section: freezed == section
            ? _value.section
            : section // ignore: cast_nullable_to_non_nullable
                  as SectionModel?,
        assessedBy: freezed == assessedBy
            ? _value.assessedBy
            : assessedBy // ignore: cast_nullable_to_non_nullable
                  as AssessedByModel?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuestionModelImpl implements _QuestionModel {
  _$QuestionModelImpl({
    this.active,
    this.areOptionsAppropriate,
    this.assessedAt,
    this.batchNumber,
    this.batchQuestionNumber,
    this.createdAt,
    this.createdBy,
    this.difficulty,
    this.generalExplanation,
    this.hint,
    this.id,
    final List<String>? imageUrls,
    this.isCorrectAnswerValid,
    this.isDifficultyAccurate,
    this.isPremium,
    this.isQualityAcceptable,
    this.needsModification,
    this.notes,
    final List<OptionModel>? options,
    this.questionAssessment,
    this.questionNumber,
    this.status,
    this.text,
    this.updatedAt,
    this.article,
    this.category,
    this.section,
    this.assessedBy,
  }) : _imageUrls = imageUrls,
       _options = options;

  factory _$QuestionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuestionModelImplFromJson(json);

  @override
  final bool? active;
  @override
  final bool? areOptionsAppropriate;
  @override
  final String? assessedAt;
  @override
  final String? batchNumber;
  @override
  final String? batchQuestionNumber;
  @override
  final String? createdAt;
  @override
  final String? createdBy;
  @override
  final String? difficulty;
  @override
  final String? generalExplanation;
  @override
  final String? hint;
  @override
  final dynamic id;
  final List<String>? _imageUrls;
  @override
  List<String>? get imageUrls {
    final value = _imageUrls;
    if (value == null) return null;
    if (_imageUrls is EqualUnmodifiableListView) return _imageUrls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final bool? isCorrectAnswerValid;
  @override
  final bool? isDifficultyAccurate;
  @override
  final bool? isPremium;
  @override
  final bool? isQualityAcceptable;
  @override
  final bool? needsModification;
  @override
  final String? notes;
  final List<OptionModel>? _options;
  @override
  List<OptionModel>? get options {
    final value = _options;
    if (value == null) return null;
    if (_options is EqualUnmodifiableListView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? questionAssessment;
  @override
  final String? questionNumber;
  @override
  final String? status;
  @override
  final String? text;
  @override
  final String? updatedAt;
  @override
  final ArticleModel? article;
  @override
  final CategoryModel? category;
  @override
  final SectionModel? section;
  @override
  final AssessedByModel? assessedBy;

  @override
  String toString() {
    return 'QuestionModel(active: $active, areOptionsAppropriate: $areOptionsAppropriate, assessedAt: $assessedAt, batchNumber: $batchNumber, batchQuestionNumber: $batchQuestionNumber, createdAt: $createdAt, createdBy: $createdBy, difficulty: $difficulty, generalExplanation: $generalExplanation, hint: $hint, id: $id, imageUrls: $imageUrls, isCorrectAnswerValid: $isCorrectAnswerValid, isDifficultyAccurate: $isDifficultyAccurate, isPremium: $isPremium, isQualityAcceptable: $isQualityAcceptable, needsModification: $needsModification, notes: $notes, options: $options, questionAssessment: $questionAssessment, questionNumber: $questionNumber, status: $status, text: $text, updatedAt: $updatedAt, article: $article, category: $category, section: $section, assessedBy: $assessedBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionModelImpl &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.areOptionsAppropriate, areOptionsAppropriate) ||
                other.areOptionsAppropriate == areOptionsAppropriate) &&
            (identical(other.assessedAt, assessedAt) ||
                other.assessedAt == assessedAt) &&
            (identical(other.batchNumber, batchNumber) ||
                other.batchNumber == batchNumber) &&
            (identical(other.batchQuestionNumber, batchQuestionNumber) ||
                other.batchQuestionNumber == batchQuestionNumber) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.difficulty, difficulty) ||
                other.difficulty == difficulty) &&
            (identical(other.generalExplanation, generalExplanation) ||
                other.generalExplanation == generalExplanation) &&
            (identical(other.hint, hint) || other.hint == hint) &&
            const DeepCollectionEquality().equals(other.id, id) &&
            const DeepCollectionEquality().equals(
              other._imageUrls,
              _imageUrls,
            ) &&
            (identical(other.isCorrectAnswerValid, isCorrectAnswerValid) ||
                other.isCorrectAnswerValid == isCorrectAnswerValid) &&
            (identical(other.isDifficultyAccurate, isDifficultyAccurate) ||
                other.isDifficultyAccurate == isDifficultyAccurate) &&
            (identical(other.isPremium, isPremium) ||
                other.isPremium == isPremium) &&
            (identical(other.isQualityAcceptable, isQualityAcceptable) ||
                other.isQualityAcceptable == isQualityAcceptable) &&
            (identical(other.needsModification, needsModification) ||
                other.needsModification == needsModification) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other._options, _options) &&
            (identical(other.questionAssessment, questionAssessment) ||
                other.questionAssessment == questionAssessment) &&
            (identical(other.questionNumber, questionNumber) ||
                other.questionNumber == questionNumber) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.article, article) || other.article == article) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.section, section) || other.section == section) &&
            (identical(other.assessedBy, assessedBy) ||
                other.assessedBy == assessedBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    active,
    areOptionsAppropriate,
    assessedAt,
    batchNumber,
    batchQuestionNumber,
    createdAt,
    createdBy,
    difficulty,
    generalExplanation,
    hint,
    const DeepCollectionEquality().hash(id),
    const DeepCollectionEquality().hash(_imageUrls),
    isCorrectAnswerValid,
    isDifficultyAccurate,
    isPremium,
    isQualityAcceptable,
    needsModification,
    notes,
    const DeepCollectionEquality().hash(_options),
    questionAssessment,
    questionNumber,
    status,
    text,
    updatedAt,
    article,
    category,
    section,
    assessedBy,
  ]);

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionModelImplCopyWith<_$QuestionModelImpl> get copyWith =>
      __$$QuestionModelImplCopyWithImpl<_$QuestionModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuestionModelImplToJson(this);
  }
}

abstract class _QuestionModel implements QuestionModel {
  factory _QuestionModel({
    final bool? active,
    final bool? areOptionsAppropriate,
    final String? assessedAt,
    final String? batchNumber,
    final String? batchQuestionNumber,
    final String? createdAt,
    final String? createdBy,
    final String? difficulty,
    final String? generalExplanation,
    final String? hint,
    final dynamic id,
    final List<String>? imageUrls,
    final bool? isCorrectAnswerValid,
    final bool? isDifficultyAccurate,
    final bool? isPremium,
    final bool? isQualityAcceptable,
    final bool? needsModification,
    final String? notes,
    final List<OptionModel>? options,
    final String? questionAssessment,
    final String? questionNumber,
    final String? status,
    final String? text,
    final String? updatedAt,
    final ArticleModel? article,
    final CategoryModel? category,
    final SectionModel? section,
    final AssessedByModel? assessedBy,
  }) = _$QuestionModelImpl;

  factory _QuestionModel.fromJson(Map<String, dynamic> json) =
      _$QuestionModelImpl.fromJson;

  @override
  bool? get active;
  @override
  bool? get areOptionsAppropriate;
  @override
  String? get assessedAt;
  @override
  String? get batchNumber;
  @override
  String? get batchQuestionNumber;
  @override
  String? get createdAt;
  @override
  String? get createdBy;
  @override
  String? get difficulty;
  @override
  String? get generalExplanation;
  @override
  String? get hint;
  @override
  dynamic get id;
  @override
  List<String>? get imageUrls;
  @override
  bool? get isCorrectAnswerValid;
  @override
  bool? get isDifficultyAccurate;
  @override
  bool? get isPremium;
  @override
  bool? get isQualityAcceptable;
  @override
  bool? get needsModification;
  @override
  String? get notes;
  @override
  List<OptionModel>? get options;
  @override
  String? get questionAssessment;
  @override
  String? get questionNumber;
  @override
  String? get status;
  @override
  String? get text;
  @override
  String? get updatedAt;
  @override
  ArticleModel? get article;
  @override
  CategoryModel? get category;
  @override
  SectionModel? get section;
  @override
  AssessedByModel? get assessedBy;

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuestionModelImplCopyWith<_$QuestionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ArticleModel _$ArticleModelFromJson(Map<String, dynamic> json) {
  return _ArticleModel.fromJson(json);
}

/// @nodoc
mixin _$ArticleModel {
  bool? get active => throw _privateConstructorUsedError;
  String? get articleText => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  dynamic get id => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ArticleModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ArticleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ArticleModelCopyWith<ArticleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ArticleModelCopyWith<$Res> {
  factory $ArticleModelCopyWith(
    ArticleModel value,
    $Res Function(ArticleModel) then,
  ) = _$ArticleModelCopyWithImpl<$Res, ArticleModel>;
  @useResult
  $Res call({
    bool? active,
    String? articleText,
    String? createdAt,
    dynamic id,
    String? updatedAt,
  });
}

/// @nodoc
class _$ArticleModelCopyWithImpl<$Res, $Val extends ArticleModel>
    implements $ArticleModelCopyWith<$Res> {
  _$ArticleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ArticleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? active = freezed,
    Object? articleText = freezed,
    Object? createdAt = freezed,
    Object? id = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            active: freezed == active
                ? _value.active
                : active // ignore: cast_nullable_to_non_nullable
                      as bool?,
            articleText: freezed == articleText
                ? _value.articleText
                : articleText // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ArticleModelImplCopyWith<$Res>
    implements $ArticleModelCopyWith<$Res> {
  factory _$$ArticleModelImplCopyWith(
    _$ArticleModelImpl value,
    $Res Function(_$ArticleModelImpl) then,
  ) = __$$ArticleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool? active,
    String? articleText,
    String? createdAt,
    dynamic id,
    String? updatedAt,
  });
}

/// @nodoc
class __$$ArticleModelImplCopyWithImpl<$Res>
    extends _$ArticleModelCopyWithImpl<$Res, _$ArticleModelImpl>
    implements _$$ArticleModelImplCopyWith<$Res> {
  __$$ArticleModelImplCopyWithImpl(
    _$ArticleModelImpl _value,
    $Res Function(_$ArticleModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ArticleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? active = freezed,
    Object? articleText = freezed,
    Object? createdAt = freezed,
    Object? id = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$ArticleModelImpl(
        active: freezed == active
            ? _value.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool?,
        articleText: freezed == articleText
            ? _value.articleText
            : articleText // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ArticleModelImpl implements _ArticleModel {
  _$ArticleModelImpl({
    this.active,
    this.articleText,
    this.createdAt,
    this.id,
    this.updatedAt,
  });

  factory _$ArticleModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ArticleModelImplFromJson(json);

  @override
  final bool? active;
  @override
  final String? articleText;
  @override
  final String? createdAt;
  @override
  final dynamic id;
  @override
  final String? updatedAt;

  @override
  String toString() {
    return 'ArticleModel(active: $active, articleText: $articleText, createdAt: $createdAt, id: $id, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ArticleModelImpl &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.articleText, articleText) ||
                other.articleText == articleText) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.id, id) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    active,
    articleText,
    createdAt,
    const DeepCollectionEquality().hash(id),
    updatedAt,
  );

  /// Create a copy of ArticleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ArticleModelImplCopyWith<_$ArticleModelImpl> get copyWith =>
      __$$ArticleModelImplCopyWithImpl<_$ArticleModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ArticleModelImplToJson(this);
  }
}

abstract class _ArticleModel implements ArticleModel {
  factory _ArticleModel({
    final bool? active,
    final String? articleText,
    final String? createdAt,
    final dynamic id,
    final String? updatedAt,
  }) = _$ArticleModelImpl;

  factory _ArticleModel.fromJson(Map<String, dynamic> json) =
      _$ArticleModelImpl.fromJson;

  @override
  bool? get active;
  @override
  String? get articleText;
  @override
  String? get createdAt;
  @override
  dynamic get id;
  @override
  String? get updatedAt;

  /// Create a copy of ArticleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ArticleModelImplCopyWith<_$ArticleModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SectionModel _$SectionModelFromJson(Map<String, dynamic> json) {
  return _SectionModel.fromJson(json);
}

/// @nodoc
mixin _$SectionModel {
  bool? get active => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get iconUrl => throw _privateConstructorUsedError;
  dynamic get id => throw _privateConstructorUsedError;
  List<String>? get imageUrls => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this SectionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SectionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SectionModelCopyWith<SectionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SectionModelCopyWith<$Res> {
  factory $SectionModelCopyWith(
    SectionModel value,
    $Res Function(SectionModel) then,
  ) = _$SectionModelCopyWithImpl<$Res, SectionModel>;
  @useResult
  $Res call({
    bool? active,
    String? createdAt,
    String? description,
    String? iconUrl,
    dynamic id,
    List<String>? imageUrls,
    String? name,
    String? updatedAt,
  });
}

/// @nodoc
class _$SectionModelCopyWithImpl<$Res, $Val extends SectionModel>
    implements $SectionModelCopyWith<$Res> {
  _$SectionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SectionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? active = freezed,
    Object? createdAt = freezed,
    Object? description = freezed,
    Object? iconUrl = freezed,
    Object? id = freezed,
    Object? imageUrls = freezed,
    Object? name = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            active: freezed == active
                ? _value.active
                : active // ignore: cast_nullable_to_non_nullable
                      as bool?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            iconUrl: freezed == iconUrl
                ? _value.iconUrl
                : iconUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            imageUrls: freezed == imageUrls
                ? _value.imageUrls
                : imageUrls // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SectionModelImplCopyWith<$Res>
    implements $SectionModelCopyWith<$Res> {
  factory _$$SectionModelImplCopyWith(
    _$SectionModelImpl value,
    $Res Function(_$SectionModelImpl) then,
  ) = __$$SectionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool? active,
    String? createdAt,
    String? description,
    String? iconUrl,
    dynamic id,
    List<String>? imageUrls,
    String? name,
    String? updatedAt,
  });
}

/// @nodoc
class __$$SectionModelImplCopyWithImpl<$Res>
    extends _$SectionModelCopyWithImpl<$Res, _$SectionModelImpl>
    implements _$$SectionModelImplCopyWith<$Res> {
  __$$SectionModelImplCopyWithImpl(
    _$SectionModelImpl _value,
    $Res Function(_$SectionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SectionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? active = freezed,
    Object? createdAt = freezed,
    Object? description = freezed,
    Object? iconUrl = freezed,
    Object? id = freezed,
    Object? imageUrls = freezed,
    Object? name = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$SectionModelImpl(
        active: freezed == active
            ? _value.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        iconUrl: freezed == iconUrl
            ? _value.iconUrl
            : iconUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        imageUrls: freezed == imageUrls
            ? _value._imageUrls
            : imageUrls // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SectionModelImpl implements _SectionModel {
  _$SectionModelImpl({
    this.active,
    this.createdAt,
    this.description,
    this.iconUrl,
    this.id,
    final List<String>? imageUrls,
    this.name,
    this.updatedAt,
  }) : _imageUrls = imageUrls;

  factory _$SectionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SectionModelImplFromJson(json);

  @override
  final bool? active;
  @override
  final String? createdAt;
  @override
  final String? description;
  @override
  final String? iconUrl;
  @override
  final dynamic id;
  final List<String>? _imageUrls;
  @override
  List<String>? get imageUrls {
    final value = _imageUrls;
    if (value == null) return null;
    if (_imageUrls is EqualUnmodifiableListView) return _imageUrls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? name;
  @override
  final String? updatedAt;

  @override
  String toString() {
    return 'SectionModel(active: $active, createdAt: $createdAt, description: $description, iconUrl: $iconUrl, id: $id, imageUrls: $imageUrls, name: $name, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SectionModelImpl &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl) &&
            const DeepCollectionEquality().equals(other.id, id) &&
            const DeepCollectionEquality().equals(
              other._imageUrls,
              _imageUrls,
            ) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    active,
    createdAt,
    description,
    iconUrl,
    const DeepCollectionEquality().hash(id),
    const DeepCollectionEquality().hash(_imageUrls),
    name,
    updatedAt,
  );

  /// Create a copy of SectionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SectionModelImplCopyWith<_$SectionModelImpl> get copyWith =>
      __$$SectionModelImplCopyWithImpl<_$SectionModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SectionModelImplToJson(this);
  }
}

abstract class _SectionModel implements SectionModel {
  factory _SectionModel({
    final bool? active,
    final String? createdAt,
    final String? description,
    final String? iconUrl,
    final dynamic id,
    final List<String>? imageUrls,
    final String? name,
    final String? updatedAt,
  }) = _$SectionModelImpl;

  factory _SectionModel.fromJson(Map<String, dynamic> json) =
      _$SectionModelImpl.fromJson;

  @override
  bool? get active;
  @override
  String? get createdAt;
  @override
  String? get description;
  @override
  String? get iconUrl;
  @override
  dynamic get id;
  @override
  List<String>? get imageUrls;
  @override
  String? get name;
  @override
  String? get updatedAt;

  /// Create a copy of SectionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SectionModelImplCopyWith<_$SectionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AssessedByModel _$AssessedByModelFromJson(Map<String, dynamic> json) {
  return _AssessedByModel.fromJson(json);
}

/// @nodoc
mixin _$AssessedByModel {
  bool? get active => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  dynamic get id => throw _privateConstructorUsedError;
  bool? get isAdmin => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get password => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this AssessedByModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AssessedByModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AssessedByModelCopyWith<AssessedByModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssessedByModelCopyWith<$Res> {
  factory $AssessedByModelCopyWith(
    AssessedByModel value,
    $Res Function(AssessedByModel) then,
  ) = _$AssessedByModelCopyWithImpl<$Res, AssessedByModel>;
  @useResult
  $Res call({
    bool? active,
    String? createdAt,
    String? email,
    dynamic id,
    bool? isAdmin,
    String? name,
    String? password,
    String? updatedAt,
  });
}

/// @nodoc
class _$AssessedByModelCopyWithImpl<$Res, $Val extends AssessedByModel>
    implements $AssessedByModelCopyWith<$Res> {
  _$AssessedByModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AssessedByModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? active = freezed,
    Object? createdAt = freezed,
    Object? email = freezed,
    Object? id = freezed,
    Object? isAdmin = freezed,
    Object? name = freezed,
    Object? password = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            active: freezed == active
                ? _value.active
                : active // ignore: cast_nullable_to_non_nullable
                      as bool?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            isAdmin: freezed == isAdmin
                ? _value.isAdmin
                : isAdmin // ignore: cast_nullable_to_non_nullable
                      as bool?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            password: freezed == password
                ? _value.password
                : password // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AssessedByModelImplCopyWith<$Res>
    implements $AssessedByModelCopyWith<$Res> {
  factory _$$AssessedByModelImplCopyWith(
    _$AssessedByModelImpl value,
    $Res Function(_$AssessedByModelImpl) then,
  ) = __$$AssessedByModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool? active,
    String? createdAt,
    String? email,
    dynamic id,
    bool? isAdmin,
    String? name,
    String? password,
    String? updatedAt,
  });
}

/// @nodoc
class __$$AssessedByModelImplCopyWithImpl<$Res>
    extends _$AssessedByModelCopyWithImpl<$Res, _$AssessedByModelImpl>
    implements _$$AssessedByModelImplCopyWith<$Res> {
  __$$AssessedByModelImplCopyWithImpl(
    _$AssessedByModelImpl _value,
    $Res Function(_$AssessedByModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AssessedByModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? active = freezed,
    Object? createdAt = freezed,
    Object? email = freezed,
    Object? id = freezed,
    Object? isAdmin = freezed,
    Object? name = freezed,
    Object? password = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$AssessedByModelImpl(
        active: freezed == active
            ? _value.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        isAdmin: freezed == isAdmin
            ? _value.isAdmin
            : isAdmin // ignore: cast_nullable_to_non_nullable
                  as bool?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        password: freezed == password
            ? _value.password
            : password // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AssessedByModelImpl implements _AssessedByModel {
  _$AssessedByModelImpl({
    this.active,
    this.createdAt,
    this.email,
    this.id,
    this.isAdmin,
    this.name,
    this.password,
    this.updatedAt,
  });

  factory _$AssessedByModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AssessedByModelImplFromJson(json);

  @override
  final bool? active;
  @override
  final String? createdAt;
  @override
  final String? email;
  @override
  final dynamic id;
  @override
  final bool? isAdmin;
  @override
  final String? name;
  @override
  final String? password;
  @override
  final String? updatedAt;

  @override
  String toString() {
    return 'AssessedByModel(active: $active, createdAt: $createdAt, email: $email, id: $id, isAdmin: $isAdmin, name: $name, password: $password, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssessedByModelImpl &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.email, email) || other.email == email) &&
            const DeepCollectionEquality().equals(other.id, id) &&
            (identical(other.isAdmin, isAdmin) || other.isAdmin == isAdmin) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    active,
    createdAt,
    email,
    const DeepCollectionEquality().hash(id),
    isAdmin,
    name,
    password,
    updatedAt,
  );

  /// Create a copy of AssessedByModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssessedByModelImplCopyWith<_$AssessedByModelImpl> get copyWith =>
      __$$AssessedByModelImplCopyWithImpl<_$AssessedByModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AssessedByModelImplToJson(this);
  }
}

abstract class _AssessedByModel implements AssessedByModel {
  factory _AssessedByModel({
    final bool? active,
    final String? createdAt,
    final String? email,
    final dynamic id,
    final bool? isAdmin,
    final String? name,
    final String? password,
    final String? updatedAt,
  }) = _$AssessedByModelImpl;

  factory _AssessedByModel.fromJson(Map<String, dynamic> json) =
      _$AssessedByModelImpl.fromJson;

  @override
  bool? get active;
  @override
  String? get createdAt;
  @override
  String? get email;
  @override
  dynamic get id;
  @override
  bool? get isAdmin;
  @override
  String? get name;
  @override
  String? get password;
  @override
  String? get updatedAt;

  /// Create a copy of AssessedByModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssessedByModelImplCopyWith<_$AssessedByModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OptionModel _$OptionModelFromJson(Map<String, dynamic> json) {
  return _OptionModel.fromJson(json);
}

/// @nodoc
mixin _$OptionModel {
  dynamic get id => throw _privateConstructorUsedError;
  String? get text => throw _privateConstructorUsedError;
  bool? get isCorrect => throw _privateConstructorUsedError;
  String? get explanation => throw _privateConstructorUsedError;

  /// Serializes this OptionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OptionModelCopyWith<OptionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OptionModelCopyWith<$Res> {
  factory $OptionModelCopyWith(
    OptionModel value,
    $Res Function(OptionModel) then,
  ) = _$OptionModelCopyWithImpl<$Res, OptionModel>;
  @useResult
  $Res call({dynamic id, String? text, bool? isCorrect, String? explanation});
}

/// @nodoc
class _$OptionModelCopyWithImpl<$Res, $Val extends OptionModel>
    implements $OptionModelCopyWith<$Res> {
  _$OptionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? text = freezed,
    Object? isCorrect = freezed,
    Object? explanation = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            text: freezed == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String?,
            isCorrect: freezed == isCorrect
                ? _value.isCorrect
                : isCorrect // ignore: cast_nullable_to_non_nullable
                      as bool?,
            explanation: freezed == explanation
                ? _value.explanation
                : explanation // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$OptionModelImplCopyWith<$Res>
    implements $OptionModelCopyWith<$Res> {
  factory _$$OptionModelImplCopyWith(
    _$OptionModelImpl value,
    $Res Function(_$OptionModelImpl) then,
  ) = __$$OptionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({dynamic id, String? text, bool? isCorrect, String? explanation});
}

/// @nodoc
class __$$OptionModelImplCopyWithImpl<$Res>
    extends _$OptionModelCopyWithImpl<$Res, _$OptionModelImpl>
    implements _$$OptionModelImplCopyWith<$Res> {
  __$$OptionModelImplCopyWithImpl(
    _$OptionModelImpl _value,
    $Res Function(_$OptionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of OptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? text = freezed,
    Object? isCorrect = freezed,
    Object? explanation = freezed,
  }) {
    return _then(
      _$OptionModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        text: freezed == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String?,
        isCorrect: freezed == isCorrect
            ? _value.isCorrect
            : isCorrect // ignore: cast_nullable_to_non_nullable
                  as bool?,
        explanation: freezed == explanation
            ? _value.explanation
            : explanation // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OptionModelImpl implements _OptionModel {
  _$OptionModelImpl({this.id, this.text, this.isCorrect, this.explanation});

  factory _$OptionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$OptionModelImplFromJson(json);

  @override
  final dynamic id;
  @override
  final String? text;
  @override
  final bool? isCorrect;
  @override
  final String? explanation;

  @override
  String toString() {
    return 'OptionModel(id: $id, text: $text, isCorrect: $isCorrect, explanation: $explanation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OptionModelImpl &&
            const DeepCollectionEquality().equals(other.id, id) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.isCorrect, isCorrect) ||
                other.isCorrect == isCorrect) &&
            (identical(other.explanation, explanation) ||
                other.explanation == explanation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(id),
    text,
    isCorrect,
    explanation,
  );

  /// Create a copy of OptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OptionModelImplCopyWith<_$OptionModelImpl> get copyWith =>
      __$$OptionModelImplCopyWithImpl<_$OptionModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OptionModelImplToJson(this);
  }
}

abstract class _OptionModel implements OptionModel {
  factory _OptionModel({
    final dynamic id,
    final String? text,
    final bool? isCorrect,
    final String? explanation,
  }) = _$OptionModelImpl;

  factory _OptionModel.fromJson(Map<String, dynamic> json) =
      _$OptionModelImpl.fromJson;

  @override
  dynamic get id;
  @override
  String? get text;
  @override
  bool? get isCorrect;
  @override
  String? get explanation;

  /// Create a copy of OptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OptionModelImplCopyWith<_$OptionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
