import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data.dart';
import 'product_list_page.dart';
import 'doctor_visit_page.dart';

class DoctorListPage extends StatefulWidget {
  const DoctorListPage({super.key});

  @override
  State<DoctorListPage> createState() => _DoctorListPageState();
}

class _DoctorListPageState extends State<DoctorListPage> {
  void addDoctor() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Doctor'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Doctor name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                setState(() => doctors.add(name));
                saveData();
              }
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void copyForExcel() {
    final b = StringBuffer('Date\tDoctor\tProduct\tQuantity\n');
    for (final o in orders) {
      final d = '${o.date.day}-${o.date.month}-${o.date.year}';
      b.write('$d\t${o.doctor}\t${o.product}\t${o.qty}\n');
    }
    Clipboard.setData(ClipboardData(text: b.toString()));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Copied. Paste in Excel with Ctrl+V')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Doctors'),
        actions: [
          IconButton(
            icon: const Icon(Icons.table_view),
            tooltip: 'Copy for Excel',
            onPressed: copyForExcel,
          ),
          IconButton(
            icon: const Icon(Icons.medication),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProductListPage()),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: doctors.length,
        itemBuilder: (context, i) => Dismissible(
          key: ValueKey(doctors[i] + i.toString()),
          direction: DismissDirection.endToStart,
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (_) {
            setState(() => doctors.removeAt(i));
            saveData();
          },
          child: ListTile(
            leading: const Icon(Icons.person),
            title: Text(doctors[i]),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DoctorVisitPage(doctor: doctors[i]),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addDoctor,
        child: const Icon(Icons.add),
      ),
    );
  }
}
