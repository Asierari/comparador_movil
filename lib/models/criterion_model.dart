enum CriterionType {
  number,     // Precio, batería, GHz
  scale,      // 1–5, 1–10
  boolean,    // Sí / No
}

enum CriterionDirection {
  higherIsBetter,
  lowerIsBetter,
}

class Criterion {
  final String id;
  final String name;
  final CriterionType type;
  final CriterionDirection direction;

  /// Peso relativo (ej: 0.0 – 1.0 o 0 – 100)
  final double weight;

  /// Solo para scale
  final double? minValue;
  final double? maxValue;

  const Criterion({
    required this.id,
    required this.name,
    required this.type,
    required this.direction,
    required this.weight,
    this.minValue,
    this.maxValue,
  });
}

class CriterionValue {
  final String criterionId;
  final double value;

  const CriterionValue({
    required this.criterionId,
    required this.value,
  });
}
