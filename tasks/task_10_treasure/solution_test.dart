import 'package:test/test.dart';
import 'solution.dart';

void main() {
  group('shortestPathToTreasure', () {
    test('прямой путь по пустой карте', () {
      expect(
        shortestPathToTreasure([
          "S...X",
        ]),
        equals(4),
      );
    });

    test('карта с препятствиями (пример из условия)', () {
      expect(
        shortestPathToTreasure([
          "S..#.",
          ".##..",
          "..#.X",
          "....#",
        ]),
        equals(8),
      );
    });

    test('сокровище рядом со стартом', () {
      expect(
        shortestPathToTreasure([
          "SX",
        ]),
        equals(1),
      );
    });

    test('сокровище недостижимо — -1', () {
      expect(
        shortestPathToTreasure([
          "S.#X",
          "..#.",
          "..##",
        ]),
        equals(-1),
      );
    });

    test('выбирается ближайшее из нескольких сокровищ', () {
      expect(
        shortestPathToTreasure([
          "X..S..X",
        ]),
        equals(3),
      );
    });

    test('путь вверх по карте', () {
      expect(
        shortestPathToTreasure([
          "X",
          ".",
          ".",
          "S",
        ]),
        equals(3),
      );
    });

    test('нет сокровищ вовсе — -1', () {
      expect(
        shortestPathToTreasure([
          "S..",
          "...",
        ]),
        equals(-1),
      );
    });

    test('обход вокруг скалы', () {
      expect(
        shortestPathToTreasure([
          "S.",
          "#.",
          "X.",
        ]),
        equals(4),
      );
    });
  });
}
