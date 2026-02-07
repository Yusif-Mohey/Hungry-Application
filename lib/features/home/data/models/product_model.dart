class ProductModel {
  int id;
  String name, image, desc, rating, price;
  ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.desc,
    required this.rating,
    required this.price,
  });
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      desc: json['description'],
      name: json['name'],
      image: json['image'],
      price: json['price'],
      rating: json['rating'],
    );
  }
}
