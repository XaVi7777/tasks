# Задача 3. Сжатие сообщения (RLE)

Реализуйте две функции — кодирование и декодирование строки алгоритмом **Run-Length Encoding**.

### `String rleEncode(String input)`

Каждый непрерывный блок одинаковых символов заменяется на `<символ><количество>`. Если символ встречается один раз — число **всё равно ставится** (`a1`).

```
rleEncode("aaabbc") == "a3b2c1"
rleEncode("")       == ""
rleEncode("x")      == "x1"
```

### `String rleDecode(String input)`

Обратное преобразование. Число может быть многозначным.

```
rleDecode("a3b2c1")  == "aaabbc"
rleDecode("a12")     == "aaaaaaaaaaaa"
rleDecode("")        == ""
```

Гарантируется, что в `rleDecode` вход корректен (символ всегда не-цифра, за ним идут цифры).

## Запуск теста

```bash
dart test tasks/task_03_rle/solution_test.dart
```
