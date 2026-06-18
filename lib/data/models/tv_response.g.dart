// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tv_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TvResponse _$TvResponseFromJson(Map<String, dynamic> json) => _TvResponse(
      tvList: (json['results'] as List<dynamic>)
          .map((e) => TvModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TvResponseToJson(_TvResponse instance) =>
    <String, dynamic>{
      'results': instance.tvList,
    };
