import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:equatable/equatable.dart';

class PopularTvState extends Equatable {
  final RequestState status;
  final List<Tv> tvs;
  final String message;

  const PopularTvState({
    this.status = RequestState.Empty,
    this.tvs = const [],
    this.message = '',
  });

  PopularTvState copyWith({
    RequestState? status,
    List<Tv>? tvs,
    String? message,
  }) {
    return PopularTvState(
      status: status ?? this.status,
      tvs: tvs ?? this.tvs,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, tvs, message];
}
