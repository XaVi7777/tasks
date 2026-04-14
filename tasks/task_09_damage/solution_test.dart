import 'package:test/test.dart';
import 'solution.dart';

void main() {
  group('calculateDamage', () {
    test('базовый урон без модификаторов', () {
      expect(
        calculateDamage(
          attack: 20,
          defense: 10,
          attackElement: "огонь",
          defenseElement: "огонь",
        ),
        equals(10),
      );
    });

    test('стихия сильнее — удвоение', () {
      expect(
        calculateDamage(
          attack: 20,
          defense: 10,
          attackElement: "огонь",
          defenseElement: "трава",
        ),
        equals(20),
      );
    });

    test('стихия слабее — уменьшение, округление вверх', () {
      expect(
        calculateDamage(
          attack: 20,
          defense: 10,
          attackElement: "огонь",
          defenseElement: "вода",
        ),
        equals(5),
      );
    });

    test('слабая стихия + нечётный базовый урон округляется вверх', () {
      expect(
        calculateDamage(
          attack: 17,
          defense: 10,
          attackElement: "трава",
          defenseElement: "огонь",
        ),
        equals(4),
      );
    });

    test('критический удар применяется после стихий', () {
      expect(
        calculateDamage(
          attack: 20,
          defense: 10,
          attackElement: "вода",
          defenseElement: "огонь",
          isCritical: true,
        ),
        equals(30),
      );
    });

    test('критический удар округляется вверх', () {
      expect(
        calculateDamage(
          attack: 13,
          defense: 10,
          attackElement: "огонь",
          defenseElement: "огонь",
          isCritical: true,
        ),
        equals(5),
      );
    });

    test('минимальный урон = 1 даже при большой защите', () {
      expect(
        calculateDamage(
          attack: 1,
          defense: 100,
          attackElement: "огонь",
          defenseElement: "огонь",
        ),
        equals(1),
      );
    });

    test('неизвестная стихия — ArgumentError', () {
      expect(
        () => calculateDamage(
          attack: 10,
          defense: 5,
          attackElement: "свет",
          defenseElement: "огонь",
        ),
        throwsArgumentError,
      );
    });

    test('трава > вода', () {
      expect(
        calculateDamage(
          attack: 15,
          defense: 10,
          attackElement: "трава",
          defenseElement: "вода",
        ),
        equals(10),
      );
    });
  });
}
