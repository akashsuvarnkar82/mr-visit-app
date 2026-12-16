import 'package:flutter/material.dart';
import 'data.dart';

class DoctorVisitPage extends StatefulWidget {
  final String doctor;
  const DoctorVisitPage({super.key, required this.doctor});

  @override
  State<DoctorVisitPage> createState() => _DoctorVisitPageState();
}

class _DoctorVisitPageState extends State<DoctorVisitPage> {
  void addOrder() {
    if (products.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Add a product first')));
      return;
    }
    String selected = products.first;
    final qtyController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          title: const Text('Add Order'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButton<String>(
                isExpanded: true,
                value: selected,
                items: products
                    .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                    .toList(),
                onChanged: (v) => setD(() => selected = v!),
              ),
              TextField(
                controller: qtyController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(hintText: 'Quantity'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final qty = int.tryParse(qtyController.text.trim());
                if (qty != null && qty > 0) {
                  setState(
                    () => orders.add(
                      Order(widget.doctor, selected, qty, DateTime.now()),
                    ),
                  );
                }
                saveData();
                Navigator.pop(ctx);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final myOrders = orders.where((o) => o.doctor == widget.doctor).toList();
    return Scaffold(
      appBar: AppBar(title: Text(widget.doctor)),
      body: myOrders.isEmpty
          ? const Center(child: Text('No orders yet. Tap + to add.'))
          : ListView.builder(
              itemCount: myOrders.length,
              itemBuilder: (context, i) {
                final o = myOrders[i];
                return Dismissible(
                  key: ObjectKey(o),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    setState(() => orders.remove(o));
                    saveData();
                  },
                  child: ListTile(
                    leading: const Icon(Icons.medication),
                    title: Text(o.product),
                    subtitle: Text(
                      '${o.date.day}-${o.date.month}-${o.date.year}',
                    ),
                    trailing: Text('Qty: ${o.qty}'),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: addOrder,
        child: const Icon(Icons.add),
      ),
    );
  }
}
