import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_app/models/add_to_cart_model.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());
  int quantity = 1;

  void getCartItems() {
    emit(CartLoading());

    emit(CartLoaded(cartItems: dummyCart, subtotal: _subtotal));
  }

  void incrementCounter(String id, [int? initialValue]) {
    if (initialValue != null) {
      quantity = initialValue;
    }
    quantity++;
    final index = dummyCart.indexWhere((item) => item.productItem.id == id);
    dummyCart[index] = dummyCart[index].copyWith(quantity: quantity);
    emit(QuantityCounterLoaded(value: quantity, id: id));
    emit(SubtotalUpdated(subtotal: _subtotal));
  }

  void decrementCounter(String id, [int? initialValue]) {
    if (initialValue != null) {
      quantity = initialValue;
    }
    quantity--;
    final index = dummyCart.indexWhere((item) => item.productItem.id == id);
    dummyCart[index] = dummyCart[index].copyWith(quantity: quantity);
    emit(QuantityCounterLoaded(value: quantity, id: id));
    emit(SubtotalUpdated(subtotal: _subtotal));
  }

  double get _subtotal => dummyCart.fold<double>(
    0,
    (previous, item) => previous + item.productItem.price * item.quantity,
  );
}
