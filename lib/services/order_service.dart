class OrderService {
  static final List<Map<String, dynamic>> _orders = [];

  static void addOrder(Map<String, dynamic> order) {
    _orders.add(order);
  }

  static List<Map<String, dynamic>> getOrders() {
    return _orders;
  }
}
