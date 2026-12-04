import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/models/product_item_model.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit() : super(ProductDetailsInitial());

  void getProductDetails(String id) {
    emit(ProductDetailsLoading());
    Future.delayed(const Duration(seconds: 1), () {
      final selectedProducts = dummyProducts.firstWhere(
        (item) => item.id == id,
      );
      emit(ProductDetailsLoaded(product: selectedProducts));
    });
  }

  void incrementCounter(String id) {
    final selectedIndex = dummyProducts.indexWhere((item) => item.id == id);
    dummyProducts[selectedIndex] = dummyProducts[selectedIndex].copyWith(
      quantity: dummyProducts[selectedIndex].quantity + 1,
    );
    emit(QuantityCounterLoaded(value: dummyProducts[selectedIndex].quantity));
  }

  void decrementCounter(String id) {
    final selectedIndex = dummyProducts.indexWhere((item) => item.id == id);
      dummyProducts[selectedIndex] = dummyProducts[selectedIndex].copyWith(
      quantity: dummyProducts[selectedIndex].quantity - 1,
    );
    emit(QuantityCounterLoaded(value: dummyProducts[selectedIndex].quantity));
    }
}
