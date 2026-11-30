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
  testWidgets('shared outfit palette fits a phone and can be searched',
      (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith(
          'ListTile background color or ink splashes may be invisible.'))
        return;
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    html.window.localStorage['betterwaifu_prompt_builder_state_v1'] =
        jsonEncode({
      'personSlots': [
        {'detailed': true},
      ],
      'personSelectedIds': {
        '0': ['outfit_phrase_eastern_fantasy_festival_red_white'],
      },
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const ValueKey('home-navigation-step-3')));
    await tester.pumpAndSettle();
    final panel =
        find.byKey(const PageStorageKey<String>('outfit-reference-0'));
    await tester.ensureVisible(panel);
    await tester.pumpAndSettle();
    await tester.tap(panel);
    await tester.pumpAndSettle();
    final slot = find.byKey(
        const ValueKey('outfit-color:0:eastern_fantasy_festival_red_white:0'));
    expect(slot, findsOneWidget);
    tester.widget<ActionChip>(slot).onPressed!();
    await tester.pumpAndSettle();
    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpAndSettle();
    expect(find.text('共用色表 · 套裝色 1'), findsOneWidget);
    final search = find.byWidgetPredicate((widget) =>
        widget is TextField &&
        widget.decoration?.hintText == '搜尋顏色 · Search colours');
    await tester.enterText(search, 'champagne gold');
    await tester.pumpAndSettle();
    expect(find.text('香檳金 · champagne gold'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
