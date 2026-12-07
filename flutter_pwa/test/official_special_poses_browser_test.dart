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
  testWidgets('official special poses are searchable and keep their scope',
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
    const storageKey = 'betterwaifu_prompt_builder_state_v1';
    html.window.localStorage[storageKey] = jsonEncode({
      'personSlots': [
        {'detailed': true},
        {'detailed': true}
      ],
      'personSelectedIds': {
        '0': ['trait_long_hair'],
        '1': ['pose_standing']
      },
      'selectedIds': ['scene_bedroom', 'camera_side_view'],
      'stepLayoutVersion': 7,
    });
    Map saved() => jsonDecode(html.window.localStorage[storageKey]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((widget) => widget is TextField &&
        widget.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    Future<Finder> findTag(String english) async {
      await tester.enterText(search, english);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      return find.ancestor(
        of: find.byWidgetPredicate((widget) => widget is Text &&
            (widget.data?.endsWith('  ·  $english') ?? false)),
        matching: find.byType(FilterChip),
      );
    }
    for (final word in [
      'one arm handstand', 'lap pillow invitation', 'potters wheel pose',
      'wheelbarrow pose', 'lap pillow', 'lap pov',
      'side sitting split', 'front sitting split', 'sprint start pose',
      'full dancer pose', 'pretzel pose', 'girly pose',
      'palm-fist greeting', 'opposing sides',
    ]) {
      final chip = await findTag(word);
      expect(chip, findsOneWidget, reason: word);
      if (const {'one arm handstand', 'lap pillow invitation',
          'wheelbarrow pose', 'lap pov'}.contains(word)) {
        tester.widget<FilterChip>(chip).onSelected!(true);
        await tester.pumpAndSettle();
      }
    }
    await tester.pump(const Duration(milliseconds: 250));
    final person = (saved()['personSelectedIds']['0'] as List).cast<String>();
    expect(person, containsAll([
      'trait_long_hair',
      'catalog_official_extra_body_pose_one_arm_handstand',
      'catalog_official_extra_character_pose_lap_pillow_invitation',
    ]));
    expect(saved()['personSelectedIds']['1'], contains('pose_standing'));
    expect(saved()['selectedIds'], containsAll([
      'scene_bedroom', 'camera_side_view', 'camera_lap_pov',
      'catalog_official_extra_shared_pose_wheelbarrow_pose',
    ]));
    await tester.enterText(search, '');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    final output = tester.widget<TextField>(find.byWidgetPredicate((widget) =>
        widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!.text;
    for (final word in [
      'one arm handstand', 'lap pillow invitation', 'wheelbarrow pose', 'lap pov'
    ]) {
      expect(output, contains(word));
    }
    expect(output.indexOf('wheelbarrow pose'), greaterThan(output.lastIndexOf(')')));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await enterImageWorkspace(tester);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['personSelectedIds']['0'],
        contains('catalog_official_extra_body_pose_one_arm_handstand'));
    expect(saved()['selectedIds'],
        contains('catalog_official_extra_shared_pose_wheelbarrow_pose'));
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
