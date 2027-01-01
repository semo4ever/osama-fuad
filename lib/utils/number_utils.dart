double? parseLocalizedPrice(String value) {
  var normalized = value
      .trim()
      .replaceAll('٬', '')
      .replaceAll('٫', '.')
      .replaceAllMapped(RegExp(r'[٠-٩۰-۹]'), (match) {
    final digit = match.group(0)!.codeUnitAt(0);
    final zero = digit >= 0x06f0 ? 0x06f0 : 0x0660;
    return String.fromCharCode(digit - zero + 0x30);
  });
  if (normalized.contains(',') && !normalized.contains('.')) {
    final commaIndex = normalized.lastIndexOf(',');
    final digitsAfter = normalized.substring(commaIndex + 1).trim();
    if (digitsAfter.length <= 2) {
      normalized = normalized.replaceRange(commaIndex, commaIndex + 1, '.');
    } else {
      normalized = normalized.replaceAll(',', '');
    }
  } else {
    normalized = normalized.replaceAll(',', '');
  }
  return normalized.isEmpty ? 0.0 : double.tryParse(normalized);
}
