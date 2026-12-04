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
}
