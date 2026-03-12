class Task {
  final String title;
  final String subtitle;
  int likes;
  final String image;

  Task({
    required this.title,
    required this.subtitle,
    required this.likes,
    required this.image,
  });

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'subtitle': subtitle,
      'likes': likes,
      'image': image,
    };
  }

  // Convert from Map
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      title: map['title'] ?? '',
      subtitle: map['subtitle'] ?? '',
      likes: map['likes'] ?? 0,
      image: map['image'] ?? 'https://picsum.photos/100/100',
    );
  }

  // Copy with method
  Task copyWith({String? title, String? subtitle, int? likes, String? image}) {
    return Task(
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      likes: likes ?? this.likes,
      image: image ?? this.image,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Task && runtimeType == other.runtimeType && title == other.title;

  @override
  int get hashCode => title.hashCode;
}
