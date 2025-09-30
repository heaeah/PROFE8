class Order {
  final String id;
  final String dessertName;
  final int quantity;
  final DateTime deliveryDate;
  final double totalPrice;
  final String status;

  Order({
    required this.id,
    required this.dessertName,
    required this.quantity,
    required this.deliveryDate,
    required this.totalPrice,
    required this.status,
  });
}
