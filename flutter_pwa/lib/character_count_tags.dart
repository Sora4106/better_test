/// Danbooru's character-count categories use an open-ended bucket from six.
String characterCountTag(int count, String singular, String plural) {
  if (count <= 0) return '';
  if (count == 1) return '1$singular';
  if (count >= 6) return '6+$plural';
  return '$count$plural';
}

/// Composition labels derived from the configured characters, not focus.
List<String> characterCompositionTags({
  required int girls,
  required int boys,
  required int others,
}) {
  final total = girls + boys + others;
  return [
    if (total == 1) 'solo',
    if (total == 2) 'duo',
    if (girls >= 2) 'multiple girls',
    if (boys >= 2) 'multiple boys',
    if (others >= 2) 'multiple others',
  ];
}

/// The '+' is a lower bound, so a reverse import cannot recover an exact count.
bool isOpenEndedCharacterCountTag(String token) => RegExp(
      r'^\s*\d+\s*\+\s*(girls?|boys?|others?)\s*$',
      caseSensitive: false,
    ).hasMatch(token.replaceAll('_', ' '));

bool isExactCharacterCountTag(String token) => RegExp(
      r'^\s*\d+\s*(girls?|boys?|others?|people?|persons?)\s*$',
      caseSensitive: false,
    ).hasMatch(token.replaceAll('_', ' '));
