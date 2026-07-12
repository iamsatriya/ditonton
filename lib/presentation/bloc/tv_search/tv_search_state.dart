import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:equatable/equatable.dart';

class TvSearchState extends Equatable {
  final RequestState status;
  final List<Tv> searchResult;
  final String message;

  const TvSearchState({
    this.status = RequestState.Empty,
    this.searchResult = const [],
    this.message = '',
  });

  TvSearchState copyWith({
    RequestState? status,
    List<Tv>? searchResult,
    String? message,
  }) {
    return TvSearchState(
      status: status ?? this.status,
      searchResult: searchResult ?? this.searchResult,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, searchResult, message];
}
