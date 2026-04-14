import 'package:test/test.dart';
import 'solution.dart';

void main() {
  group('minutesUntilNextBus', () {
    test('возвращает время до ближайшего автобуса в течение дня', () {
      expect(
        minutesUntilNextBus(["08:00", "12:30", "18:15"], "10:00"),
        equals(150),
      );
    });

    test('возвращает 0, если автобус прямо сейчас', () {
      expect(
        minutesUntilNextBus(["08:00", "12:30", "18:15"], "18:15"),
        equals(0),
      );
    });

    test('переход через полночь — до первого автобуса завтра', () {
      expect(
        minutesUntilNextBus(["08:00", "12:30"], "23:00"),
        equals(540),
      );
    });

    test('пустое расписание возвращает -1', () {
      expect(minutesUntilNextBus([], "10:00"), equals(-1));
    });

    test('расписание не отсортировано', () {
      expect(
        minutesUntilNextBus(["18:15", "08:00", "12:30"], "09:00"),
        equals(210),
      );
    });

    test('выбирает ближайший после текущего, а не первый после полуночи', () {
      expect(
        minutesUntilNextBus(["06:00", "07:00", "08:00"], "06:30"),
        equals(30),
      );
    });

    test('точное совпадение — именно этот автобус, а не следующий', () {
      expect(
        minutesUntilNextBus(["06:00", "07:00"], "06:00"),
        equals(0),
      );
    });
  });
}
