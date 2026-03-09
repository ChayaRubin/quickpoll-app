String? validateNonEmpty(String? value, [String fieldName = 'Field']) {
  if (value == null || value.trim().isEmpty) return '$fieldName is required';
  return null;
}

String? validatePollOptions(List<String> options) {
  if (options.length < 2) return 'At least 2 options are required';
  final trimmed = options.map((o) => o.trim()).where((o) => o.isNotEmpty).toList();
  if (trimmed.length < 2) return 'At least 2 non-empty options are required';
  return null;
}

bool isPollFormValid(String question, List<String> options) {
  return validateNonEmpty(question, 'Question') == null &&
      validatePollOptions(options) == null;
}
