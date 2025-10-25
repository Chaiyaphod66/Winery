import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/wine_model.dart';
import 'providers/wine_provider.dart';

class AddWineScreen extends StatefulWidget {
  const AddWineScreen({super.key});

  @override
  State<AddWineScreen> createState() => _AddWineScreenState();
}

class _AddWineScreenState extends State<AddWineScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final yearCtrl = TextEditingController();
  final countryCtrl = TextEditingController();
  final typeCtrl = TextEditingController();
  final notesCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เพิ่มไวน์ใหม่ 🍇'),
        backgroundColor: const Color(0xFF7E57C2),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'ชื่อไวน์'),
                validator: (v) => v!.isEmpty ? 'กรอกชื่อไวน์' : null,
              ),
              TextFormField(
                controller: yearCtrl,
                decoration: const InputDecoration(labelText: 'ปีที่ผลิต'),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: countryCtrl,
                decoration: const InputDecoration(labelText: 'ประเทศ'),
              ),
              TextFormField(
                controller: typeCtrl,
                decoration: const InputDecoration(labelText: 'ประเภท (แดง/ขาว/โรเซ่)'),
              ),
              TextFormField(
                controller: notesCtrl,
                decoration: const InputDecoration(labelText: 'โน้ตชิม'),
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text('บันทึกไวน์'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7E57C2),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final newWine = Wine(
                      name: nameCtrl.text,
                      year: int.tryParse(yearCtrl.text) ?? 0,
                      country: countryCtrl.text,
                      type: typeCtrl.text,
                      notes: notesCtrl.text,
                    );
                    await Provider.of<WineProvider>(context, listen: false)
                        .addWine(newWine);
                    Navigator.pop(context);
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
