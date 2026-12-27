/// Holds the result of a bill split.
class SplitResult {
  final double tipAmount;
  final double total;
  final double perPerson;

  const SplitResult({
    required this.tipAmount,
    required this.total,
    required this.perPerson,
  });
}

/// Pure function, so it is easy to unit test.
SplitResult calculateSplit({
  required double bill,
  required double tipPercent,
  required int people,
}) {
  final tipAmount = bill * tipPercent / 100;
  final total = bill + tipAmount;
  final perPerson = total / people;
  return SplitResult(
    tipAmount: tipAmount,
    total: total,
    perPerson: perPerson,
  );
}
