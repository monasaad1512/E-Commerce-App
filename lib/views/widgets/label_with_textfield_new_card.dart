import 'package:ecommerce_app/utils/app_colors.dart';
import 'package:flutter/material.dart';

class LabelWithTextfieldNewCard extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final String hintText;
  const LabelWithTextfieldNewCard({
    super.key,
    required this.label,
    required this.controller,
    required this.icon,
    required this.hintText,
  });

  @override
  State<LabelWithTextfieldNewCard> createState() =>
      _LabelWithTextfieldNewCardState();
}

class _LabelWithTextfieldNewCardState extends State<LabelWithTextfieldNewCard> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          widget.label,
          style: Theme.of(
            context,
          ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: widget.controller,
          validator: (value) => value == null || value.isEmpty
              ? '${widget.label} cannot be empty'
              : null,
          decoration: InputDecoration(
            prefixIcon: Icon(widget.icon),
            prefixIconColor: AppColors.grey,
            hintText: widget.hintText,
            fillColor: AppColors.grey1,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.red),
            ),
          ),
        ),
      ],
    );
  }
}
