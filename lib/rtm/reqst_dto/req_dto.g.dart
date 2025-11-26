// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'req_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RtmRequestDto _$RtmRequestDtoFromJson(Map<String, dynamic> json) =>
    _RtmRequestDto(
      task: json['task'] as String,
      value: json['value'] as String,
      agentId: json['agentId'] as String,
    );

Map<String, dynamic> _$RtmRequestDtoToJson(_RtmRequestDto instance) =>
    <String, dynamic>{
      'task': instance.task,
      'value': instance.value,
      'agentId': instance.agentId,
    };
