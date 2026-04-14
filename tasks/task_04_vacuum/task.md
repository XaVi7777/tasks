# Задача 4. Робот-пылесос

Робот-пылесос получает последовательность команд в виде строки. Каждый символ — шаг на 1 метр:

- `N` — север (вверх, +1 по Y)
- `S` — юг (вниз, -1 по Y)
- `E` — восток (+1 по X)
- `W` — запад (-1 по X)

Напишите функцию `vacuumStats`, которая принимает строку команд и возвращает запись (`record`) с тремя полями:

```dart
({bool returnsHome, int maxDistance, int uniqueCells})
```

- `returnsHome` — вернулся ли робот в точку старта `(0,0)` в конце пути.
- `maxDistance` — максимальное **манхэттенское расстояние** `|x|+|y|` от базы за всё время движения (включая старт).
- `uniqueCells` — сколько различных клеток робот посетил (включая старт).

Неизвестные символы **игнорируются** (не меняют состояние робота).

Примеры:
```
vacuumStats("NESW")  // returnsHome: true,  maxDistance: 2, uniqueCells: 4
vacuumStats("NN")    // returnsHome: false, maxDistance: 2, uniqueCells: 3
vacuumStats("")      // returnsHome: true,  maxDistance: 0, uniqueCells: 1
```

## Запуск теста

```bash
dart test tasks/task_04_vacuum/solution_test.dart
```
