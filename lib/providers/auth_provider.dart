import 'package:flutter/foundation.dart';
import '../models/product.dart';

class AuthProvider extends ChangeNotifier {
  User? _user;
  bool _isLoggedIn = false;
  List<Order> _orders = [];

  User? get user => _user;
  bool get isLoggedIn => _isLoggedIn;
  List<Order> get orders => _orders;

  void login(String email, String password) {
    _user = User(
      name: 'Alexandra Moore',
      email: email,
      phone: '+1 (212) 555-0198',
      avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
    );
    _isLoggedIn = true;
    _orders = _generateSampleOrders();
    notifyListeners();
  }

  void register(String name, String email, String phone, String password) {
    _user = User(
      name: name,
      email: email,
      phone: phone,
    );
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _user = null;
    _isLoggedIn = false;
    _orders = [];
    notifyListeners();
  }

  List<Order> _generateSampleOrders() {
    return [
      Order(
        id: 'EST-29481',
        date: DateTime.now().subtract(const Duration(days: 2)),
        items: [],
        totalAmount: 495.00,
        status: 'In Transit',
        estimatedDelivery: DateTime.now().add(const Duration(days: 3)),
      ),
      Order(
        id: 'EST-28319',
        date: DateTime.now().subtract(const Duration(days: 15)),
        items: [],
        totalAmount: 428.00,
        status: 'Delivered',
      ),
      Order(
        id: 'EST-27104',
        date: DateTime.now().subtract(const Duration(days: 25)),
        items: [],
        totalAmount: 195.00,
        status: 'Delivered',
      ),
      Order(
        id: 'EST-26002',
        date: DateTime.now().subtract(const Duration(days: 40)),
        items: [],
        totalAmount: 85.00,
        status: 'Returned',
      ),
    ];
  }
}