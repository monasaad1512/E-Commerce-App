import 'package:ecommerce_app/utils/app_colors.dart';
import 'package:ecommerce_app/view_models/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_app/views/widgets/cart_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      bloc: BlocProvider.of<CartCubit>(context),
      buildWhen: (previous, current) =>
          current is CartLoading ||
          current is CartLoaded ||
          current is CartError,
      builder: (context, state) {
        if (state is CartLoading) {
          return Center(child: CircularProgressIndicator.adaptive());
        } else if (state is CartLoaded) {
          final cartItems = state.cartItems;
          if (cartItems.isEmpty) {
            return Center(child: Text('No Items in your cart'));
          }
          return SingleChildScrollView(
            child: Column(
              children: [
                ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final cartItem = cartItems[index];
                    return CartItemWidget(cartItem: cartItem);
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return Divider(color: AppColors.grey2);
                  },
                ),
                Divider(color: AppColors.grey2),
              ],
            ),
          );
        } else if (state is CartError) {
          return Center(child: Text(state.message));
        } else {
          return Center(child: Text('Something went wrong'));
        }
      },
    );
  }
}
