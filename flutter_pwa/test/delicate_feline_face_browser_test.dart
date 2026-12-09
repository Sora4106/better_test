@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/english_preview.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets('delicate feline face is a searchable person-scoped feature',
      (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith(
          'ListTile background color or ink splashes may be invisible.')) return;
      debugPrint(details.toString());
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const key = 'betterwaifu_prompt_builder_state_v1';
    html.window.localStorage[key] = jsonEncode({
      'personSlots': [{'detailed': true}, {'detailed': true}],
      'personSelectedIds': {
        '0': ['catalog_face_cat_ears', 'trait_black_hair'],
        '1': ['pose_standing']
      },
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((w) => w is TextField &&
        w.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    await tester.enterText(search, '精緻的貓咪臉部');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final chip = find.ancestor(
      of: find.byWidgetPredicate((w) => w is Text &&
          (w.data?.contains('delicate cat-like facial features') ?? false)),
      matching: find.byType(FilterChip),
    );
    expect(chip, findsOneWidget);
    tester.widget<FilterChip>(chip).onSelected!(true);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    final state = jsonDecode(html.window.localStorage[key]!) as Map;
    expect(state['personSelectedIds']['0'], containsAll([
      'face_delicate_feline', 'catalog_face_cat_ears', 'trait_black_hair'
    ]));
    expect(state['personSelectedIds']['1'], contains('pose_standing'));
    expect(state['personSelectedIds']['1'], isNot(contains('face_delicate_feline')));
    await tester.enterText(search, '');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    final output = tester.widget<TextField>(find.byWidgetPredicate((w) =>
        w is TextField && w.readOnly && w.maxLines == 14)).controller!.text;
    expect(output, contains('delicate cat-like facial features'));
    expect(output, contains('cat ears'));
    expect(output, contains('black hair'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
