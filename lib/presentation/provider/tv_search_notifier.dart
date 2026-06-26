import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/search_tv.dart';
import 'package:flutter/material.dart';

class TvSearchNotifier extends ChangeNotifier {
  final SearchTv searchTv;

  TvSearchNotifier({required this.searchTv});

  List<Tv> _searchResult = [];
  List<Tv> get searchResult => _searchResult;

  RequestState _tvSearchState = RequestState.Empty;
  RequestState get tvSearchState => _tvSearchState;

  String _message = '';
  String get message => _message;

  Future<void> fetchSearchTvShow(String query) async {
    _tvSearchState = RequestState.Loading;
    _message = '';
    notifyListeners();

    final result = await searchTv.execute(query);
    result.fold((failure) {
      _message = failure.message;
      _tvSearchState = RequestState.Error;
      notifyListeners();
    }, (data) {
      _searchResult = data;
      _tvSearchState = RequestState.Loaded;
      notifyListeners();
    });
  }

  Future<void> resetSearchTvShow() async {
    _tvSearchState = RequestState.Empty;
    _message = '';
    _searchResult = [];
    notifyListeners();
  }
}
