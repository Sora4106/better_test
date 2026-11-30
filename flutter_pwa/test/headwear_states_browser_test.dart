@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';
import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/workspace_choice.dart';
import 'support/english_preview.dart';

void main() {
  testWidgets('headwear states are selectable and survive reload',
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
        {'detailed': true}
      ],
      'personSelectedIds': {
        '0': ['clothing_shirt', 'catalog_clothing_hood_up']
      },
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    await tester.pumpAndSettle();
    tester
        .widget<FilledButton>(find.byKey(const ValueKey('home-navigation-step-3')))
        .onPressed!();
    await tester.pumpAndSettle();
    final category = find.widgetWithText(ChoiceChip, '帽子／帽兜狀態');
    expect(category, findsOneWidget);
    tester.widget<ChoiceChip>(category).onSelected!(true);
    await tester.pumpAndSettle();
    Finder chip(String term) => find.ancestor(of: find.textContaining('  \u00b7  $term'), matching: find.byType(FilterChip));
    for (final term in [
      'wearing a hat',
      'not wearing a hat',
      'hood up',
      'hood down',
      'hair tucked inside hat',
      'hair tucked inside hood'
    ]) {
      expect(chip(term), findsOneWidget,
          reason: term);
    }
    final hair = chip('hair tucked inside hat');
    tester.widget<FilterChip>(hair).onSelected!(true);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final saved = jsonDecode(
            html.window.localStorage['betterwaifu_prompt_builder_state_v1']!)
        as Map;
    expect(
        saved['personSelectedIds']['0'],
        containsAll([
          'clothing_shirt',
          'catalog_clothing_hood_up',
          'headwear_state_hair_in_hat'
        ]));
    await tester.tap(find.byIcon(Icons.vertical_align_bottom).last);
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    final output = tester
        .widget<TextField>(find.byWidgetPredicate((widget) =>
            widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!
        .text;
    expect(output, contains('hood up'));
    expect(output, contains('hair tucked inside hat'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
