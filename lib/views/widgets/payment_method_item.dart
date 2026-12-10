import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/models/payment_card_model.dart';
import 'package:ecommerce_app/utils/app_colors.dart';
import 'package:flutter/material.dart';

class PaymentMethodItem extends StatelessWidget {
  final PaymentCardModel paymentCardModel;
  final VoidCallback onItemTapped;
  const PaymentMethodItem({super.key, required this.paymentCardModel, required this.onItemTapped});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onItemTapped,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppColors.white,
          border: Border.all(color: AppColors.grey3),
        ),
        child: ListTile(
          leading: CachedNetworkImage(
            imageUrl:
                'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b7/MasterCard_Logo.svg/1200px-MasterCard_Logo.svg.png',
            height: 50,
            width: 50,
            fit: BoxFit.contain,
          ),
          title: Text('MasterCard'),
          subtitle: Text(paymentCardModel.cardNumber),
          trailing: Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}
