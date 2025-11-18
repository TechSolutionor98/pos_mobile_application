class CartItem {
  final String name;
  final String image;
   double price;
  int quantity;
  double discount;
  bool isPercentage;

  CartItem({
    required this.name,
    required this.image,
    required this.price,
    this.quantity = 1,
    this.discount = 0,
    this.isPercentage = false,
  });

  double get total {
    final gross = price * quantity;
    final discAmount = isPercentage ? (gross * discount / 100) : discount;
    return (gross - discAmount).clamp(0, double.infinity);
  }
}
