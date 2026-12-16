// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

enum ProductSize {
  S,
  M,
  L,
  XL;

  static ProductSize fromString(String size) {
    switch (size.toUpperCase()) {
      case 'S':
        return ProductSize.S;
      case 'M':
        return ProductSize.M;
      case 'L':
        return ProductSize.L;
      case 'XL':
        return ProductSize.XL;
      default:
        return ProductSize.S;
    }
  }
}

class ProductItemModel {
  final String id;
  final String name;
  final String imgUrl;
  final String description;
  final double price;
  final bool isFavorite;
  final String category;
  final double avargeRate;

  ProductItemModel({
    required this.id,
    required this.name,
    required this.imgUrl,
    this.description =
        'Lorem Ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
    required this.price,
    this.isFavorite = false,
    required this.category,
    this.avargeRate = 4.5,
  });

  ProductItemModel copyWith({
    String? id,
    String? name,
    String? imgUrl,
    String? description,
    double? price,
    bool? isFavorite,
    String? category,
    double? avargeRate,
  }) {
    return ProductItemModel(
      id: id ?? this.id,
      name: name ?? this.name,
      imgUrl: imgUrl ?? this.imgUrl,
      description: description ?? this.description,
      price: price ?? this.price,
      isFavorite: isFavorite ?? this.isFavorite,
      category: category ?? this.category,
      avargeRate: avargeRate ?? this.avargeRate,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'imgUrl': imgUrl,
      'description': description,
      'price': price,
      'isFavorite': isFavorite,
      'category': category,
      'avargeRate': avargeRate,
    };
  }

  factory ProductItemModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return ProductItemModel(
      id:map['id'] ?? '',
      name: map['name'] as String,
      imgUrl: map['imgUrl'] as String,
      description: map['description'] as String,
      price: map['price'] as double,
      isFavorite: map['isFavorite'] as bool,
      category: map['category'] as String,
      avargeRate: map['avargeRate'] as double,
    );
  }
}

List<ProductItemModel> dummyProducts = [
  ProductItemModel(
    id: '1',
    name: 'Black Shoes',
    imgUrl: 'https://pngimg.com/d/men_shoes_PNG7475.png',
    price: 20,
    category: 'Shoes',
  ),
  ProductItemModel(
    id: '2',
    name: 'Trousers',
    imgUrl:
        'https://static.vecteezy.com/system/resources/previews/036/114/266/original/ai-generated-isolated-pair-of-trousers-fashion-piece-of-clothing-on-a-transparent-background-file-format-png.png',
    price: 30,
    category: 'Clothes',
  ),
  ProductItemModel(
    id: '3',
    name: 'Pack of Tomatoes',
    imgUrl:
        'https://parspng.com/wp-content/uploads/2022/12/tomatopng.parspng.com-6.png',
    price: 10,
    category: 'Groceries',
  ),
  ProductItemModel(
    id: '4',
    name: 'Pack of Potatoes',
    imgUrl: 'https://pngimg.com/d/potato_png2398.png',
    price: 10,
    category: 'Groceries',
  ),
  ProductItemModel(
    id: '5',
    name: 'Pack of Onions',
    imgUrl: 'https://pngimg.com/d/onion_PNG99213.png',
    price: 10,
    category: 'Groceries',
  ),
  ProductItemModel(
    id: '6',
    name: 'Pack of Apples',
    imgUrl: 'https://pngfre.com/wp-content/uploads/apple-43-1024x1015.png',
    price: 10,
    category: 'Fruits',
  ),
  ProductItemModel(
    id: '7',
    name: 'Pack of Oranges',
    imgUrl:
        'https://parspng.com/wp-content/uploads/2022/05/orangepng.parspng.com_-1.png',
    price: 10,
    category: 'Fruits',
  ),
  ProductItemModel(
    id: '8',
    name: 'Pack of Bananas',
    imgUrl:
        'https://static.vecteezy.com/system/resources/previews/059/249/488/large_2x/fresh-bananas-isolated-on-a-clean-transparent-background-ready-for-healthy-snacking-or-cooking-bananas-isolated-on-transparent-background-free-png.png',
    price: 10,
    category: 'Fruits',
  ),
  ProductItemModel(
    id: '9',
    name: 'Pack of Mangoes',
    imgUrl: 'https://purepng.com/public/uploads/large/mango-tgy.png',
    price: 10,
    category: 'Fruits',
  ),
  ProductItemModel(
    id: '10',
    name: 'Sweet Shirt',
    imgUrl:
        'https://i5.walmartimages.com/seo/Frostluinai-Sweatshirt-for-Women-Long-Sleeve-Casual-Pullover-Crew-Neck-Loose-Sweat-Shirts-Plus-Size-Solid-Color-Fall-Sweatshirts-Womens-Sweatshirts_27605c15-0290-4323-99d7-a091e558092d.4f233feea8088f9dc087f9e222ba0027.jpeg',
    price: 15,
    category: 'Clothes',
  ),
  ProductItemModel(
    id: '11',
    name: 'T-shirt',
    imgUrl:
        'https://parspng.com/wp-content/uploads/2022/07/Tshirtpng.parspng.com_.png',
    price: 10,
    category: 'Clothes',
  ),
];
