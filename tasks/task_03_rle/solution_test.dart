import 'package:test/test.dart';
import 'solution.dart';

void main() {
  group('rleEncode', () {
    test('простой пример', () {
      expect(rleEncode("aaabbc"), equals("a3b2c1"));
    });

    test('одиночный символ кодируется с единицей', () {
      expect(rleEncode("x"), equals("x1"));
    });

    test('пустая строка', () {
      expect(rleEncode(""), equals(""));
    });

    test('все символы разные', () {
      expect(rleEncode("abcd"), equals("a1b1c1d1"));
    });

    test('одинаковые символы не подряд — разные блоки', () {
      expect(rleEncode("aabbaa"), equals("a2b2a2"));
    });

    test('длинный блок (> 9)', () {
      expect(rleEncode("a" * 12), equals("a12"));
    });
  });

  group('rleDecode', () {
    test('простой пример', () {
      expect(rleDecode("a3b2c1"), equals("aaabbc"));
    });

    test('многозначное число', () {
      expect(rleDecode("a12"), equals("a" * 12));
    });

    test('пустая строка', () {
      expect(rleDecode(""), equals(""));
    });

    test('encode → decode возвращает исходную строку', () {
      const original = "zzzaaabbcdddd";
      expect(rleDecode(rleEncode(original)), equals(original));
    });
  });
}
