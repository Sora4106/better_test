import 'dart:convert';

/// A restorable selection contains references to user's library items, never
/// another copy of that library, its saved presets or history.
Map<String, dynamic> selectionSnapshot(Map<String, dynamic> state) {
  const exclude = {
    'customTags',
    'customCharacters',
    'originalCharacterPresets',
    'presets',
    'combinations',
    'promptHistory',
    'recentTagIds',
    'recentCharacterIds',
    'tagUsageCounts',
    'customNegativeTranslations',
    'unregisteredPositiveTags',
  };
  return jsonDecode(jsonEncode({
    for (final e in state.entries)
      if (!exclude.contains(e.key)) e.key: e.value,
  })) as Map<String, dynamic>;
}

class PromptHistoryEntry {
  PromptHistoryEntry(this.time, this.positive, this.negative, this.selection);

  final DateTime time;
  final String positive;
  final String negative;
  final Map<String, dynamic> selection;
  late final int size = jsonEncode(toJson()).length;

  Map<String, dynamic> toJson() => {
        'time': time.toIso8601String(),
        'positive': positive,
        'negative': negative,
        'selection': selection,
      };
}

class PromptHistory {
  static const limit = 10;
  static const maxChars = 300000;
  final entries = <PromptHistoryEntry>[];

  bool record(PromptHistoryEntry entry) {
    if (entry.size > maxChars) return false;
    if (entries.isNotEmpty) {
      final last = entries.first;
      if (entry.positive == last.positive &&
          entry.negative == last.negative &&
          jsonEncode(entry.selection) == jsonEncode(last.selection)) {
        return true;
      }
    }
    entries.insert(0, entry);
    while (entries.length > limit ||
        entries.fold<int>(0, (total, e) => total + e.size) > maxChars) {
      entries.removeLast();
    }
    return true;
  }

  void restore(Object? raw) {
    entries.clear();
    if (raw is! List) return;
    for (final item in raw.take(limit).toList().reversed) {
      if (item is! Map || item['selection'] is! Map) continue;
      final time = DateTime.tryParse('${item['time']}');
      final selection =
          selectionSnapshot(Map<String, dynamic>.from(item['selection']));
      if (time == null ||
          selection['personSlots'] is! List ||
          selection['selectedIds'] is! List) continue;
      record(PromptHistoryEntry(time, '${item['positive'] ?? ''}',
          '${item['negative'] ?? ''}', selection));
    }
  }

  List<Map<String, dynamic>> toJson() =>
      entries.map((e) => e.toJson()).toList();
}
