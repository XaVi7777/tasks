/// Вычисляет урон от атаки с учётом стихий и критического удара.
///
/// Базовый урон = max(1, attack - defense). Далее — множители за стихии
/// и крит (см. task.md).
int calculateDamage({
  required int attack,
  required int defense,
  required String attackElement,
  required String defenseElement,
  bool isCritical = false,
}) {
  // TODO: реализуйте функцию
  throw UnimplementedError();
}
