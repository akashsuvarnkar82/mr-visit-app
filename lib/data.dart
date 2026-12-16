import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class Order {
  final String doctor;
  final String product;
  final int qty;
  final DateTime date;
  Order(this.doctor, this.product, this.qty, this.date);

  String toJson() => jsonEncode({
        'd': doctor,
        'p': product,
        'q': qty,
        't': date.toIso8601String(),
      });

  factory Order.fromJson(String s) {
    final m = jsonDecode(s);
    return Order(m['d'], m['p'], m['q'], DateTime.parse(m['t']));
  }
}

final List<String> doctors = [];
final List<String> products = [];
final List<Order> orders = [];

Future<void> loadData() async {
  final prefs = await SharedPreferences.getInstance();
  doctors
    ..clear()
    ..addAll(prefs.getStringList('doctors') ?? ['Dr. Sample Sharma']);
  products
    ..clear()
    ..addAll(prefs.getStringList('products') ?? ['Paracetamol 500mg']);
  orders
    ..clear()
    ..addAll((prefs.getStringList('orders') ?? []).map(Order.fromJson));
}

Future<void> saveData() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setStringList('doctors', doctors);
  await prefs.setStringList('products', products);
  await prefs.setStringList('orders', orders.map((o) => o.toJson()).toList());
}
