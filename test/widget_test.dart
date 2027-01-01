import 'package:flutter_test/flutter_test.dart';
import 'package:thalajat_almaalla/utils/number_utils.dart';

void main() {
  test('localized prices are normalized', () {
    expect(parseLocalizedPrice('١٢٣٫٥٠'), 123.50);
    expect(parseLocalizedPrice('۱۲۳,۵۰'), 123.50);
    expect(parseLocalizedPrice('123.50'), 123.50);
    expect(parseLocalizedPrice('123,50'), 123.50);
    expect(parseLocalizedPrice('1,234'), 1234);
  });
}
