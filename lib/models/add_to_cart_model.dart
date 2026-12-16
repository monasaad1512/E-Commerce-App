// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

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

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'productItem': productItem.toMap(),
      'size': size.name,
      'quantity': quantity,
    };
  }

  factory AddToCartModel.fromMap(Map<String, dynamic> map) {
    return AddToCartModel(
      id: map['id'] as String,
      productItem: ProductItemModel.fromMap(map['productItem'] as Map<String,dynamic>),
      size: ProductSize.fromString(map['size']),
      quantity: map['quantity'] as int,
    );
  }


}

List<AddToCartModel> dummyCart = [];
