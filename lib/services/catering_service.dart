import '../models/order.dart';
import '../models/dessert.dart';

class CateringService {
  static List<Order> _orders = [];

  static List<Dessert> getDesserts() {
    return [
      Dessert(
        name: 'Chocolate Cake',
        description: 'Rich, moist chocolate cake with ganache',
        price: 45.99,
        imageUrl:
            'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
        category: 'Cakes',
      ),
      Dessert(
        name: 'Vanilla Cupcakes',
        description: 'Light and fluffy vanilla cupcakes',
        price: 24.99,
        imageUrl:
            'https://images.unsplash.com/photo-1587668178277-295251f900ce?w=400',
        category: 'Cupcakes',
      ),
      Dessert(
        name: 'Fruit Tarts',
        description: 'Fresh seasonal fruit on pastry cream',
        price: 35.99,
        imageUrl:
            'https://images.unsplash.com/photo-1565958011703-44f9829ba187?w=400',
        category: 'Tarts',
      ),
    ];
  }

  static void addOrder(Order order) {
    _orders.add(order);
  }

  static List<Order> getOrders() {
    return _orders;
  }
}
