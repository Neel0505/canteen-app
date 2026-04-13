class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String? imageUrl;
  final bool isAvailable;
  final bool isVeg;
  final List<String> tags;
  final int prepTimeMinutes;
  final int? calories;

  const MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    this.imageUrl,
    required this.isAvailable,
    required this.isVeg,
    this.tags = const [],
    this.prepTimeMinutes = 10,
    this.calories,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String,
      imageUrl: json['image_url'] as String?,
      isAvailable: json['is_available'] as bool? ?? true,
      isVeg: json['is_veg'] as bool? ?? true,
      tags: (json['tags'] as List<dynamic>?)?.cast<String>() ?? [],
      prepTimeMinutes: json['prep_time_minutes'] as int? ?? 10,
      calories: json['calories'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'image_url': imageUrl,
      'is_available': isAvailable,
      'is_veg': isVeg,
      'tags': tags,
      'prep_time_minutes': prepTimeMinutes,
      'calories': calories,
    };
  }

  MenuItem copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    String? imageUrl,
    bool? isAvailable,
    bool? isVeg,
    List<String>? tags,
    int? prepTimeMinutes,
    int? calories,
  }) {
    return MenuItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      isAvailable: isAvailable ?? this.isAvailable,
      isVeg: isVeg ?? this.isVeg,
      tags: tags ?? this.tags,
      prepTimeMinutes: prepTimeMinutes ?? this.prepTimeMinutes,
      calories: calories ?? this.calories,
    );
  }
}

// Available categories
class MenuCategory {
  static const String all = 'All';
  static const String breakfast = 'Breakfast';
  static const String lunch = 'Lunch';
  static const String snacks = 'Snacks';
  static const String beverages = 'Beverages';
  static const String combos = 'Combos';

  static const List<String> all_categories = [
    all,
    breakfast,
    lunch,
    snacks,
    beverages,
    combos,
  ];
}
