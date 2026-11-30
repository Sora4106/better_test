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
  testWidgets('hair palette is below selected tags and keeps person colours independent',
      (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith(
          'ListTile background color or ink splashes may be invisible.')) return;
      debugPrint(details.exceptionAsString());
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    html.window.localStorage['betterwaifu_prompt_builder_state_v1'] = jsonEncode({
      'personSlots': [{'detailed': true}, {'detailed': true}],
      'personSelectedIds': {
        '0': ['hair_long_straight', 'trait_black_hair'],
        '1': ['trait_blue_hair'],
      },
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    tester.widget<FilledButton>(
        find.byKey(const ValueKey('home-navigation-step-2'))).onPressed!();
    await tester.pumpAndSettle();
    final category = find.widgetWithText(ChoiceChip, '髮型').first;
    tester.widget<ChoiceChip>(category).onSelected!(true);
    await tester.pumpAndSettle();
    final selected = find.widgetWithText(InputChip, '長直髮').first;
    final button = find.widgetWithText(
        OutlinedButton, '開啟共用色表 · Shared colour palette');
    expect(selected, findsOneWidget);
    expect(button, findsOneWidget);
    expect(tester.getTopLeft(button).dy, greaterThan(tester.getBottomLeft(selected).dy));
    final explanation = find.textContaining('「官方」是 Danbooru Hair Styles').first;
    expect(tester.getBottomLeft(button).dy, lessThan(tester.getTopLeft(explanation).dy));

    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpAndSettle();
    tester.widget<OutlinedButton>(button).onPressed!();
    await tester.pumpAndSettle();
    expect(find.text('共用色表 · 髮色'), findsOneWidget);
    final search = find.byWidgetPredicate((widget) =>
        widget is TextField && widget.decoration?.hintText == '搜尋顏色 · Search colours');
    await tester.enterText(search, 'sakura pink');
    await tester.pumpAndSettle();
    final color = find.byWidgetPredicate((widget) =>
        widget is Tooltip && (widget.message ?? '').contains('sakura pink hair'));
    expect(color, findsOneWidget);
    tester.widget<FilterChip>(
        find.descendant(of: color, matching: find.byType(FilterChip))).onSelected!(true);
    await tester.pumpAndSettle();
    await tester.tap(find.text('完成 · Done'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final saved = jsonDecode(html.window.localStorage[
        'betterwaifu_prompt_builder_state_v1']!) as Map;
    expect(saved['personSelectedIds']['0'], containsAll([
      'hair_long_straight', 'trait_black_hair', 'trait_sakura_pink_hair'
    ]));
    expect(saved['personSelectedIds']['1'], contains('trait_blue_hair'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
