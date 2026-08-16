class Quote {
  final int id;
  final String text;
  final String author;
  final String image;

  Quote({
    required this.id,
    required this.text,
    required this.author,
    required this.image,
  });

  factory Quote.fromMap(Map<String, dynamic> map) {
    return Quote(
      id: map['id'],
      text: map['text'],
      author: map['author'],
      image: map['image'],
    );
  }
}

class Category {
  final int id;
  final String name;
  final String slug;
  final String color;
  final String icon;
  final List<Quote> quotes;

  Category({
    required this.id,
    required this.name,
    required this.slug,
    required this.color,
    required this.icon,
    required this.quotes,
  });

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'],
      name: map['name'],
      slug: map['slug'],
      color: map['color'],
      icon: map['icon'],
      quotes: (map['quotes'] as List).map((q) => Quote.fromMap(q)).toList(),
    );
  }
}
