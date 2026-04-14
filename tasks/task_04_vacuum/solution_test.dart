import 'package:test/test.dart';
import 'solution.dart';

void main() {
  group('vacuumStats', () {
    test('квадратный маршрут возвращается на базу', () {
      final s = vacuumStats("NESW");
      expect(s.returnsHome, isTrue);
      expect(s.maxDistance, equals(2));
      expect(s.uniqueCells, equals(4));
    });

    test('робот не вернулся', () {
      final s = vacuumStats("NN");
      expect(s.returnsHome, isFalse);
      expect(s.maxDistance, equals(2));
      expect(s.uniqueCells, equals(3));
    });

    test('пустой маршрут', () {
      final s = vacuumStats("");
      expect(s.returnsHome, isTrue);
      expect(s.maxDistance, equals(0));
      expect(s.uniqueCells, equals(1));
    });

    test('неизвестные символы игнорируются', () {
      final s = vacuumStats("N?X!E");
      expect(s.returnsHome, isFalse);
      expect(s.maxDistance, equals(2));
      expect(s.uniqueCells, equals(3));
    });

    test('робот возвращается через ту же клетку', () {
      final s = vacuumStats("NSNS");
      expect(s.returnsHome, isTrue);
      expect(s.maxDistance, equals(1));
      expect(s.uniqueCells, equals(2));
    });

    test('длинный маршрут с отдалением', () {
      final s = vacuumStats("NNNNEEEE");
      expect(s.returnsHome, isFalse);
      expect(s.maxDistance, equals(8));
      expect(s.uniqueCells, equals(9));
    });
  });
}
