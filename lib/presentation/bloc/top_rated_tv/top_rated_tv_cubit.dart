import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';
import 'package:ditonton/presentation/bloc/top_rated_tv/top_rated_tv_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TopRatedTvCubit extends Cubit<TopRatedTvState> {
  final GetTopRatedTv getTopRatedTv;

  TopRatedTvCubit({required this.getTopRatedTv})
      : super(const TopRatedTvState());

  Future<void> fetchTopRatedTvShow() async {
    emit(state.copyWith(status: RequestState.Loading));

    final result = await getTopRatedTv.execute();

    result.fold(
      (failure) {
        emit(state.copyWith(
          status: RequestState.Error,
          message: failure.message,
        ));
      },
      (moviesData) {
        emit(state.copyWith(
          status: RequestState.Loaded,
          tvs: moviesData,
        ));
      },
    );
  }
}
