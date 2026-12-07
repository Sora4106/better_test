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
  testWidgets('adult shower scene preserves dialogue and other selections',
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
      'personSlots': [
        {'gender': '女性', 'detailed': true},
        {'gender': '男性', 'detailed': true},
        {'gender': '女性', 'detailed': true},
        {'gender': '女性', 'detailed': true},
      ],
      'personSelectedIds': {'0': ['trait_long_hair'], '1': ['pose_standing']},
      'selectedIds': ['scene_bedroom', 'camera_side_view'],
      'sharedPoseExtra': 'holding hands',
      'showAdult': false,
      'stepLayoutVersion': 7,
    });
    Map saved() => jsonDecode(html.window.localStorage[key]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((widget) => widget is TextField &&
        widget.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    await tester.enterText(search, '公共淋浴間');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final package = find.widgetWithText(ListTile, '公共淋浴間・隱蔽手交');
    expect(package, findsNothing);
    tester.widget<Switch>(find.byKey(const ValueKey('image-adult-switch')))
        .onChanged!(true);
    await tester.pumpAndSettle();
    expect(package, findsOneWidget);
    tester.widget<ListTile>(package).onTap!();
    await tester.pumpAndSettle();
    await tester.tap(find.text('確認成年並套用'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['selectedIds'], containsAll([
      'scene_secret_handjob_shower_group', 'scene_bedroom', 'camera_side_view'
    ]));
    expect(saved()['personSelectedIds']['0'], contains('trait_long_hair'));
    expect(saved()['personSelectedIds']['1'], contains('pose_standing'));
    expect(saved()['sharedPoseExtra'], contains('holding hands'));
    await tester.enterText(search, '');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    final output = tester.widget<TextField>(find.byWidgetPredicate((widget) =>
        widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!.text;
    for (final phrase in [
      'adult woman', 'adult man', 'other adult women', 'communal shower',
      'stealth', 'finger to another\'s mouth', 'female pubic hair',
      '"Shhhhh ! We\'re not alone"', 'hair over one breast', 'against wall'
    ]) {
      expect(output, contains(phrase), reason: phrase);
    }
    expect(output.indexOf('An adult woman'), greaterThan(output.lastIndexOf(')')));
    final page = find.byWidgetPredicate(
        (widget) => widget is ListView && widget.controller != null).first;
    tester.widget<ListView>(page).controller!.jumpTo(0);
    await tester.pumpAndSettle();
    await tester.enterText(search, '公共淋浴間');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    tester.widget<ListTile>(package).onTap!();
    await tester.pumpAndSettle();
    await tester.tap(find.text('確定清除'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['selectedIds'], isNot(contains('scene_secret_handjob_shower_group')));
    expect(saved()['selectedIds'], containsAll(['scene_bedroom', 'camera_side_view']));
    expect(saved()['personSelectedIds']['0'], contains('trait_long_hair'));
    expect(saved()['sharedPoseExtra'], contains('holding hands'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
