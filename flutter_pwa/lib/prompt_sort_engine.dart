import 'prompt_model_profiles.dart';

class PromptTagMetadata {
  const PromptTagMetadata(
      {required this.category,
      this.group,
      this.priority = 0,
      this.conflictGroup,
      this.explicitChoice});
  final String category;
  final String? group;
  final int priority;
  final String? conflictGroup;

  /// Null means provenance is unknown; never discard such conflicts.
  final bool? explicitChoice;
}

class PromptSortResult {
  const PromptSortResult(this.text, this.warnings);
  final String text;
  final List<String> warnings;
}

/// Split only on top-level commas; preserve escaped punctuation and contents.
List<String> splitPromptGroups(String source) {
  final parts = <String>[];
  var depth = 0;
  var start = 0;
  var escaped = false;
  String? quote;
  for (var i = 0; i < source.length; i++) {
    final char = source[i];
    if (escaped) {
      escaped = false;
      continue;
    }
    if (char == r'\') {
      escaped = true;
      continue;
    }
    if (char == '"') {
      quote = quote == null ? char : null;
      continue;
    }
    if (quote != null) continue;
    if (char == '(' || char == '[' || char == '{') depth++;
    if (char == ')' || char == ']' || char == '}') depth--;
    if (depth < 0) return [source];
    if (char == ',' && depth == 0) {
      final item = source.substring(start, i).trim();
      if (item.isNotEmpty) parts.add(item);
      start = i + 1;
    }
  }
  if (depth != 0 || quote != null) return [source];
  final item = source.substring(start).trim();
  if (item.isNotEmpty) parts.add(item);
  return parts;
}

String _key(String value) => value.trim().toLowerCase();
final _count = RegExp(
    r'^(?:\d+\+?(?:girls?|boys?|others?)|solo|duo|multiple (?:girls|boys|others))$',
    caseSensitive: false);
final _person =
    RegExp(r'^\s*\(\s*1(?:girl|boy|other)\s*,', caseSensitive: false);
final _weighted = RegExp(r':\s*[+-]?(?:\d+(?:\.\d+)?|\.\d+)\s*\)$');

PromptSortResult organizePrompt(
  String source, {
  required PromptModelProfile profile,
  required String mode,
  Map<String, PromptTagMetadata> metadata = const {},
  Map<int, PromptTagMetadata> occurrenceMetadata = const {},
  Set<String> lockedTags = const {},
  List<String> blockedTags = const [],
  bool preserveOrder = false,
  bool unsafeUngroupedMultiplePeople = false,
}) {
  final warnings = <String>[];
  final blocked = {...profile.blockedTags.map(_key), ...blockedTags.map(_key)}
    ..remove('');
  final order = profile.orders[mode] ?? profile.orders.values.first;
  final lookup = <String, PromptTagMetadata>{
    for (final e in metadata.entries) _key(e.key): e.value
  };
  final locked = lockedTags.map(_key).toSet();

  PromptTagMetadata describe(String item) {
    final key = _key(item);
    if (_person.hasMatch(item))
      return const PromptTagMetadata(category: 'identity');
    if (_count.hasMatch(key)) return const PromptTagMetadata(category: 'count');
    if (item.startsWith('(') && item.endsWith(')')) {
      final inner = item
          .substring(1, item.length - 1)
          .replaceFirst(RegExp(r':\s*[+-]?(?:\d+(?:\.\d+)?|\.\d+)\s*$'), '');
      final groups = splitPromptGroups(inner);
      if (groups.length == 1 && groups.first == item) {
        return const PromptTagMetadata(category: 'uncategorized');
      }
      final categories = groups
          .map(describe)
          .map((meta) => meta.category)
          .where((category) => category != 'uncategorized')
          .toSet();
      if (categories.length == 1)
        return PromptTagMetadata(category: categories.single);
      if (categories.contains('clothing'))
        return const PromptTagMetadata(category: 'clothing');
    }
    return lookup[key] ??
        PromptTagMetadata(
            category: profile.dictionary[key] ?? 'uncategorized',
            group: profile.clothingSubcategories[key]);
  }

  List<String> process(String text, String scope, {bool insidePerson = false}) {
    final parts = splitPromptGroups(text);
    final seen = <String>{};
    final conflict = <String, Set<String>>{};
    final items = <({String text, PromptTagMetadata meta, int index})>[];
    void inspect(String value) {
      final key = _key(value);
      if (blocked.contains(key)) warnings.add('$scope：禁用詞 $value');
      for (final rule in profile.conflicts.entries) {
        if (rule.value.contains(key)) {
          conflict.putIfAbsent(rule.key, () => <String>{}).add(value);
        }
      }
      final info = describe(value);
      if (info.conflictGroup != null) {
        conflict
            .putIfAbsent('custom:${info.conflictGroup}', () => <String>{})
            .add(value);
      }
      if (value.startsWith('(') &&
          value.endsWith(')') &&
          !_person.hasMatch(value)) {
        final inner = value
            .substring(1, value.length - 1)
            .replaceFirst(RegExp(r':\s*[+-]?(?:\d+(?:\.\d+)?|\.\d+)\s*$'), '');
        for (final nested in splitPromptGroups(inner)) {
          inspect(nested);
        }
      }
    }

    for (var i = 0; i < parts.length; i++) {
      var part = parts[i];
      final person = _person.hasMatch(part);
      // A person block is a locked ownership boundary. Reorder inside it only
      // when it is unweighted; all other parentheses are atomic by default.
      if (person &&
          part.endsWith(')') &&
          !_weighted.hasMatch(part) &&
          !preserveOrder &&
          !locked.contains(_key(part))) {
        final inner = part.substring(1, part.length - 1);
        part =
            '(${process(inner, '人物 ${i + 1}', insidePerson: true).join(', ')})';
      } else if (person && part.endsWith(')')) {
        final inner = part
            .substring(1, part.length - 1)
            .replaceFirst(RegExp(r':\s*[+-]?(?:\d+(?:\.\d+)?|\.\d+)\s*$'), '');
        process(inner, '人物 ${i + 1}', insidePerson: true);
      }
      final key = _key(part);
      final info =
          (!insidePerson ? occurrenceMetadata[i] : null) ?? describe(part);
      if (!person) inspect(part);
      // Identical text in different categories or different person scopes is
      // intentionally distinct; full blocks are never removed as duplicates.
      final duplicateKey = '${info.category}\u0000$key';
      if (!person &&
          info.group != '__ambiguous__' &&
          seen.contains(duplicateKey)) continue;
      if (!person && info.group != '__ambiguous__') seen.add(duplicateKey);
      items.add((text: part, meta: info, index: i));
    }
    for (final entry in conflict.entries) {
      if (entry.value.length <= 1) continue;
      final matched =
          items.where((item) => entry.value.contains(item.text)).toList();
      final chosen =
          matched.where((item) => item.meta.explicitChoice == true).toList();
      final defaults =
          matched.where((item) => item.meta.explicitChoice == false).toList();
      if (chosen.length == 1 &&
          defaults.length == matched.length - 1 &&
          matched.length == entry.value.length) {
        items.removeWhere((item) => defaults.contains(item));
      } else {
        warnings.add('$scope：可能衝突 ${entry.value.join(' / ')}');
      }
    }
    if (!preserveOrder) {
      items.sort((a, b) {
        int rank(String category) {
          final n = order.indexOf(category);
          return n < 0 ? order.length : n;
        }

        final category = rank(a.meta.category).compareTo(rank(b.meta.category));
        if (category != 0) return category;
        final priority = a.meta.priority.compareTo(b.meta.priority);
        return priority != 0 ? priority : a.index.compareTo(b.index);
      });
    }
    return items.map((item) => item.text).toList();
  }

  // Without person delimiters, redistribution can corrupt attribution.
  final hold = preserveOrder || unsafeUngroupedMultiplePeople;
  if (unsafeUngroupedMultiplePeople)
    warnings.add('多人且未使用人物分組括號：已保留原始順序，避免混淆角色。');
  if (hold) {
    // Analysis is still safe; keep every original token unchanged.
    organizePrompt(source,
            profile: profile,
            mode: mode,
            metadata: metadata,
            occurrenceMetadata: occurrenceMetadata,
            blockedTags: blockedTags,
            lockedTags: lockedTags,
            preserveOrder: false)
        .warnings
        .forEach(warnings.add);
    return PromptSortResult(source, warnings.toSet().toList());
  }
  return PromptSortResult(
      process(source, '共用').join(', '), warnings.toSet().toList());
}
