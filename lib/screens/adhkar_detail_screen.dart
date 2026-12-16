import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/adhkar_item.dart';
import '../providers/app_provider.dart';
import '../services/data_service.dart';
import '../widgets/star_watermark.dart';

class AdhkarDetailScreen extends StatefulWidget {
  final AdhkarCategory category;

  const AdhkarDetailScreen({super.key, required this.category});

  @override
  State<AdhkarDetailScreen> createState() => _AdhkarDetailScreenState();
}

class _AdhkarDetailScreenState extends State<AdhkarDetailScreen> {
  late List<AdhkarItem> items;
  final Map<String, int> counts = {};

  @override
  void initState() {
    super.initState();
    items = DataService.getAdhkarForCategory(widget.category.id);
    for (var item in items) {
      counts[item.id] = item.count;
    }
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.title),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: StarWatermark(size: 24),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final currentCount = counts[item.id] ?? 0;
          final isCompleted = currentCount == 0;

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      if (item.reference != null)
                        Chip(
                          label: Text(
                            item.reference!,
                            style: const TextStyle(fontSize: 11),
                          ),
                          backgroundColor: Theme.of(context)
                              .colorScheme
                              .secondary
                              .withValues(alpha: 0.1),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item.text,
                    style: TextStyle(
                      fontSize: appProvider.fontSize,
                      height: 1.6,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (item.virtue != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .primary
                            .withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'الفضل: ${item.virtue}',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'المتبقي: $currentCount',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isCompleted
                              ? Theme.of(context).colorScheme.secondary
                              : Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: isCompleted
                            ? null
                            : () {
                                setState(() {
                                  counts[item.id] = currentCount - 1;
                                });
                                appProvider.incrementCompleted();
                              },
                        icon: Icon(
                          isCompleted
                              ? Icons.check_circle_rounded
                              : Icons.touch_app_rounded,
                        ),
                        label: Text(isCompleted ? 'تم الذكر' : 'اضغط للتسبيح'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isCompleted
                              ? Theme.of(context).colorScheme.secondary
                              : Theme.of(context).colorScheme.primary,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
