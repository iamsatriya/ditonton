import 'dart:convert';

import 'package:ditonton/data/models/tv_detail_model.dart';
import 'package:ditonton/domain/entities/created_by.dart';
import 'package:ditonton/domain/entities/genre.dart';
import 'package:ditonton/domain/entities/last_episode_to_air.dart';
import 'package:ditonton/domain/entities/network.dart';
import 'package:ditonton/domain/entities/production_country.dart';
import 'package:ditonton/domain/entities/season.dart';
import 'package:ditonton/domain/entities/spoken_language.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../json_reader.dart';

void main() {
  final tTvDetail = TvDetail(
    adult: false,
    backdropPath: "/6LWy0jvMpmjoS9fojNgHIKoWL05.jpg",
    createdBy: [
      CreatedBy(
        id: 9813,
        creditId: "5256c8c219c2956ff604858a",
        name: "David Benioff",
        gender: 2,
        profilePath: "/xvNN5huL0X8yJ7h3IZfGG4O2zBD.jpg",
      ),
      CreatedBy(
        id: 228068,
        creditId: "552e611e9251413fea000901",
        name: "D.B. Weiss",
        gender: 2,
        profilePath: "/2RMejaT793U9KRk2IEbFfteQntE.jpg",
      ),
    ],
    episodeRunTime: [60],
    firstAirDate: "2011-04-17",
    genres: [
      Genre(id: 10765, name: "Sci-Fi & Fantasy"),
      Genre(id: 18, name: "Drama"),
      Genre(id: 10759, name: "Action & Adventure"),
    ],
    homepage: "http://www.hbo.com/game-of-thrones",
    id: 1399,
    inProduction: false,
    languages: ["en"],
    lastAirDate: "2019-05-19",
    lastEpisodeToAir: LastEpisodeToAir(
      id: 1551830,
      name: "The Iron Throne",
      overview: "In the aftermath of the devastating attack on King's Landing, Daenerys must face the survivors.",
      voteAverage: 4.809,
      voteCount: 241,
      airDate: "2019-05-19",
      episodeNumber: 6,
      productionCode: "806",
      runtime: 80,
      seasonNumber: 8,
      showId: 1399,
      stillPath: "/zBi2O5EJfgTS6Ae0HdAYLm9o2nf.jpg",
    ),
    name: "Game of Thrones",
    nextEpisodeToAir: null,
    networks: [
      Network(
        id: 49,
        logoPath: "/tuomPhY2UtuPTqqFnKMVHvSb724.png",
        name: "HBO",
        originCountry: "US",
      ),
    ],
    numberOfEpisodes: 73,
    numberOfSeasons: 8,
    originCountry: ["US"],
    originalLanguage: "en",
    originalName: "Game of Thrones",
    overview: "Seven noble families fight for control of the mythical land of Westeros. Friction between the houses leads to full-scale war. All while a very ancient evil awakens in the farthest north. Amidst the war, a neglected military order of misfits, the Night's Watch, is all that stands between the realms of men and icy horrors beyond.",
    popularity: 346.098,
    posterPath: "/1XS1oqL89opfnbLl8WnZY1O1uJx.jpg",
    productionCompanies: [
      Network(
        id: 76043,
        logoPath: "/9RO2vbQ67otPrBLXCaC8UMp3Qat.png",
        name: "Revolution Sun Studios",
        originCountry: "US",
      ),
      Network(
        id: 12525,
        logoPath: null,
        name: "Television 360",
        originCountry: "",
      ),
      Network(
        id: 5820,
        logoPath: null,
        name: "Generator Entertainment",
        originCountry: "GB",
      ),
      Network(
        id: 12526,
        logoPath: null,
        name: "Bighead Littlehead",
        originCountry: "",
      ),
    ],
    productionCountries: [
      ProductionCountry(
        iso31661: "GB",
        name: "United Kingdom",
      ),
      ProductionCountry(
        iso31661: "US",
        name: "United States of America",
      ),
    ],
    seasons: [
      Season(
        airDate: "2010-12-05",
        episodeCount: 272,
        id: 3627,
        name: "Specials",
        overview: "",
        posterPath: "/kMTcwNRfFKCZ0O2OaBZS0nZ2AIe.jpg",
        seasonNumber: 0,
        voteAverage: 0,
      ),
      Season(
        airDate: "2011-04-17",
        episodeCount: 10,
        id: 3624,
        name: "Season 1",
        overview: "Trouble is brewing in the Seven Kingdoms of Westeros. For the driven inhabitants of this visionary world, control of Westeros' Iron Throne holds the lure of great power. But in a land where the seasons can last a lifetime, winter is coming...and beyond the Great Wall that protects them, an ancient evil has returned. In Season One, the story centers on three primary areas: the Stark and the Lannister families, whose designs on controlling the throne threaten a tenuous peace; the dragon princess Daenerys, heir to the former dynasty, who waits just over the Narrow Sea with her malevolent brother Viserys; and the Great Wall--a massive barrier of ice where a forgotten danger is stirring.",
        posterPath: "/wgfKiqzuMrFIkU1M68DDDY8kGC1.jpg",
        seasonNumber: 1,
        voteAverage: 8.3,
      ),
      Season(
        airDate: "2012-04-01",
        episodeCount: 10,
        id: 3625,
        name: "Season 2",
        overview: "The cold winds of winter are rising in Westeros...war is coming...and five kings continue their savage quest for control of the all-powerful Iron Throne. With winter fast approaching, the coveted Iron Throne is occupied by the cruel Joffrey, counseled by his conniving mother Cersei and uncle Tyrion. But the Lannister hold on the Throne is under assault on many fronts. Meanwhile, a new leader is rising among the wildings outside the Great Wall, adding new perils for Jon Snow and the order of the Night's Watch.",
        posterPath: "/9xfNkPwDOqyeUvfNhs1XlWA0esP.jpg",
        seasonNumber: 2,
        voteAverage: 8.2,
      ),
      Season(
        airDate: "2013-03-31",
        episodeCount: 10,
        id: 3626,
        name: "Season 3",
        overview: "Duplicity and treachery...nobility and honor...conquest and triumph...and, of course, dragons. In Season 3, family and loyalty are the overarching themes as many critical storylines from the first two seasons come to a brutal head. Meanwhile, the Lannisters maintain their hold on King's Landing, though stirrings in the North threaten to alter the balance of power; Robb Stark, King of the North, faces a major calamity as he tries to build on his victories; a massive army of wildlings led by Mance Rayder march for the Wall; and Daenerys Targaryen--reunited with her dragons--attempts to raise an army in her quest for the Iron Throne.",
        posterPath: "/5MkZjRnCKiIGn3bkXrXfndEzqOU.jpg",
        seasonNumber: 3,
        voteAverage: 8.2,
      ),
      Season(
        airDate: "2014-04-06",
        episodeCount: 10,
        id: 3628,
        name: "Season 4",
        overview: "The War of the Five Kings is drawing to a close, but new intrigues and plots are in motion, and the surviving factions must contend with enemies not only outside their ranks, but within.",
        posterPath: "/jXIMScXE4J4EVHUba1JgxZnWbo4.jpg",
        seasonNumber: 4,
        voteAverage: 8.4,
      ),
      Season(
        airDate: "2015-04-12",
        episodeCount: 10,
        id: 62090,
        name: "Season 5",
        overview: "The War of the Five Kings, once thought to be drawing to a close, is instead entering a new and more chaotic phase. Westeros is on the brink of collapse, and many are seizing what they can while the realm implodes, like a corpse making a feast for crows.",
        posterPath: "/7Q1Hy1AHxAzA2lsmzEMBvuWTX0x.jpg",
        seasonNumber: 5,
        voteAverage: 8.2,
      ),
      Season(
        airDate: "2016-04-24",
        episodeCount: 10,
        id: 71881,
        name: "Season 6",
        overview: "Following the shocking developments at the conclusion of season five, survivors from all parts of Westeros and Essos regroup to press forward, inexorably, towards their uncertain individual fates. Familiar faces will forge new alliances to bolster their strategic chances at survival, while new characters will emerge to challenge the balance of power in the east, west, north and south.",
        posterPath: "/p1udLh0gfqyZFmXBGa393gk8go5.jpg",
        seasonNumber: 6,
        voteAverage: 8.3,
      ),
      Season(
        airDate: "2017-07-16",
        episodeCount: 7,
        id: 81266,
        name: "Season 7",
        overview: "The long winter is here. And with it comes a convergence of armies and attitudes that have been brewing for years.",
        posterPath: "/oX51n32QyHeFP5kErksemJsJljL.jpg",
        seasonNumber: 7,
        voteAverage: 8.2,
      ),
      Season(
        airDate: "2019-04-14",
        episodeCount: 6,
        id: 107971,
        name: "Season 8",
        overview: "The Great War has come, the Wall has fallen and the Night King's army of the dead marches towards Westeros. The end is here, but who will take the Iron Throne?",
        posterPath: "/3OcQhbrecf4F4pYss2gSirTGPvD.jpg",
        seasonNumber: 8,
        voteAverage: 6.5,
      ),
    ],
    spokenLanguages: [
      SpokenLanguage(
        englishName: "English",
        iso6391: "en",
        name: "English",
      ),
    ],
    status: "Ended",
    tagline: "Winter Is Coming",
    type: "Scripted",
    voteAverage: 8.438,
    voteCount: 21390,
  );

  group('TvDetailModel', () {
    test('should parse from JSON correctly and convert to entity correctly', () async {
      // arrange
      final Map<String, dynamic> jsonMap =
          json.decode(readJson('dummy_data/tv_detail.json'));
      // act
      final result = TvDetailModel.fromJson(jsonMap);
      final entity = result.toEntity();
      // assert
      expect(entity, tTvDetail);
    });

    test('should serialize to JSON and round-trip back to the same model',
        () async {
      // arrange
      final Map<String, dynamic> jsonMap =
          json.decode(readJson('dummy_data/tv_detail.json'));
      final model = TvDetailModel.fromJson(jsonMap);
      // act
      final serialized = model.toJson();
      final roundTripped =
          TvDetailModel.fromJson(json.decode(json.encode(serialized)));
      // assert
      expect(serialized, isA<Map<String, dynamic>>());
      expect(roundTripped, model);
    });
  });
}
