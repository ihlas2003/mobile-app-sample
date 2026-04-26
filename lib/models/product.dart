class Product {
  final String id;
  final String name;
  final String brand;
  final double price;
  final double? originalPrice;
  final List<String> images;
  final List<String> colors;
  final List<String> sizes;
  final String description;
  final double rating;
  final int reviewCount;
  final bool isNew;
  final bool isBestSeller;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    this.originalPrice,
    required this.images,
    required this.colors,
    required this.sizes,
    required this.description,
    required this.rating,
    required this.reviewCount,
    this.isNew = false,
    this.isBestSeller = false,
    required this.category,
  });

  double get discountPercentage {
    if (originalPrice == null) return 0;
    return ((originalPrice! - price) / originalPrice!) * 100;
  }

  bool get hasDiscount => originalPrice != null && originalPrice! > price;
}

class CartItem {
  final Product product;
  final int quantity;
  final String selectedColor;
  final String selectedSize;

  CartItem({
    required this.product,
    required this.quantity,
    required this.selectedColor,
    required this.selectedSize,
  });

  double get totalPrice => product.price * quantity;
}

class Order {
  final String id;
  final DateTime date;
  final List<CartItem> items;
  final double totalAmount;
  final String status;
  final String? trackingNumber;
  final DateTime? estimatedDelivery;

  Order({
    required this.id,
    required this.date,
    required this.items,
    required this.totalAmount,
    required this.status,
    this.trackingNumber,
    this.estimatedDelivery,
  });
}

class User {
  final String name;
  final String email;
  final String phone;
  final String? avatarUrl;

  User({
    required this.name,
    required this.email,
    required this.phone,
    this.avatarUrl,
  });
}