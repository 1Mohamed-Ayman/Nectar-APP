import 'dart:ui';

class ProductModel {
  final int id;
  final String name;
  final String image;
  int quantity;
  final double price;
  Color? color;

  ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.quantity,
    required this.price,
    this.color,
  });
}

List<ProductModel> exProducts = [
  ProductModel(
    id: 1,
    name: 'Apple',
    image: 'assets/images/apple.png',
    quantity: 1,
    price: 3.5,
  ),
  ProductModel(
    id: 2,
    name: 'Banana',
    image: 'assets/images/Banana.png',
    quantity: 1,
    price: 2.0,
  ),
  ProductModel(
    id: 3,
    name: 'Orange',
    image: 'assets/images/apple.png',
    quantity: 1,
    price: 4.0,
  ),
  ProductModel(
    id: 4,
    name: 'Grapes',
    image: 'assets/images/guafa.png',
    quantity: 1,
    price: 5.0,
  ),
  ProductModel(
    id: 5,
    name: 'Mango',
    image: 'assets/images/apple.png',
    quantity: 1,
    price: 6.0,
  ),
];

List<ProductModel> offerProducts = [
  ProductModel(
    id: 6,
    name: 'Apple',
    image: 'assets/images/1veg.png',
    quantity: 1,
    price: 3.5,
  ),
  ProductModel(
    id: 7,
    name: 'Banana',
    image: 'assets/images/2oil.png',
    quantity: 1,
    price: 2.0,
  ),
  ProductModel(
    id: 8,
    name: 'Orange',
    image: 'assets/images/3fish.png',
    quantity: 1,
    price: 4.0,
  ),
  ProductModel(
    id: 9,
    name: 'Grapes',
    image: 'assets/images/4bakery.png',
    quantity: 1,
    price: 5.0,
  ),
  ProductModel(
    id: 10,
    name: 'Mango',
    image: 'assets/images/5Milk.png',
    quantity: 1,
    price: 6.0,
  ),
  ProductModel(
    id: 11,
    name: 'Grapes',
    image: 'assets/images/6familypepsi.png',
    quantity: 1,
    price: 5.0,
  ),
];
List<ProductModel> sodaProducts = [
  ProductModel(
    id: 6,
    name: 'Apple',
    image: 'assets/images/1veg.png',
    quantity: 1,
    price: 3.5,
  ),
  ProductModel(
    id: 7,
    name: 'Banana',
    image: 'assets/images/2oil.png',
    quantity: 1,
    price: 2.0,
  ),
  ProductModel(
    id: 8,
    name: 'Apple',
    image: 'assets/images/1veg.png',
    quantity: 1,
    price: 3.5,
  ),
];
List<ProductModel> exploreProducts = [
  ProductModel(
    id: 6,
    name: 'Apple',
    image: 'assets/images/1veg.png',
    quantity: 1,
    price: 3.5,
    color: Color(0xFF53B1751A),
  ),
  ProductModel(
    id: 7,
    name: 'Banana',
    image: 'assets/images/2oil.png',
    quantity: 1,
    price: 2.0,
    color: Color(0xFFF8A44C1A),
  ),
  ProductModel(
    id: 8,
    name: 'Apple',
    image: 'assets/images/1veg.png',
    quantity: 1,
    price: 3.5,
    color: Color(0xFFD3B0E040),
  ),
  ProductModel(
    id: 9,
    name: 'Banana',
    image: 'assets/images/2oil.png',
    quantity: 1,
    price: 2.0,
    color: Color(0xFFFDE59840),
  ),
  ProductModel(
    id: 10,
    name: 'Apple',
    image: 'assets/images/1veg.png',
    quantity: 1,
    price: 3.5,
    color: Color(0xFFFB7DFF540),
  ),
];
