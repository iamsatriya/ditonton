import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_watchlist_tv.dart';
import 'package:ditonton/presentation/bloc/watchlist_tv/watchlist_tv_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WatchlistTvCubit extends Cubit<WatchlistTvState> {
  final GetWatchlistTvShow getWatchlistTvShow;

  WatchlistTvCubit({required this.getWatchlistTvShow})
      : super(const WatchlistTvState());

  Future<void> fetchWatchlistTvShow() async {
    emit(state.copyWith(status: RequestState.Loading));

    final result = await getWatchlistTvShow.execute();
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: RequestState.Error,
          message: failure.message,
        ));
      },
      (tvData) {
        emit(state.copyWith(
          status: RequestState.Loaded,
          watchlistTvShow: tvData,
        ));
      },
    );
  }
}
