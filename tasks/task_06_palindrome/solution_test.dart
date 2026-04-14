import 'package:test/test.dart';
import 'solution.dart';

void main() {
  group('isPalindromeSentence', () {
    test('классический русский палиндром', () {
      expect(isPalindromeSentence("А роза упала на лапу Азора"), isTrue);
    });

    test('английский палиндром с пунктуацией', () {
      expect(isPalindromeSentence("No lemon, no melon!"), isTrue);
    });

    test('не палиндром', () {
      expect(isPalindromeSentence("Hello, world"), isFalse);
    });

    test('пустая строка считается палиндромом', () {
      expect(isPalindromeSentence(""), isTrue);
    });

    test('только цифры', () {
      expect(isPalindromeSentence("12321"), isTrue);
    });

    test('только символы без букв', () {
      expect(isPalindromeSentence("!!!"), isTrue);
    });

    test('регистр не влияет', () {
      expect(isPalindromeSentence("Аргентина манит негра"), isTrue);
    });

    test('один символ', () {
      expect(isPalindromeSentence("x"), isTrue);
    });

    test('похожая, но не палиндромная фраза', () {
      expect(isPalindromeSentence("А роза упала на лапу зора"), isFalse);
    });
  });
}
