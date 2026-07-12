import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_now_playing_tv.dart';
import 'package:ditonton/presentation/bloc/now_playing_tv/now_playing_tv_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NowPlayingTvCubit extends Cubit<NowPlayingTvState> {
  final GetNowPlayingTv getNowPlayingTv;

  NowPlayingTvCubit({required this.getNowPlayingTv})
      : super(const NowPlayingTvState());

  Future<void> fetchNowPlayingTvShow() async {
    emit(state.copyWith(status: RequestState.Loading));

    final result = await getNowPlayingTv.execute();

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
