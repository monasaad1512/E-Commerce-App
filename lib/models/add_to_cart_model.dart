import 'package:ecommerce_app/models/product_item_model.dart';

class AddToCartModel {
  final String id;
  final ProductItemModel productItem;
  final ProductSize size;
  final int quantity;

  AddToCartModel({
    required this.id,
    required this.size,
    required this.quantity,
    required this.productItem,
  });

  AddToCartModel copyWith({
    String? id,
    ProductSize? size,
    int? quantity,
    ProductItemModel? productItem,
  }) {
    return AddToCartModel(
      id: id ?? this.id,
      size: size ?? this.size,
      quantity: quantity ?? this.quantity,
      productItem: productItem ?? this.productItem,
    );
  }

  double get totalPrice => productItem.price * quantity;
}

List<AddToCartModel> dummyCart = [];
