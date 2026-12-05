@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:betterwaifu_prompt_builder/prompt_package_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/english_preview.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets('lap pillow interaction and POV are independent shared choices',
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
    const stateKey = 'betterwaifu_prompt_builder_state_v1';
    html.window.localStorage[stateKey] = jsonEncode({
      'personSlots': [
        {'detailed': true},
        {'detailed': true}
      ],
      'personSelectedIds': {
        '0': ['trait_long_hair'],
        '1': ['pose_standing']
      },
      'selectedIds': ['scene_bedroom', 'camera_side_view'],
      'sharedPoseExtra': 'holding hands',
      'stepLayoutVersion': 7,
    });
    final package = twoPersonInteractionPackages
        .firstWhere((item) => item.id == 'two_person_lap_pillow');
    Map saved() => jsonDecode(html.window.localStorage[stateKey]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((widget) => widget is TextField &&
        widget.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    await tester.enterText(search, '膝枕');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    final packageTile = find.widgetWithText(ListTile, package.name);
    expect(packageTile, findsOneWidget);
    final poseChip = find.ancestor(
      of: find.textContaining('膝枕（頭枕在對方大腿）  ·'),
      matching: find.byType(FilterChip),
    );
    final cameraChip = find.ancestor(
      of: find.textContaining('膝枕第一人稱仰視對方臉與胸前  ·'),
      matching: find.byType(FilterChip),
    );
    expect(poseChip, findsOneWidget);
    expect(cameraChip, findsOneWidget);
    tester.widget<ListTile>(packageTile).onTap!();
    tester.widget<FilterChip>(cameraChip).onSelected!(true);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['sharedPoseExtra'], contains(package.naturalPrompt));
    expect(saved()['sharedPoseExtra'], contains('holding hands'));
    expect(saved()['selectedIds'], containsAll([
      'scene_bedroom', 'camera_side_view', 'camera_lap_pillow_pov_upward'
    ]));
    expect(saved()['personSelectedIds']['0'], contains('trait_long_hair'));
    expect(saved()['personSelectedIds']['1'], contains('pose_standing'));
    await tester.enterText(search, '');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    await openEnglishPreview(tester);
    final output = tester.widget<TextField>(find.byWidgetPredicate((widget) =>
        widget is TextField && widget.readOnly && widget.maxLines == 14))
        .controller!.text;
    expect(output, contains('first-person view from a person resting their head'));
    expect(output, contains("looking upward at the seated person's face and chest"));
    expect(output, contains(package.naturalPrompt));
    expect(output.indexOf(package.naturalPrompt), greaterThan(output.lastIndexOf(')')));
    expect(output, contains('long hair'));
    expect(output, contains('standing'));
    final page = find.byWidgetPredicate(
        (widget) => widget is ListView && widget.controller != null).first;
    tester.widget<ListView>(page).controller!.jumpTo(0);
    await tester.pumpAndSettle();
    await tester.enterText(search, '膝枕');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    tester.widget<ListTile>(packageTile).onTap!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['sharedPoseExtra'], isNot(contains(package.naturalPrompt)));
    expect(saved()['sharedPoseExtra'], contains('holding hands'));
    expect(saved()['selectedIds'], containsAll([
      'scene_bedroom', 'camera_side_view', 'camera_lap_pillow_pov_upward'
    ]));
    expect(saved()['personSelectedIds']['0'], contains('trait_long_hair'));
    expect(saved()['personSelectedIds']['1'], contains('pose_standing'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
