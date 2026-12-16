class AdhkarItem {
  final String id;
  final String categoryId;
  final String title;
  final String text;
  final String? reference;
  final int count;
  final String? virtue;

  const AdhkarItem({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.text,
    this.reference,
    required this.count,
    this.virtue,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'categoryId': categoryId,
        'title': title,
        'text': text,
        'reference': reference,
        'count': count,
        'virtue': virtue,
      };

  factory AdhkarItem.fromJson(Map<String, dynamic> json) => AdhkarItem(
        id: json['id'] as String,
        categoryId: json['categoryId'] as String,
        title: json['title'] as String,
        text: json['text'] as String,
        reference: json['reference'] as String?,
        count: json['count'] as int,
        virtue: json['virtue'] as String?,
      );
}

class AdhkarCategory {
  final String id;
  final String title;
  final String iconName;
  final String description;

  const AdhkarCategory({
    required this.id,
    required this.title,
    required this.iconName,
    required this.description,
  });
}
