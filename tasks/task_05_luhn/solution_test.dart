import 'package:test/test.dart';
import 'solution.dart';

void main() {
  group('isValidCardNumber', () {
    test('валидный номер с пробелами', () {
      expect(isValidCardNumber("4539 1488 0343 6467"), isTrue);
    });

    test('валидный номер без пробелов', () {
      expect(isValidCardNumber("4539148803436467"), isTrue);
    });

    test('невалидный номер (проваливает Луна)', () {
      expect(isValidCardNumber("8273 1232 7352 0569"), isFalse);
    });

    test('буквы — невалидно', () {
      expect(isValidCardNumber("abcd efgh ijkl mnop"), isFalse);
    });

    test('пустая строка — невалидно', () {
      expect(isValidCardNumber(""), isFalse);
    });

    test('слишком короткий номер', () {
      expect(isValidCardNumber("4539148"), isFalse);
    });

    test('слишком длинный номер', () {
      expect(isValidCardNumber("4" * 20), isFalse);
    });

    test('валидный 13-значный номер', () {
      expect(isValidCardNumber("4222222222222"), isTrue);
    });

    test('номер со спецсимволами невалиден', () {
      expect(isValidCardNumber("4539-1488-0343-6467"), isFalse);
    });
  });
}
