import 'package:ccl_core/ccl_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Currency & NumberFormatter pre-init assertions', () {
    test('Currency throws AssertionError (not LateInitializationError) before init', () {
      expect(() => Currency.format(10), throwsA(isA<AssertionError>()));
    });

    test('NumberFormatter throws AssertionError (not LateInitializationError) before init', () {
      expect(() => NumberFormatter.format(10), throwsA(isA<AssertionError>()));
    });

    test('Currency & NumberFormatter format after init', () {
      Currency.init(locale: 'en_US', symbol: r'$');
      NumberFormatter.init();
      expect(Currency.format(1234.5), r'$1,234.50');
      expect(NumberFormatter.format(1234), '1,234');
    });
  });

  group('DateTimeExtension & NullDateTimeExtension', () {
    final dt = DateTime(2026, 5, 4, 19, 5, 12);

    test('toDMY uses both separator1 and separator2', () {
      expect(dt.toDMY('/', '.'), '4/5.2026');
      expect(NullDateTimeExtension(dt).toDMY('/', '.'), '4/5.2026');
      const DateTime? nullDt = null;
      expect(nullDt.toDMY('/', '.'), isNull);
    });

    test('toHHmmss includes seconds', () {
      expect(dt.toHHmmss(), '19:05:12');
      expect(NullDateTimeExtension(dt).toHHmmss(), '19:05:12');
      const DateTime? nullDt = null;
      expect(nullDt.toHHmmss(), isNull);
    });
  });

  group('CCLValidators', () {
    test('validatePinCode allows alphanumeric when numbersOnly is false', () {
      expect(
        CCLValidators.validatePinCode('12ab34', length: 6, numbersOnly: false),
        isNull,
      );
      expect(
        CCLValidators.validatePinCode('12ab34', length: 6, numbersOnly: true),
        'Only numbers are allowed',
      );
      expect(
        CCLValidators.validatePinCode('123456', length: 6, numbersOnly: true),
        isNull,
      );
    });

    test('required error message is spelled correctly', () {
      expect(CCLValidators.validateRequired(''), 'This field is required');
      expect(CCLValidators.validateEmail(''), 'This field is required');
      expect(CCLValidators.validateNIC(''), 'This field is required');
      expect(CCLValidators.validateConfirmPassword('', 'abc'), 'This field is required');
      expect(CCLValidators.validatePinCode(''), 'This field is required');
      expect(CCLValidators.validateMobileNumber(''), 'This field is required');
    });
  });
}
