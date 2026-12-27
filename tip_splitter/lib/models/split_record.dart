/// One saved bill split, shown on the History tab.
class SplitRecord {
  final double bill;
  final double tipPercent;
  final int people;
  final double total;
  final double perPerson;
  final DateTime date;

  const SplitRecord({
    required this.bill,
    required this.tipPercent,
    required this.people,
    required this.total,
    required this.perPerson,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'bill': bill,
        'tipPercent': tipPercent,
        'people': people,
        'total': total,
        'perPerson': perPerson,
        'date': date.toIso8601String(),
      };

  factory SplitRecord.fromJson(Map<String, dynamic> json) => SplitRecord(
        bill: (json['bill'] as num).toDouble(),
        tipPercent: (json['tipPercent'] as num).toDouble(),
        people: json['people'] as int,
        total: (json['total'] as num).toDouble(),
        perPerson: (json['perPerson'] as num).toDouble(),
        date: DateTime.parse(json['date'] as String),
      );
}
