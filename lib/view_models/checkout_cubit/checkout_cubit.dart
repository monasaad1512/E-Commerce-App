import 'package:ecommerce_app/models/location_item_model.dart';
import 'package:ecommerce_app/models/payment_card_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_app/models/add_to_cart_model.dart';

part 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit() : super(CheckoutInitial());

  void getCartItems() {
    emit(CheckoutLoading());
    final cartItems = dummyCart;
    final subtotal = cartItems.fold<double>(
      0,
      (prevoius, item) => prevoius + (item.productItem.price * item.quantity),
    );
    final numOfProducts = cartItems.fold<int>(
      0,
      (previous, item) => previous + item.quantity,
    );
    final PaymentCardModel? chossenPaymentCard = dummyPaymentCards.firstWhere(
      (element) => element.isChosen == true,
      orElse: () => dummyPaymentCards.first,
    );
    final chosenAddress = dummyLocations.firstWhere(
      (element) => element.isChosen == true,
      orElse: () => dummyLocations.first,
    );
    emit(
      CheckoutLoaded(
        cartItems: cartItems,
        totalAmount: subtotal + 10,
        numOfProducts: numOfProducts,
        chossenPaymentCard: chossenPaymentCard, chosenAddress: chosenAddress,
        
      ),
    );
  }
}
