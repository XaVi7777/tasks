import 'package:test/test.dart';
import 'solution.dart';

void main() {
  group('tournamentTable', () {
    test('базовый пример из условия', () {
      expect(
        tournamentTable([
          "Барс - Лев 3:1",
          "Лев - Орёл 2:2",
          "Барс - Орёл 0:0",
        ]),
        equals(["Барс", "Орёл", "Лев"]),
      );
    });

    test('разница голов при равенстве очков', () {
      expect(
        tournamentTable([
          "A - B 5:0",
          "C - D 1:0",
        ]),
        equals(["A", "C", "B", "D"]),
      );
    });

    test('при полном равенстве — сортировка по алфавиту', () {
      expect(
        tournamentTable([
          "Волк - Гусь 1:1",
        ]),
        equals(["Волк", "Гусь"]),
      );
    });

    test('пустой список возвращает пустой список', () {
      expect(tournamentTable([]), equals(<String>[]));
    });

    test('одна команда — одна строка', () {
      expect(
        tournamentTable(["Альфа - Бета 2:0"]),
        equals(["Альфа", "Бета"]),
      );
    });

    test('многозначные счета', () {
      expect(
        tournamentTable(["A - B 10:12"]),
        equals(["B", "A"]),
      );
    });
  });
}
