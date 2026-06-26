import 'package:ditonton/common/constants.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/common/utils.dart';
import 'package:ditonton/presentation/provider/watchlist_movie_notifier.dart';
import 'package:ditonton/presentation/provider/watchlist_tv_notifier.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WatchlistPage extends StatefulWidget {
  static const ROUTE_NAME = '/watchlist';

  @override
  State<WatchlistPage> createState() => _WatchlistPageState();
}

class _WatchlistPageState extends State<WatchlistPage> with RouteAware {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<WatchlistMovieNotifier>(context, listen: false)
          .fetchWatchlistMovies();
      Provider.of<WatchlistTvNotifier>(context, listen: false)
          .fetchWatchlistTvShow();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() {
    Provider.of<WatchlistMovieNotifier>(context, listen: false)
        .fetchWatchlistMovies();
    Provider.of<WatchlistTvNotifier>(context, listen: false)
        .fetchWatchlistTvShow();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Watchlist'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Consumer2<WatchlistMovieNotifier, WatchlistTvNotifier>(
          builder: (context, movieData, tvData, child) {
            return CustomScrollView(
              slivers: [
                ..._buildSection(
                  title: 'Movies',
                  state: movieData.watchlistState,
                  message: movieData.message,
                  itemCount: movieData.watchlistMovies.length,
                  itemBuilder: (context, index) {
                    return MovieCard(movieData.watchlistMovies[index]);
                  },
                ),
                ..._buildSection(
                  title: 'Tv Show',
                  state: tvData.watchlistState,
                  message: tvData.message,
                  itemCount: tvData.watchlistTvShow.length,
                  itemBuilder: (context, index) {
                    return TvCard(tvData.watchlistTvShow[index]);
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  List<Widget> _buildSection({
    required String title,
    required RequestState state,
    required String message,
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
        if (itemCount > 0) _buildStickyHeader(title),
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
        SliverToBoxAdapter(
          child: Center(
            key: Key('error_message'),
            child: Text(message),
          ),
        ),
    ];
  }

  Widget _buildStickyHeader(String title) {
    return SliverPersistentHeader(
      pinned: true,
      delegate: _SectionHeaderDelegate(title),
    );
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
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
