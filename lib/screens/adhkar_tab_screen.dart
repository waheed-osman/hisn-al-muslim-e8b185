import 'package:flutter/material.dart';
import '../services/data_service.dart';
import '../widgets/star_watermark.dart';
import 'adhkar_detail_screen.dart';

class AdhkarTabScreen extends StatelessWidget {
  const AdhkarTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = DataService.categories;

    return Scaffold(
      appBar: AppBar(
        title: const Text('الذكر اليومي'),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: StarWatermark(size: 24),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  Icons.auto_stories_rounded,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              title: Text(
                cat.title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(cat.description),
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AdhkarDetailScreen(category: cat),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
