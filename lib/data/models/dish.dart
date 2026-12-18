/// Модель блюда (слой Model).
class Dish {
  const Dish({
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.category,
  });

  final int id;
  final String title;

  /// Цена в рублях.
  final int price;
  final String imageUrl;
  final String category;
}
