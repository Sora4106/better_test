import 'dart:convert';
import 'package:betterwaifu_prompt_builder/prompt_backup_codec.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('old unwrapped JSON imports without changing person selections', () {
    final old = jsonDecode(
        '{"personSlots":[{"gender":"女性"},{"gender":"男性"}],"personSelectedIds":{"0":["shirt"],"1":["skirt"]}}');
    expect(decodePromptBackup(old), old);
    expect(decodePromptBackup(old)!['autoSortPrompt'], isNull);
  });
  test('new JSON round trip preserves configuration and all existing data', () {
    final state = <String, dynamic>{
      'personSlots': [
        {'gender': '女性'},
        {'gender': '男性'}
      ],
      'personSelectedIds': {
        '0': ['shirt'],
        '1': ['skirt']
      },
      'sharedPoseExtra': 'holding hands',
      'autoSortPrompt': true,
      'promptSortMode': 'clothing',
      'sortBlockedByModel': {'wai_v17': 'sample'},
      'sortLockedGroups': '(1girl, long hair)',
    };
    final restored =
        decodePromptBackup(jsonDecode(jsonEncode(encodePromptBackup(state))));
    expect(restored, state);
    expect(decodePromptBackup({'unknown': true}), isNull);
  });
}
