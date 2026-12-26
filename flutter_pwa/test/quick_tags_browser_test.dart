@TestOn('browser')
library;

import 'dart:convert';
// ignore: deprecated_member_use
import 'dart:html' as html;

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/workspace_choice.dart';
import 'support/english_preview.dart';

void main() {
  testWidgets('quick picks, typed search and recent tags respect their target',
      (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().startsWith(
          'ListTile background color or ink splashes may be invisible.'))
        return;
      debugPrint(details.toString());
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const storage = 'betterwaifu_prompt_builder_state_v1';
    html.window.localStorage[storage] = jsonEncode({
      'stepLayoutVersion': 7,
      'personSlots': [
        {'detailed': true, 'originalCharacterZh': '很長很長的原創角色名稱測試不應該溢出畫面'},
        {'detailed': true},
      ],
      'personSelectedIds': {
        '0': ['trait_long_hair'],
        '1': ['pose_standing']
      },
      'selectedIds': ['scene_bedroom'],
    });
    Map saved() => jsonDecode(html.window.localStorage[storage]!) as Map;
    Finder key(String id) => find.byKey(ValueKey(id));
    final search = key('global-tag-search');
    Future<void> settle() async {
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpAndSettle();
    }

    Future<void> tap(String id) async {
      final target = key(id);
      if (id == 'image-adult-switch' && target.evaluate().isEmpty) {
        await tester.drag(search, const Offset(0, 500));
        await tester.pumpAndSettle();
      }
      if (id.startsWith('search-tag-') && target.evaluate().isEmpty) {
        final grid = find.byType(GridView);
        await tester.ensureVisible(grid);
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(target, 160,
            maxScrolls: 8,
            scrollable: find
                .descendant(of: grid, matching: find.byType(Scrollable))
                .first);
      }
      expect(target, findsOneWidget, reason: id);
      await tester.ensureVisible(target);
      await tester.pumpAndSettle();
      await tester.tap(target);
      await settle();
    }

    Future<void> type(String query, {bool enter = false}) async {
      expect(search, findsOneWidget, reason: query);
      await tester.ensureVisible(search);
      await tester.enterText(search, query);
      if (enter) {
        await tester.testTextInput.receiveAction(TextInputAction.search);
      }
      await settle();
    }

    const paw = 'catalog_featured_single_paw_pose';
    const light = 'catalog_featured_window_shadow';
    const bg = 'catalog_featured_strawberry_background';
    const bra = 'catalog_taxonomy_bra_satin_bra';
    app.main();
    await enterImageWorkspace(tester);
    expect(key('quick-tags-lingerie'), findsNothing);
    await tap('search-person-1');
    await tap('quick-tags-cute');
    await tap('search-tag-$paw');
    expect(
        saved()['personSelectedIds']['1'], containsAll([paw, 'pose_standing']));
    expect(saved()['personSelectedIds']['0'], isNot(contains(paw)));
    await tap('quick-tags-lighting');
    await tap('search-tag-$light');
    await type('草莓背景', enter: true);
    await type('strawberry_background', enter: true);
    expect(saved()['selectedIds'], containsAll([light, bg, 'scene_bedroom']));
    await type('paw-shaped pupils', enter: true);
    await type('surprise hug', enter: true);
    expect(saved()['selectedIds'], contains('catalog_featured_surprise_hug'));
    expect(saved()['personSelectedIds']['1'],
        contains('catalog_featured_paw_shaped_pupils'));
    final oldSelections = saved()['personSelectedIds'];
    await type('hair', enter: true);
    expect(saved()['personSelectedIds'], oldSelections);
    final grid = tester.widget<GridView>(find.byType(GridView).first);
    expect(grid.childrenDelegate.estimatedChildCount, greaterThan(160));
    await type('satin bra');
    expect(key('search-tag-$bra'), findsNothing);
    await tap('image-adult-switch');
    await tap('search-tag-$bra');
    expect(saved()['personSelectedIds']['1'], contains(bra));
    await type('');
    await tap('quick-tags-recent');
    expect(key('search-tag-$bra'), findsOneWidget);
    await tap('image-adult-switch');
    expect(key('search-tag-$bra'), findsNothing);
    expect(saved()['personSelectedIds']['1'], contains(bra));
    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await enterImageWorkspace(tester);
    await tap('quick-tags-recent');
    expect(saved()['recentTagIds'], containsAll([paw, light, bg, bra]));
    expect(key('search-tag-$bra'), findsNothing);
    await tap('search-tag-$paw');
    expect(saved()['personSelectedIds']['0'],
        containsAll([paw, 'trait_long_hair']));
    await tap('quick-tags-selected');
    await tap('search-tag-$paw');
    expect(saved()['personSelectedIds']['0'], isNot(contains(paw)));
    expect(saved()['personSelectedIds']['1'], contains(paw));
    await tap('quick-tags-selected');
    await tap('quick-tags-frequent');
    expect(saved()['tagUsageCounts'][paw], 2);
    expect(saved()['tagUsageCounts'][bg], 1);
    expect(key('search-tag-$bra'), findsNothing);
    expect(find.textContaining('2 次 · '), findsOneWidget);
    await tap('quick-tags-frequent');
    await tester.binding.setSurfaceSize(const Size(1440, 1050));
    await tester.pumpAndSettle();
    await tap('quick-tags-suggested');
    expect(key('search-tag-catalog_featured_window_shadow'), findsNothing);
    expect(
        key('search-tag-catalog_featured_paw_print_background'), findsNothing);
    await tap('search-person-1');
    expect(key('search-tag-catalog_featured_paw_print_background'),
        findsOneWidget);
    await tap('search-tag-catalog_featured_paw_print_background');
    expect(saved()['selectedIds'],
        contains('catalog_featured_paw_print_background'));
    await tap('quick-tags-suggested');
    await openEnglishPreview(tester);
    final text = tester
        .widget<TextField>(find.byWidgetPredicate(
            (w) => w is TextField && w.readOnly && w.maxLines == 14))
        .controller!
        .text;
    expect(text, contains('single paw pose'));
    expect(text, contains('paw-shaped pupils'));
    expect(text, contains('window shadow'));
    expect(text, contains('strawberry background'));
    expect(text.indexOf('surprise hug'), greaterThan(text.lastIndexOf(')')));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
