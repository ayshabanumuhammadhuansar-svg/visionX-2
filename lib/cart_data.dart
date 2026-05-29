class CartItem {
  final String brand;
  final String name;
  final int price;
  final String image;
  int quantity;

  CartItem({
    required this.brand,
    required this.name,
    required this.price,
    required this.image,
    required this.quantity,
  });
}

class CartManager {
  static final List<CartItem> items = [];

  static void addItem(CartItem newItem) {
    // Check if item already exists
    int index = items.indexWhere((item) => item.name == newItem.name);
    if (index != -1) {
      items[index].quantity += newItem.quantity;
    } else {
      items.add(newItem);
    }
  }

  static int get subTotal => items.fold(0, (sum, item) => sum + (item.price * item.quantity));
  static int get total => subTotal + 110 - 40; // Shipping and discount
}
