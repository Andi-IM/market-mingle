class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final bool featured;
  final double rating;
  final String category;
  final bool inStock;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.featured = false,
    this.rating = 0.0,
    required this.category,
    this.inStock = true,
  });
}

class CartItem {
  final Product product;
  final int quantity;

  CartItem({
    required this.product,
    required this.quantity,
  });
}

class Order {
  final String id;
  final List<CartItem> items;
  final double total;
  final OrderStatus status;
  final DateTime date;

  Order({
    required this.id,
    required this.items,
    required this.total,
    required this.status,
    required this.date,
  });
}

enum OrderStatus {
  pending,
  processing,
  shipped,
  delivered,
}