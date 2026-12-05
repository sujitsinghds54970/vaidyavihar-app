class JsonContractException implements Exception {
  const JsonContractException(this.message);

  final String message;

  @override
  String toString() => message;
}

Map<String, Object?> requireJsonObject(Object? value, String field) {
  if (value is! Map) {
    throw JsonContractException('$field must be an object.');
  }
  final result = <String, Object?>{};
  for (final entry in value.entries) {
    if (entry.key is! String) {
      throw JsonContractException('$field contains a non-string key.');
    }
    result[entry.key as String] = entry.value;
  }
  return result;
}

String requireJsonString(Map<String, Object?> json, String key) {
  final value = json[key];
  if (value is! String || value.trim().isEmpty) {
    throw JsonContractException('$key must be a non-empty string.');
  }
  return value;
}

int requireJsonInt(Map<String, Object?> json, String key) {
  final value = json[key];
  if (value is! int || value < 0) {
    throw JsonContractException('$key must be a non-negative integer.');
  }
  return value;
}

bool optionalJsonBool(
  Map<String, Object?> json,
  String key, {
  bool defaultValue = false,
}) {
  final value = json[key];
  if (value == null) return defaultValue;
  if (value is! bool) {
    throw JsonContractException('$key must be a boolean.');
  }
  return value;
}
