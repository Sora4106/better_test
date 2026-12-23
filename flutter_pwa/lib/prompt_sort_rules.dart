/// Conservative rules only: warnings are preferable to destructive guesses.
const promptConflictRules = <String, Set<String>>{
  'framing': {'full body', 'thigh-up', 'upper body'},
  'posture': {'standing', 'sitting', 'kneeling'},
  'camera angle': {'high-angle view', 'low-angle view'},
  'eyes': {'open eyes', 'closed eyes'},
};
