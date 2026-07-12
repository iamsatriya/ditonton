import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/presentation/bloc/movie_search/movie_search_cubit.dart';
import 'package:ditonton/presentation/bloc/movie_search/movie_search_state.dart';
import 'package:ditonton/presentation/bloc/tv_search/tv_search_cubit.dart';
import 'package:ditonton/presentation/bloc/tv_search/tv_search_state.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchPage extends StatefulWidget {
  static const ROUTE_NAME = '/search';

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage>
    with SingleTickerProviderStateMixin {
  late final MovieSearchCubit _movieSearchCubit;
  late final TvSearchCubit _tvSearchCubit;
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _movieSearchCubit = context.read<MovieSearchCubit>();
    _tvSearchCubit = context.read<TvSearchCubit>();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    final movieCubit = _movieSearchCubit;
    final tvCubit = _tvSearchCubit;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      movieCubit.resetMovieSearch();
      tvCubit.resetSearchTvShow();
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
                _movieSearchCubit.fetchMovieSearch(query);
                _tvSearchCubit.fetchSearchTvShow(query);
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
    return BlocBuilder<MovieSearchCubit, MovieSearchState>(
      builder: (context, state) {
        return _buildResult(
          state: state.status,
          message: state.message,
          itemCount: state.searchResult.length,
          itemBuilder: (context, index) {
            return MovieCard(state.searchResult[index]);
          },
        );
      },
    );
  }

  Widget _buildTvTab() {
    return BlocBuilder<TvSearchCubit, TvSearchState>(
      builder: (context, state) {
        return _buildResult(
          state: state.status,
          message: state.message,
          itemCount: state.searchResult.length,
          itemBuilder: (context, index) {
            return TvCard(state.searchResult[index]);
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
