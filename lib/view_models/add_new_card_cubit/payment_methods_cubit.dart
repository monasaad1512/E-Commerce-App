import 'package:ecommerce_app/models/payment_card_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'payment_methods_state.dart';

class PaymentMethodsCubit extends Cubit<PaymentMethodsState> {
  PaymentMethodsCubit() : super(AddNewCardInitial());

  void addNewCard(
    String cardNumber,
    String cardHolderName,
    String expiryDate,
    String cvv,
  ) {
    emit(AddNewCardLoading());
    final newCard = PaymentCardModel(
      id: DateTime.now().toIso8601String(),
      cardNumber: cardNumber,
      cardHolderName: cardHolderName,
      expiryDate: expiryDate,
      cvv: cvv,
    );
    dummyPaymentCards.add(newCard);
    emit(AddNewCardSuccess());
  }

  void fetchPaymentMethods() {
    emit(FetchingPaymentMethods());
    if (dummyPaymentCards.isNotEmpty) {
      emit(FetchedPaymentMethods(dummyPaymentCards));}
      else{
        emit(FetchPaymentMethodsError('No Payment Methods Found'));
      }
    }
  }

