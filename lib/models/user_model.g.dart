// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      name: json['name'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      gender: json['gender'] as String?,
      id: json['id'],
      active: json['active'] as bool?,
      email: json['email'] as String?,
      emailVerified: json['emailVerified'] as bool?,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'mobileNumber': instance.mobileNumber,
      'gender': instance.gender,
      'id': instance.id,
      'active': instance.active,
      'email': instance.email,
      'emailVerified': instance.emailVerified,
    };
