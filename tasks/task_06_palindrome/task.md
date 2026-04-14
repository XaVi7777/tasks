# Задача 6. Читается одинаково

Палиндром — слово или фраза, которая читается одинаково слева направо и справа налево.

Напишите функцию `isPalindromeSentence`, которая проверяет, является ли фраза палиндромом, **игнорируя**:

- регистр букв (`А` и `а` считаются одинаковыми);
- пробелы;
- знаки препинания и любые символы, которые не являются буквами и не являются цифрами.

Поддерживайте **русские и латинские** буквы.

Примеры:
```
isPalindromeSentence("А роза упала на лапу Азора") == true
isPalindromeSentence("No lemon, no melon!")        == true
isPalindromeSentence("Hello, world")               == false
isPalindromeSentence("")                           == true
isPalindromeSentence("12321")                      == true
isPalindromeSentence("!!!")                        == true
```

## Запуск теста

```bash
dart test tasks/task_06_palindrome/solution_test.dart
```
