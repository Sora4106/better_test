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
  testWidgets('reverse tags can be assigned to a chosen person and dismissed', (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith('ListTile background color or ink splashes may be invisible.')) return;
      debugPrint(details.toString());
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const key = 'betterwaifu_prompt_builder_state_v1';
    html.window.localStorage[key] = jsonEncode({
      'personSlots': [{'detailed': true}, {'detailed': true}],
      'personSelectedIds': {'0': ['clothing_shirt'], '1': ['pose_standing']},
      'stepLayoutVersion': 7,
    });
    app.main();
    await enterImageWorkspace(tester);
    tester.widget<FilledButton>(find.byKey(const ValueKey('home-navigation-step-5'))).onPressed!();
    await tester.pumpAndSettle();
    final field = find.byWidgetPredicate((w) => w is TextField && w.decoration?.labelText == '貼上既有提示詞');
    await tester.enterText(field, '(1girl, long hair, blue eyes), bedroom');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    tester.widget<DropdownButtonFormField<int>>(find.byKey(const ValueKey('reverse-target-person'))).onChanged!(1);
    await tester.pumpAndSettle();
    Finder chip(String label) => find.ancestor(of: find.text(label), matching: find.byType(InputChip));
    final hair = chip('長髮 · long hair');
    expect(hair, findsOneWidget);
    tester.widget<InputChip>(hair).onPressed!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    tester.widget<InputChip>(hair).onDeleted!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    final state = jsonDecode(html.window.localStorage[key]!) as Map;
    expect(state['reverseTargetPersonIndex'], 1);
    expect(state['personSelectedIds']['1'], containsAll(['pose_standing', 'trait_long_hair']));
    expect(state['personSelectedIds']['0'], contains('clothing_shirt'));
    expect(state['personSelectedIds']['0'], isNot(contains('trait_long_hair')));
    expect(hair, findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

}
