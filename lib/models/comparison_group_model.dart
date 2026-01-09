import 'criterion_model.dart';
import 'product_model.dart';

class ComparisonGroup {
  final String id;
  final String name;
  final String? description;

  final List<Criterion> criteria;
  final List<Product> products;

  const ComparisonGroup({
    required this.id,
    required this.name,
    this.description,
    required this.criteria,
    required this.products,
  });
}
