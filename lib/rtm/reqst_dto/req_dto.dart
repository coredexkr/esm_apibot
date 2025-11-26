import 'package:freezed_annotation/freezed_annotation.dart';

part 'req_dto.freezed.dart';
part 'req_dto.g.dart';

@freezed
abstract class RtmRequestDto with _$RtmRequestDto{
	const RtmRequestDto._();

	const factory RtmRequestDto({
		required String task,
		required String value,
		required String agentId,
	}) = _RtmRequestDto;

	factory RtmRequestDto.fromJson(Map<String, dynamic> json) => _$RtmRequestDtoFromJson(json);

	bool get isValid =>
			task.trim().isNotEmpty &&
			value.trim().isNotEmpty &&
			agentId.trim().isNotEmpty;

	String? get error {
		if (task.trim().isEmpty)		return 'type 필수항목입니다';
		if (value.trim().isEmpty)		return 'value 필수항목입니다';
		if (agentId.trim().isEmpty)	return 'agentId 필수항목입니다';
		return null;
	}
}