import 'package:ecommerce_app/models/home_carousel_item_model.dart';
import 'package:ecommerce_app/models/product_item_model.dart';
import 'package:ecommerce_app/services/home_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  final homeServices = HomeServicesImpl();

  Future<void> getHomeData() async {
    emit(HomeLoading());
    try {
      final products = await homeServices.fetchProducts();
      final carouselItems = await homeServices.fetchCarouselItems();
      emit(HomeLoaded(products: products, homeCarouselItems: carouselItems));
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
    emit(
      HomeLoaded(
        products: dummyProducts,
        homeCarouselItems: dummyHomeCarouselItems,
      ),
    );
  }
}
