/// Preserve the existing full-state wrapper and older unwrapped backups.
Map<String, dynamic> encodePromptBackup(Map<String, dynamic> state,
        {DateTime? createdAt}) =>
    {
      'backupFormat': 'betterwaifu-full-state',
      'schemaVersion': 3,
      'createdAt': (createdAt ?? DateTime.now()).toIso8601String(),
      'state': state,
    };

Map<String, dynamic>? decodePromptBackup(dynamic decoded) {
  if (decoded is! Map) return null;
  final root = Map<String, dynamic>.from(decoded);
  final state = root['state'];
  if (root['backupFormat'] == 'betterwaifu-full-state' && state is Map) {
    return Map<String, dynamic>.from(state);
  }
  if (root.containsKey('selectedIds') || root.containsKey('personSlots')) {
    return root;
  }
  return null;
}
