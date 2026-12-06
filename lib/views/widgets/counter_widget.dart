import 'package:ecommerce_app/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CounterWidget extends StatelessWidget {
  final int value;
  final String productId;
  final dynamic cubit;
  final int? initialValue;
  const CounterWidget({
    super.key,
    required this.value,
    required this.productId,
    required this.cubit,
    this.initialValue,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.grey2,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            IconButton(
              onPressed: () => initialValue != null
                  ? cubit.decrementCounter(productId, initialValue)
                  : cubit.decrementCounter(productId),
              icon: Icon(Icons.remove, size: 25, fontWeight: FontWeight.w500),
            ),
            Text(
              value.toString(),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            IconButton(
              onPressed: () => initialValue != null
                  ? cubit.incrementCounter(productId, initialValue)
                  : cubit.incrementCounter(productId),
              icon: Icon(Icons.add, size: 25, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
