@TestOn('browser')
library;

// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:convert';

import 'package:betterwaifu_prompt_builder/main.dart' as app;
import 'package:betterwaifu_prompt_builder/outfit_reference_catalog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/workspace_choice.dart';

void main() {
  testWidgets('character outfits are available to everyone and preserve identity',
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
        {'detailed': true, 'originalCharacterEn': 'Custom Hero'},
        {'detailed': true, 'characterId': 'saa_elsword_rena'},
        {'detailed': true, 'characterId': 'saa_elsword_aisha'},
      ],
      'personSelectedIds': {
        '0': ['trait_long_hair'],
        '1': ['pose_standing'],
        '2': ['pose_standing'],
      },
      'selectedIds': ['scene_bedroom'],
      'stepLayoutVersion': 7,
    });
    final aishaOutfit = outfitReferencePresets.firstWhere(
        (preset) => preset.id == 'taxonomy_costume_elsword_aisha_elemental_master');
    expect(aishaOutfit.contextPhrases, isNotEmpty);
    final contextIds = aishaOutfit.contextPhrases
        .map((phrase) => 'outfit_context_${aishaOutfit.id}_${phrase.id}')
        .toSet();
    Map saved() => jsonDecode(html.window.localStorage[stateKey]!) as Map;
    app.main();
    await enterImageWorkspace(tester);
    final search = find.byWidgetPredicate((widget) => widget is TextField &&
        widget.decoration?.hintText == '搜尋中英文標籤、姿勢套件、服裝套裝…');
    Future<Finder> outfit(String query, String title) async {
      await tester.enterText(search, query);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      return find.widgetWithText(ListTile, title);
    }

    final homewear = await outfit('藤宮朔夜', '藤宮朔夜・奶油綠居家睡裙');
    expect(homewear, findsOneWidget);
    tester.widget<ListTile>(homewear).onTap!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['personSelectedIds']['0'], containsAll([
      'trait_long_hair',
      'outfit_phrase_daitoshokan_fujimiya_sakuya_cream_sage_homewear',
    ]));
    tester.widget<ListTile>(homewear).onTap!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['personSelectedIds']['0'], contains('trait_long_hair'));

    final classOutfit = await outfit('愛莎 元素師', aishaOutfit.name);
    expect(classOutfit, findsOneWidget);
    tester.widget<ListTile>(classOutfit).onTap!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    final firstIds = (saved()['personSelectedIds']['0'] as List).cast<String>();
    expect(firstIds, contains('outfit_phrase_${aishaOutfit.id}'));
    expect(firstIds, contains('trait_long_hair'));
    expect(firstIds.toSet().intersection(contextIds), isEmpty);
    expect(saved()['personSlots'][0]['originalCharacterEn'], 'Custom Hero');

    final personDropdown = find.byWidgetPredicate((widget) =>
        widget is DropdownButton<int> && widget.value == 0);
    expect(personDropdown, findsOneWidget);
    tester.widget<DropdownButton<int>>(personDropdown).onChanged!(1);
    await tester.pumpAndSettle();
    tester.widget<ListTile>(classOutfit).onTap!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    final otherIds = (saved()['personSelectedIds']['1'] as List).cast<String>();
    expect(otherIds, contains('outfit_phrase_${aishaOutfit.id}'));
    expect(otherIds, contains('pose_standing'));
    expect(otherIds.toSet().intersection(contextIds), isEmpty);
    expect(saved()['personSlots'][1]['characterId'], 'saa_elsword_rena');

    final ownerDropdown = find.byWidgetPredicate((widget) =>
        widget is DropdownButton<int> && widget.value == 1);
    tester.widget<DropdownButton<int>>(ownerDropdown).onChanged!(2);
    await tester.pumpAndSettle();
    tester.widget<ListTile>(classOutfit).onTap!();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    final ownerIds = (saved()['personSelectedIds']['2'] as List).cast<String>();
    expect(ownerIds, contains('outfit_phrase_${aishaOutfit.id}'));
    expect(ownerIds, contains('pose_standing'));
    expect(ownerIds.toSet(), containsAll(contextIds));
    expect(saved()['personSlots'][2]['characterId'], 'saa_elsword_aisha');
    expect(saved()['selectedIds'], contains('scene_bedroom'));

    await tester.pumpWidget(const SizedBox.shrink());
    app.main();
    await enterImageWorkspace(tester);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    final restored = saved();
    expect((restored['personSelectedIds']['0'] as List).toSet()
        .intersection(contextIds), isEmpty);
    expect((restored['personSelectedIds']['1'] as List).toSet()
        .intersection(contextIds), isEmpty);
    expect((restored['personSelectedIds']['2'] as List).toSet(),
        containsAll(contextIds));
    tester.widget<FilledButton>(
        find.byKey(const ValueKey('home-navigation-step-3'))).onPressed!();
    await tester.pumpAndSettle();
    final panel = find.byKey(const PageStorageKey<String>('outfit-reference-0'));
    expect(panel, findsOneWidget);
    await tester.ensureVisible(panel);
    await tester.tap(panel);
    await tester.pumpAndSettle();
    final category = find.widgetWithText(ChoiceChip, '艾爾之光・轉職服裝');
    expect(category, findsOneWidget);
    tester.widget<ChoiceChip>(category).onSelected!(true);
    await tester.pumpAndSettle();
    expect(find.text(aishaOutfit.name), findsWidgets);
    final section = aishaOutfit.unifiedPhraseSections.first;
    final sectionChip = find.widgetWithText(
        FilterChip, '${section.zh}・提示詞使用中');
    expect(sectionChip, findsOneWidget);
    tester.widget<FilterChip>(sectionChip).onSelected!(false);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(saved()['outfitReferenceHiddenSectionsByPerson']['0'][aishaOutfit.id],
        contains(section.id));
    expect(saved()['personSelectedIds']['0'], contains('outfit_phrase_${aishaOutfit.id}'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
