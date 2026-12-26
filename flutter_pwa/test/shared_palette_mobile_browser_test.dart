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
    final category = find.widgetWithText(ChoiceChip, '幻想／東方');
    tester.widget<ChoiceChip>(category).onSelected!(true);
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
    await tester.tap(find.byIcon(Icons.clear).last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('palette-family')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('青綠 · Cyan').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('青綠 · Cyan').last);
    await tester.pumpAndSettle();
    expect(find.text('青色 · cyan'), findsOneWidget);
    expect(find.text('紅色 · red'), findsNothing);
    await tester.enterText(search, '霓虹');
    await tester.pumpAndSettle();
    expect(find.text('霓虹青 · neon cyan'), findsOneWidget);
    await tester.enterText(search, '#00FFFF');
    await tester.pumpAndSettle();
    expect(find.textContaining('近似色'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('palette-choice-cyan')));
    await tester.pumpAndSettle();
    expect(find.text('共用色表 · 套裝色 1'), findsNothing);
    final saved = jsonDecode(
        html.window.localStorage['betterwaifu_prompt_builder_state_v1']!);
    expect(saved['personSlots'][0]['outfitReferenceColorOverrides'], {
      'eastern_fantasy_festival_red_white': {'red': 'cyan'},
    });
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
