@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets('legacy colours migrate without replacing independent choices',
      (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith(
          'ListTile background color or ink splashes may be invisible.')) {
        return;
      }
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    html.window.localStorage['betterwaifu_prompt_builder_state_v1'] =
        jsonEncode({
      'peopleCount': 3,
      'personSlots': [
        {'detailed': true},
        {'detailed': true},
        {'detailed': true},
      ],
      'personSelectedIds': {
        '0': [
          'clothing_jeans',
          'bottom_shade_color_sakura_pink',
          'bottom_trim_color_champagne_gold',
          'top_color_black',
        ],
        '1': ['clothing_skirt', 'skirt_color_blue', 'bottom_color_red'],
        '2': ['bottom_shade_color_light_lavender'],
      },
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    final saved = jsonDecode(
            html.window.localStorage['betterwaifu_prompt_builder_state_v1']!)
        as Map;
    final people = saved['personSelectedIds'] as Map;
    expect(
        people['0'],
        containsAll([
          'clothing_jeans',
          'pants_shade_color_sakura_pink',
          'pants_trim_color_champagne_gold',
          'top_color_black',
        ]));
    expect(people['0'], isNot(contains('bottom_shade_color_sakura_pink')));
    expect(people['1'], containsAll(['skirt_color_blue', 'bottom_color_red']));
    expect(people['2'], contains('bottom_shade_color_light_lavender'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
