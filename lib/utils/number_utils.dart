double? parseLocalizedPrice(String value) {
  final normalized = value
      .trim()
      .replaceAll(',', '')
      .replaceAll('٬', '')
      .replaceAll('٫', '.')
      .replaceAllMapped(RegExp(r'[٠-٩۰-۹]'), (match) {
    final digit = match.group(0)!.codeUnitAt(0);
    final zero = digit >= 0x06f0 ? 0x06f0 : 0x0660;
    return String.fromCharCode(digit - zero + 0x30);
  });
  return normalized.isEmpty ? 0.0 : double.tryParse(normalized);
}
