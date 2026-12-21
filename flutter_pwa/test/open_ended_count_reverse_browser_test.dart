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
  testWidgets('reverse keeps 6+ counts for manual resolution', (tester) async {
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
    const key = 'betterwaifu_prompt_builder_state_v1';
    html.window.localStorage[key] = jsonEncode({
      'personSlots': [
        {'detailed': true},
        {'detailed': true},
        {'detailed': true}
      ],
      'personSelectedIds': {
        '0': ['clothing_shirt'],
        '2': ['pose_standing']
      },
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    tester
        .widget<FilledButton>(
            find.byKey(const ValueKey('home-navigation-step-5')))
        .onPressed!();
    await tester.pumpAndSettle();
    final field = find.byWidgetPredicate(
        (w) => w is TextField && w.decoration?.labelText == '貼上既有提示詞');
    await tester.enterText(field, '6+girls, 1boy, unusual luminous lattice');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text('6+girls'), findsWidgets);
    expect(find.text('1boy'), findsWidgets);
    expect(find.textContaining('無法判定確切人數'), findsOneWidget);
    tester
        .widget<FilledButton>(find.widgetWithText(FilledButton, '分析並建立標籤'))
        .onPressed!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    final saved = jsonDecode(html.window.localStorage[key]!) as Map;
    expect(saved['personSlots'], hasLength(3));
    expect(saved['personSelectedIds']['0'], contains('clothing_shirt'));
    expect(saved['personSelectedIds']['2'], contains('pose_standing'));
    expect(find.text('6+girls'), findsWidgets);
    expect(find.text('1boy'), findsWidgets);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
