class News {
  final int id;
  final String title;
  final String body;
  final String imageUrl;
  final String date;

  News({
    required this.id,
    required this.title,
    required this.body,
    required this.imageUrl,
    required this.date,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      imageUrl: 'https://picsum.photos/seed/${json['id']}/800/450',
      date: 'Oct 24, 2023', // Mock date as API doesn't provide one
    );
  }
}
