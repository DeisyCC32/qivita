
class Medicine {
  final String id;
  final String name;
  final String image;
  final double rating;
  final double price;
  final String benefits;
  final String ingredients;
  final String usage;
  final String warnings;
  final String netWeight;
  final String bpomNumber;
  final String halalStatus;
  final List<String> stores;

  const Medicine({
    required this.id,
    required this.name,
    required this.image,
    required this.rating,
    required this.price,
    required this.benefits,
    required this.ingredients,
    required this.usage,
    required this.warnings,
    required this.netWeight,
    required this.bpomNumber,
    required this.halalStatus,
    required this.stores,
  });
}
