class DuaItem {
  final String id;
  final String title;
  final String text;
  final String reference;
  final String category;

  const DuaItem({
    required this.id,
    required this.title,
    required this.text,
    required this.reference,
    required this.category,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'text': text,
        'reference': reference,
        'category': category,
      };

  factory DuaItem.fromJson(Map<String, dynamic> json) => DuaItem(
        id: json['id'] as String,
        title: json['title'] as String,
        text: json['text'] as String,
        reference: json['reference'] as String,
        category: json['category'] as String,
      );
}
