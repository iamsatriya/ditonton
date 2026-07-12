import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_popular_tv.dart';
import 'package:ditonton/presentation/bloc/popular_tv/popular_tv_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PopularTvCubit extends Cubit<PopularTvState> {
  final GetPopularTv getPopularTv;

  PopularTvCubit({required this.getPopularTv}) : super(const PopularTvState());

  Future<void> fetchPopularTvShow() async {
    emit(state.copyWith(status: RequestState.Loading, message: ''));

    final result = await getPopularTv.execute();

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
          tvs: tvData,
        ));
      },
    );
  }
}
