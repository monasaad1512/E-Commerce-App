import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_app/models/add_to_cart_model.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());
  int quantity = 1;

  void getCartItems() {
    emit(CartLoading());
    emit(CartLoaded(cartItems: dummyCart));
  }

  void incrementCounter(String id, [int? initialValue]) {
    if (initialValue != null) {
      quantity = initialValue;
    }
    quantity++;
    emit(QuantityCounterLoaded(value: quantity, id: id));
  }

  void decrementCounter(String id, [int? initialValue]) {
    if (initialValue != null) {
      quantity = initialValue;
    }
    quantity--;
    emit(QuantityCounterLoaded(value: quantity, id: id));
  }
}
