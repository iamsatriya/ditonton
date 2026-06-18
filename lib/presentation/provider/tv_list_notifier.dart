import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/get_now_playing_tv.dart';
import 'package:ditonton/domain/usecases/get_popular_tv.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';
import 'package:flutter/material.dart';

class TvListNotifier extends ChangeNotifier {
  var _nowPlayingTvShow = <Tv>[];
  List<Tv> get nowPlayingTvShow => _nowPlayingTvShow;

  RequestState _nowPlayingState = RequestState.Empty;
  RequestState get nowPlayingState => _nowPlayingState;

  var _topRatedTvShow = <Tv>[];
  List<Tv> get topRatedTvShow => _topRatedTvShow;

  RequestState _topRatedState = RequestState.Empty;
  RequestState get topRatedState => _topRatedState;

  var _popularTvShow = <Tv>[];
  List<Tv> get popularTvShow => _popularTvShow;

  RequestState _popularState = RequestState.Empty;
  RequestState get popularState => _popularState;

  String _message = '';
  String get message => _message;

  final GetNowPlayingTv getNowPlayingTv;
  final GetTopRatedTv getTopRatedTv;
  final GetPopularTv getPopularTv;

  TvListNotifier({
    required this.getNowPlayingTv,
    required this.getTopRatedTv,
    required this.getPopularTv,
  });

  Future<void> fetchNowPlayingTv() async {
    _message = '';
    _nowPlayingState = RequestState.Loading;
    notifyListeners();

    final result = await getNowPlayingTv.execute();
    result.fold(
      (failure) {
        _nowPlayingState = RequestState.Error;
        _message = failure.message;
        notifyListeners();
      },
      (tvData) {
        _nowPlayingState = RequestState.Loaded;
        _nowPlayingTvShow = tvData;
        notifyListeners();
      },
    );
  }

  Future<void> fetchTopRatedTv() async {
    _message = '';
    _topRatedState = RequestState.Loading;
    notifyListeners();

    final result = await getTopRatedTv.execute();
    result.fold(
      (failure) {
        _topRatedState = RequestState.Error;
        _message = failure.message;
        notifyListeners();
      },
      (tvData) {
        _topRatedState = RequestState.Loaded;
        _topRatedTvShow = tvData;
        notifyListeners();
      },
    );
  }

  Future<void> fetchPopularTv() async {
    _message = '';
    _popularState = RequestState.Loading;
    notifyListeners();

    final result = await getPopularTv.execute();
    result.fold(
      (failure) {
        _popularState = RequestState.Error;
        _message = failure.message;
        notifyListeners();
      },
      (tvData) {
        _popularState = RequestState.Loaded;
        _popularTvShow = tvData;
        notifyListeners();
      },
    );
  }
}
