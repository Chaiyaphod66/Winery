import 'package:flutter/material.dart';
import 'models/wine_model.dart';

class WineDetailScreen extends StatelessWidget {
  final Wine wine;
  const WineDetailScreen({super.key, required this.wine});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(wine.name),
        backgroundColor: const Color(0xFF7E57C2),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(Icons.wine_bar, size: 100, color: Color(0xFF7E57C2)),
            ),
            const SizedBox(height: 20),
            Text(
              '${wine.name} (${wine.year})',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A148C),
              ),
            ),
            const SizedBox(height: 8),
            Text('ประเทศ: ${wine.country}',
                style: const TextStyle(fontSize: 18, color: Colors.black87)),
            Text('ประเภท: ${wine.type}',
                style: const TextStyle(fontSize: 18, color: Colors.black87)),
            const Divider(height: 30),
            Text('โน้ตชิม:',
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(
              wine.notes.isNotEmpty ? wine.notes : 'ยังไม่มีบันทึก',
              style: const TextStyle(fontSize: 16, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
