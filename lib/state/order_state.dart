import 'package:flutter/material.dart';

class CartItem {
  final String menuItemId;
  final String name;
  final int price;
  int quantity;
  String note;

  CartItem({
    required this.menuItemId,
    required this.name,
    required this.price,
    this.quantity = 1,
    this.note = '',
  });
}

class OrderState extends ChangeNotifier {
  String? restaurantId;
  String? branchId;
  String? tableId;
  String? customerId;

  final List<CartItem> items = [];

  bool get isDineIn => tableId != null;
  bool get isOnline => tableId == null;

  int get totalAmount =>
      items.fold(0, (sum, item) => sum + item.price * item.quantity);

  void setContext({
    required String restaurantId,
    required String branchId,
    String? tableId,
  }) {
    this.restaurantId = restaurantId;
    this.branchId = branchId;
    this.tableId = tableId;
    notifyListeners();
  }

  void setCustomer(String customerId) {
    this.customerId = customerId;
    notifyListeners();
  }

  void addItem(CartItem item) {
    final existing = items.where((e) => e.menuItemId == item.menuItemId);
    if (existing.isNotEmpty) {
      existing.first.quantity++;
    } else {
      items.add(item);
    }
    notifyListeners();
  }

  void updateQuantity(String menuItemId, int quantity) {
    final item = items.firstWhere((e) => e.menuItemId == menuItemId, orElse: () => throw 'Item not found');
    item.quantity = quantity.clamp(1, 999); // tối thiểu 1, tối đa 999
    notifyListeners();
  }

  void updateNote(String menuItemId, String note) {
    final item = items.firstWhere((e) => e.menuItemId == menuItemId, orElse: () => throw 'Item not found');
    item.note = note;
    notifyListeners();
  }

  void removeItem(String menuItemId) {
    items.removeWhere((e) => e.menuItemId == menuItemId);
    notifyListeners();
  }

  void clear() {
    items.clear();
    customerId = null;
    tableId = null;
    notifyListeners();
  }
}
