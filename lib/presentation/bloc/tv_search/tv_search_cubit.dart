import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/search_tv.dart';
import 'package:ditonton/presentation/bloc/tv_search/tv_search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TvSearchCubit extends Cubit<TvSearchState> {
  final SearchTv searchTv;

  TvSearchCubit({required this.searchTv}) : super(const TvSearchState());

  Future<void> fetchSearchTvShow(String query) async {
    // message is cleared here (unlike MovieSearchCubit) to match the
    // original TvSearchNotifier's behavior — intentional asymmetry, not a bug.
    emit(state.copyWith(status: RequestState.Loading, message: ''));

    final result = await searchTv.execute(query);
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: RequestState.Error,
          message: failure.message,
        ));
      },
      (data) {
        emit(state.copyWith(
          status: RequestState.Loaded,
          searchResult: data,
        ));
      },
    );
  }

  void resetSearchTvShow() {
    emit(const TvSearchState());
  }
}
