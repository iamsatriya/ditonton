import 'package:ditonton/common/constants.dart';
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

class _SearchPageState extends State<SearchPage> {
  late final MovieSearchNotifier _movieSearchNotifier;
  late final TvSearchNotifier _tvSearchNotifier;

  @override
  void initState() {
    super.initState();
    _movieSearchNotifier = context.read<MovieSearchNotifier>();
    _tvSearchNotifier = context.read<TvSearchNotifier>();
  }

  @override
  void dispose() {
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
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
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
            SizedBox(height: 16),
            Expanded(
              child: Consumer2<MovieSearchNotifier, TvSearchNotifier>(
                builder: (context, movieData, tvData, child) {
                  return CustomScrollView(
                    slivers: [
                      _buildStickyHeader('Search Result'),
                      ..._buildSection(
                        title: 'Movies',
                        state: movieData.state,
                        itemCount: movieData.searchResult.length,
                        itemBuilder: (context, index) {
                          return MovieCard(movieData.searchResult[index]);
                        },
                      ),
                      ..._buildSection(
                        title: 'Tv Show',
                        state: tvData.tvSearchState,
                        itemCount: tvData.searchResult.length,
                        itemBuilder: (context, index) {
                          return TvCard(tvData.searchResult[index]);
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStickyHeader(String title) {
    return SliverPersistentHeader(
      pinned: true,
      delegate: _SectionHeaderDelegate(title),
    );
  }

  List<Widget> _buildSection({
    required String title,
    required RequestState state,
    required int itemCount,
    required IndexedWidgetBuilder itemBuilder,
  }) {
    return [
      if (state == RequestState.Loading)
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          ),
        )
      else if (state == RequestState.Loaded) ...[
        _buildStickyHeader(title),
        SliverPadding(
          padding: const EdgeInsets.all(8),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              itemBuilder,
              childCount: itemCount,
            ),
          ),
        ),
      ] else
        const SliverToBoxAdapter(child: SizedBox.shrink()),
    ];
  }
}

class _SectionHeaderDelegate extends SliverPersistentHeaderDelegate {
  final String title;

  _SectionHeaderDelegate(this.title);

  @override
  double get minExtent => 48;

  @override
  double get maxExtent => 48;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: kRichBlack,
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: kHeading6,
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _SectionHeaderDelegate oldDelegate) {
    return oldDelegate.title != title;
  }
}
