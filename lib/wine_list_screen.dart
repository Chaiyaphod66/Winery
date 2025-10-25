import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/wine_provider.dart';
import 'wine_detail_screen.dart';

class WineListScreen extends StatefulWidget {
  const WineListScreen({super.key});

  @override
  State<WineListScreen> createState() => _WineListScreenState();
}

class _WineListScreenState extends State<WineListScreen> {
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    Provider.of<WineProvider>(context, listen: false).fetchWines();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการไวน์ทั้งหมด 🍇'),
        backgroundColor: const Color(0xFF7E57C2),
        foregroundColor: Colors.white,
      ),
      body: Consumer<WineProvider>(
        builder: (context, provider, child) {
          final wines = provider.wines.where((wine) {
            final query = searchQuery.toLowerCase();
            return wine.name.toLowerCase().contains(query) ||
                wine.type.toLowerCase().contains(query) ||
                wine.country.toLowerCase().contains(query);
          }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: 'ค้นหาไวน์...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: (v) => setState(() => searchQuery = v),
                ),
              ),
              Expanded(
                child: wines.isEmpty
                    ? const Center(child: Text('ยังไม่มีไวน์ในคลัง 🍷'))
                    : ListView.builder(
                        itemCount: wines.length,
                        itemBuilder: (context, index) {
                          final wine = wines[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            child: ListTile(
                              title: Text(wine.name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                              subtitle:
                                  Text('${wine.type} • ${wine.country} (${wine.year})'),
                              trailing: const Icon(Icons.arrow_forward_ios),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        WineDetailScreen(wine: wine),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
