import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_now_playing_tv.dart';
import 'package:ditonton/domain/usecases/get_popular_tv.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';
import 'package:ditonton/presentation/bloc/tv_list/tv_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TvListCubit extends Cubit<TvListState> {
  final GetNowPlayingTv getNowPlayingTv;
  final GetTopRatedTv getTopRatedTv;
  final GetPopularTv getPopularTv;

  TvListCubit({
    required this.getNowPlayingTv,
    required this.getTopRatedTv,
    required this.getPopularTv,
  }) : super(const TvListState());

  Future<void> fetchNowPlayingTv() async {
    emit(state.copyWith(
      nowPlayingState: RequestState.Loading,
      message: '',
    ));

    final result = await getNowPlayingTv.execute();
    result.fold(
      (failure) {
        emit(state.copyWith(
          nowPlayingState: RequestState.Error,
          message: failure.message,
        ));
      },
      (tvData) {
        emit(state.copyWith(
          nowPlayingState: RequestState.Loaded,
          nowPlayingTvShow: tvData,
        ));
      },
    );
  }

  Future<void> fetchTopRatedTv() async {
    emit(state.copyWith(
      topRatedState: RequestState.Loading,
      message: '',
    ));

    final result = await getTopRatedTv.execute();
    result.fold(
      (failure) {
        emit(state.copyWith(
          topRatedState: RequestState.Error,
          message: failure.message,
        ));
      },
      (tvData) {
        emit(state.copyWith(
          topRatedState: RequestState.Loaded,
          topRatedTvShow: tvData,
        ));
      },
    );
  }

  Future<void> fetchPopularTv() async {
    emit(state.copyWith(
      popularState: RequestState.Loading,
      message: '',
    ));

    final result = await getPopularTv.execute();
    result.fold(
      (failure) {
        emit(state.copyWith(
          popularState: RequestState.Error,
          message: failure.message,
        ));
      },
      (tvData) {
        emit(state.copyWith(
          popularState: RequestState.Loaded,
          popularTvShow: tvData,
        ));
      },
    );
  }
}
