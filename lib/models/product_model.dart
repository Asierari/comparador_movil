import 'criterion_model.dart';

class Product {
  final String id;
  final String name;
  final String? imageUrl;

  /// Valores por criterio
  final List<CriterionValue> values;

  const Product({
    required this.id,
    required this.name,
    this.imageUrl,
    required this.values,
  });

  double? valueFor(String criterionId) {
    return values
        .firstWhere(
          (v) => v.criterionId == criterionId,
          orElse: () => const CriterionValue(
            criterionId: '',
            value: double.nan,
          ),
        )
        .value;
  }
}
