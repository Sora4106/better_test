@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';
import 'package:betterwaifu_prompt_builder/cat_angel_pose_data.dart';
import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/english_preview.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets('pose package and frame exclusions preserve existing selections',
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
        {'detailed': true, 'poseExtraPositive': 'existing independent pose'},
        {'detailed': true}
      ],
      'personSelectedIds': {'0': ['trait_black_hair', 'clothing_shirt'], '1': ['pose_standing']},
      'selectedIds': ['scene_bedroom'],
      'stepLayoutVersion': 7,
    });
    Map saved() => jsonDecode(html.window.localStorage[key]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((w) => w is TextField &&
        w.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    Future<void> query(String value) async {
      await tester.enterText(search, value);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
    }

    await query('不要大腿');
    final crop = find.ancestor(
      of: find.byWidgetPredicate((w) => w is Text &&
          (w.data?.endsWith('  ·  no thighs visible in frame') ?? false)),
      matching: find.byType(FilterChip),
    );
    expect(crop, findsOneWidget);
    tester.widget<FilterChip>(crop).onSelected!(true);
    await tester.pumpAndSettle();
    expect(saved()['selectedIds'], containsAll(['scene_bedroom', 'camera_exclude_thighs']));

    final package = catAngelPosePackages.first;
    await query('雙手貓掌姿勢');
    final tile = find.widgetWithText(ListTile, package.name);
    expect(tile, findsOneWidget);
    tester.widget<ListTile>(tile).onTap!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['personSlots'][0]['poseExtraPositive'], contains(package.naturalPrompt));
    expect(saved()['personSlots'][0]['poseExtraPositive'], contains('existing independent pose'));
    expect(saved()['personSelectedIds']['0'], containsAll(['trait_black_hair', 'clothing_shirt']));
    expect(saved()['personSelectedIds']['1'], contains('pose_standing'));

    await query('');
    await openEnglishPreview(tester);
    final output = tester.widget<TextField>(find.byWidgetPredicate((w) =>
        w is TextField && w.readOnly && w.maxLines == 14)).controller!.text;
    expect(output, contains('no thighs visible in frame'));
    expect(output, contains('both hands raised beside cheeks'));
    expect(output, contains('existing independent pose'));

    // Toggle the package off without removing unrelated pose text or crops.
    tester.widget<IconButton>(find.byKey(const ValueKey('navigation-home'))).onPressed!();
    await tester.pumpAndSettle();
    await enterImageWorkspace(tester);
    await query('雙手貓掌姿勢');
    tester.widget<ListTile>(find.widgetWithText(ListTile, package.name)).onTap!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['personSlots'][0]['poseExtraPositive'], isNot(contains(package.naturalPrompt)));
    expect(saved()['personSlots'][0]['poseExtraPositive'], contains('existing independent pose'));
    expect(saved()['selectedIds'], contains('camera_exclude_thighs'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
