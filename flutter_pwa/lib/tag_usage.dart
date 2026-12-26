/// Counts explicit additions only. Restore, import and automatic package
/// contents never count as user selections.
class TagUsage {
  final _counts = <String, int>{};

  int operator [](String id) => _counts[id] ?? 0;
  void record(String id) => _counts[id] = this[id] + 1;

  void restore(Object? raw, Map<String, String> redirects) {
    _counts.clear();
    if (raw is! Map) return;
    for (final entry in raw.entries) {
      final key = entry.key;
      final count = entry.value;
      if (key is! String || key.isEmpty || count is! int || count < 1) continue;
      final id = redirects[key] ?? key;
      _counts[id] = this[id] + count;
    }
  }

  List<String> ranked() =>
      _counts.keys.toList()..sort((a, b) => this[b].compareTo(this[a]));

  Map<String, int> toJson() => Map.of(_counts);
  void clear() => _counts.clear();
}
