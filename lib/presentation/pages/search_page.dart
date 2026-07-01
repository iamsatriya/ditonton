import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/presentation/provider/movie_search_notifier.dart';
import 'package:ditonton/presentation/provider/tv_search_notifier.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatefulWidget {
  static const ROUTE_NAME = '/search';

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage>
    with SingleTickerProviderStateMixin {
  late final MovieSearchNotifier _movieSearchNotifier;
  late final TvSearchNotifier _tvSearchNotifier;
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _movieSearchNotifier = context.read<MovieSearchNotifier>();
    _tvSearchNotifier = context.read<TvSearchNotifier>();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    final movieNotifier = _movieSearchNotifier;
    final tvNotifier = _tvSearchNotifier;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      movieNotifier.resetMovieSearch();
      tvNotifier.resetSearchTvShow();
    });
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onSubmitted: (query) {
                Provider.of<MovieSearchNotifier>(context, listen: false)
                    .fetchMovieSearch(query);
                Provider.of<TvSearchNotifier>(context, listen: false)
                    .fetchSearchTvShow(query);
              },
              decoration: InputDecoration(
                hintText: 'Search title',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.search,
            ),
          ),
          TabBar(
            indicatorSize: TabBarIndicatorSize.tab,
            controller: _tabController,
            tabs: const [
              Tab(text: 'Movies'),
              Tab(text: 'Tv Show'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildMovieTab(),
                _buildTvTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMovieTab() {
    return Consumer<MovieSearchNotifier>(
      builder: (context, data, child) {
        return _buildResult(
          state: data.state,
          message: data.message,
          itemCount: data.searchResult.length,
          itemBuilder: (context, index) {
            return MovieCard(data.searchResult[index]);
          },
        );
      },
    );
  }

  Widget _buildTvTab() {
    return Consumer<TvSearchNotifier>(
      builder: (context, data, child) {
        return _buildResult(
          state: data.tvSearchState,
          message: data.message,
          itemCount: data.searchResult.length,
          itemBuilder: (context, index) {
            return TvCard(data.searchResult[index]);
          },
        );
      },
    );
  }

  Widget _buildResult({
    required RequestState state,
    required String message,
    required int itemCount,
    required IndexedWidgetBuilder itemBuilder,
  }) {
    if (state == RequestState.Loading) {
      return const Center(child: CircularProgressIndicator());
    } else if (state == RequestState.Loaded) {
      return ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: itemCount,
        itemBuilder: itemBuilder,
      );
    } else if (state == RequestState.Error) {
      return Center(child: Text(message));
    }
    return const SizedBox.shrink();
  }
}
