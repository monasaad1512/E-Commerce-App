import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/models/add_to_cart_model.dart';
import 'package:ecommerce_app/models/product_item_model.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit() : super(ProductDetailsInitial());

  ProductSize? selectedSize;
  int quantity = 1;

  void getProductDetails(String id) {
    emit(ProductDetailsLoading());
    Future.delayed(const Duration(seconds: 1), () {
      final selectedProducts = dummyProducts.firstWhere(
        (item) => item.id == id,
      );
      emit(ProductDetailsLoaded(product: selectedProducts));
    });
  }

  void addToCart(String productId) {
    emit(ProductAddingToCart());
    final cartItem = AddToCartModel(
      size: selectedSize!,
      quantity: quantity,
      id: DateTime.now().toIso8601String(),
      productItem: dummyProducts.firstWhere((item) => item.id == productId),
    );
    dummyCart.add(cartItem);
    Future.delayed(const Duration(seconds: 1), () {
      emit(ProductAddedToCart(productId: productId));
    });
  }

  void selectSize(ProductSize size) {
    selectedSize = size;
    emit(SizeSelected(size: size));
  }

  void incrementCounter(String id) {
    quantity++;
    emit(QuantityCounterLoaded(value: quantity));
  }

  void decrementCounter(String id) {
    quantity--;
    emit(QuantityCounterLoaded(value: quantity));
  }
}
