import 'package:test/test.dart';
import 'solution.dart';

void main() {
  group('longestWinStreak', () {
    test('серия побед в середине строки', () {
      expect(longestWinStreak("WWWLWWDWW"), equals(3));
    });

    test('одна победа', () {
      expect(longestWinStreak("LLDW"), equals(1));
    });

    test('нет побед вообще', () {
      expect(longestWinStreak("DDLL"), equals(0));
    });

    test('пустая строка', () {
      expect(longestWinStreak(""), equals(0));
    });

    test('некорректный символ', () {
      expect(longestWinStreak("WWX"), equals(-1));
    });

    test('ничья прерывает серию', () {
      expect(longestWinStreak("WWDWW"), equals(2));
    });

    test('вся строка — победы', () {
      expect(longestWinStreak("WWWWW"), equals(5));
    });

    test('регистр важен — нижний регистр некорректен', () {
      expect(longestWinStreak("wwww"), equals(-1));
    });
  });
}
