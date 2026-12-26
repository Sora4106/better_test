import 'dart:convert';
import 'package:betterwaifu_prompt_builder/prompt_history.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('history never nests libraries or aliases live person state', () {
    final slot = {'gender': '女性'};
    final raw = {
      'personSlots': [slot],
      'selectedIds': ['blue'],
      'presets': [1],
      'promptHistory': [1],
      'tagUsageCounts': {'blue': 5},
      'customTags': [1]
    };
    final snapshot = selectionSnapshot(raw);
    slot['gender'] = '男性';
    expect(snapshot.keys, unorderedEquals(['personSlots', 'selectedIds']));
    expect(snapshot['personSlots'][0]['gender'], '女性');
    final history = PromptHistory()..restore(null);
    for (var i = 0; i < 14; i++) {
      final entry = PromptHistoryEntry(DateTime(2026), 'p$i', 'n', snapshot);
      history
        ..record(entry)
        ..record(entry);
    }
    final restored = PromptHistory()..restore(jsonDecode(jsonEncode(history)));
    expect(restored.entries.length, 10);
    expect(restored.entries.first.positive, 'p13');
    expect(restored.entries.last.positive, 'p4');
    expect(
        restored.record(
            PromptHistoryEntry(DateTime.now(), 'x' * 300001, '', snapshot)),
        isFalse);
    expect(restored.entries.length, 10);
  });
}
