class Apod {
  final String title;
  final String explanation;
  final String url;
  final String? hdurl;
  final String mediaType;
  final String date;

  Apod({
    required this.title,
    required this.explanation,
    required this.url,
    this.hdurl,
    required this.mediaType,
    required this.date,
  });

  factory Apod.fromJson(Map<String, dynamic> json) {
    final proxy = 'https://cors-anywhere.herokuapp.com/';
    final originalUrl = json['url'];
    final originalHdUrl = json['hdurl'];

    return Apod(
      title: json['title'],
      explanation: json['explanation'],
      url: originalUrl != null && originalUrl.startsWith('http') ? '$proxy$originalUrl' : originalUrl,
      hdurl: originalHdUrl != null && originalHdUrl.startsWith('http') ? '$proxy$originalHdUrl' : originalHdUrl,
      mediaType: json['media_type'],
      date: json['date'],
    );
  }
}
