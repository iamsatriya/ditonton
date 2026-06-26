import 'package:ditonton/common/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('color constants should be defined', () {
    expect(kRichBlack, isA<Color>());
    expect(kOxfordBlue, isA<Color>());
    expect(kPrussianBlue, isA<Color>());
    expect(kMikadoYellow, isA<Color>());
    expect(kDavysGrey, isA<Color>());
    expect(kGrey, isA<Color>());
  });

  test('base image url and color scheme should be defined', () {
    expect(BASE_IMAGE_URL, 'https://image.tmdb.org/t/p/w500');
    expect(kColorScheme, isA<ColorScheme>());
    expect(kDrawerTheme, isA<DrawerThemeData>());
  });
}
