import 'prompt_sort_dictionary.dart';
import 'prompt_sort_rules.dart';

class PromptModelProfile {
  const PromptModelProfile(
      {required this.id,
      required this.label,
      required this.orders,
      this.blockedTags = const [],
      this.dictionary = promptCategoryDictionary,
      this.clothingSubcategories = promptClothingSubcategories,
      this.conflicts = promptConflictRules});
  final String id;
  final String label;
  final Map<String, List<String>> orders;
  final List<String> blockedTags;
  final Map<String, String> dictionary;
  final Map<String, String> clothingSubcategories;
  final Map<String, Set<String>> conflicts;
}

/// Add model profiles here without changing the sorting engine.
const promptModelProfiles = <PromptModelProfile>[
  PromptModelProfile(id: 'wai_v17', label: 'WAI Illustrious v17', orders: {
    'general': [
      'quality',
      'count',
      'identity',
      'appearance',
      'clothing',
      'expression',
      'pose',
      'camera',
      'background',
      'lighting',
      'uncategorized'
    ],
    'clothing': [
      'quality',
      'count',
      'identity',
      'clothing',
      'appearance',
      'camera',
      'pose',
      'expression',
      'background',
      'lighting',
      'uncategorized'
    ],
    'composition': [
      'quality',
      'count',
      'identity',
      'camera',
      'appearance',
      'pose',
      'expression',
      'clothing',
      'background',
      'lighting',
      'uncategorized'
    ],
  }),
];
