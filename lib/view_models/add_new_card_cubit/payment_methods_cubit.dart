import 'package:ecommerce_app/models/payment_card_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'payment_methods_state.dart';

class PaymentMethodsCubit extends Cubit<PaymentMethodsState> {
  PaymentMethodsCubit() : super(PaymntMethodsInitial());
  String? selectedPaymentId;

  List<PaymentCardModel> get availablePaymentCards => dummyPaymentCards;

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
      final chosenPaymentMethod = dummyPaymentCards.firstWhere(
        (paymentCards) => paymentCards.isChosen == true,
        orElse: () => dummyPaymentCards.first,
      );
      selectedPaymentId = chosenPaymentMethod.id;
      emit(FetchedPaymentMethods(dummyPaymentCards));
      emit(PaymentMethodChosen(chosenPaymentMethod));
    } else {
      emit(FetchPaymentMethodsError('No Payment Methods Found'));
    }
  }

  void changePaymentMethod(String id) {
    selectedPaymentId = id;
    var tempChosenPaymentMethod = dummyPaymentCards.firstWhere(
      (paymentCard) => paymentCard.id == selectedPaymentId,
    );
    emit(PaymentMethodChosen(tempChosenPaymentMethod));
  }

  void confirmPaymentMethod() {
    emit(ConfirmPaymentLoading());
    var chosenPaymentMethod = dummyPaymentCards.firstWhere(
      (paymentCard) => paymentCard.id == selectedPaymentId,
      orElse: () => dummyPaymentCards.firstWhere(
        (paymentCard) => paymentCard.isChosen,
        orElse: () => dummyPaymentCards.first,
      ),
    );

    var previousPaymentMethod = dummyPaymentCards.firstWhere(
      (paymentCard) => paymentCard.isChosen == true,
      orElse: () => dummyPaymentCards.first,
    );

    previousPaymentMethod = previousPaymentMethod.copyWith(isChosen: false);
    chosenPaymentMethod = chosenPaymentMethod.copyWith(isChosen: true);

    final previousIndex = dummyPaymentCards.indexWhere(
      (paymentCard) => paymentCard.id == previousPaymentMethod.id,
    );
    final chosenIndex = dummyPaymentCards.indexWhere(
      (paymentCard) => paymentCard.id == chosenPaymentMethod.id,
    );
    dummyPaymentCards[previousIndex] = previousPaymentMethod;
    dummyPaymentCards[chosenIndex] = chosenPaymentMethod;
    emit(ConfirmPaymentSuccess());
  }
}
