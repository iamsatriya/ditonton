import 'package:ditonton/domain/repositories/tv_show_repository.dart';

class GetWatchListStatusTv {
  final TvShowRepository repository;

  GetWatchListStatusTv(this.repository);

  Future<bool> execute(int id) async {
    return repository.isAddedToWatchlist(id);
  }
}
