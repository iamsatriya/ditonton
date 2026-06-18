import 'package:ditonton/data/models/tv_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'tv_response.freezed.dart';
part 'tv_response.g.dart';

@freezed
abstract class TvResponse with _$TvResponse {
  const factory TvResponse({
    @JsonKey(name: 'results') required List<TvModel> tvList,
  }) = _TvResponse;

  factory TvResponse.fromJson(Map<String, dynamic> json) =>
      _$TvResponseFromJson(json);
}
