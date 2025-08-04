class Clothe {
  final int id;
  final String title;
  final String thumbnail;
  final double price;

  Clothe({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.price
  });

factory Clothe.fromJson(Map<String,dynamic> json) => Clothe(
  id: json['id'], 
  title: json['title'], 
  thumbnail: json['thumbnail'], 
  price: json['price']);

}
