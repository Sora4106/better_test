import 'person_placement.dart';

enum PersonCopyScope {
  all('整位人物'),
  appearance('角色與外觀'),
  clothing('服裝與換色'),
  pose('表情、姿勢與物件');

  const PersonCopyScope(this.label);
  final String label;

  bool includes(PersonCopyScope section) => this == all || this == section;
}

PersonCopyScope _fieldScope(String name) {
  if (name.startsWith('clothing') ||
      name.startsWith('outfit') ||
      name == 'originalOutfitVariant') {
    return PersonCopyScope.clothing;
  }
  if (const {'poseExtraPositive', 'emotionStageOverrides', 'objectColorKey'}
      .contains(name)) {
    return PersonCopyScope.pose;
  }
  return PersonCopyScope.appearance;
}

/// PersonSlot.fromJson rebuilds the nested lists and maps in the merged data.
Map<String, dynamic> copyPersonFields(Map<String, dynamic> source,
        Map<String, dynamic> target, PersonCopyScope scope) =>
    {
      ...target,
      for (final entry in source.entries)
        if (scope.includes(_fieldScope(entry.key))) entry.key: entry.value,
    };

/// Position and assigned roles in shared actions belong to the destination.
Set<String> copyPersonSelections({
  required Set<String> source,
  required Set<String> target,
  required bool Function(String) include,
  Set<String> sourceRoles = const {},
  Set<String> targetRoles = const {},
}) =>
    {
      for (final id in target)
        if (isPlacementId(id) || targetRoles.contains(id) || !include(id)) id,
      for (final id in source)
        if (!isPlacementId(id) && !sourceRoles.contains(id) && include(id)) id,
    };
