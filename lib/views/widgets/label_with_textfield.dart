import 'package:ecommerce_app/utils/app_colors.dart';
import 'package:flutter/material.dart';

class LabelWithTextfield extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final IconData prefixIcon;
  final Widget? suffixIcon;
  final String hintText;
  final bool obscureText;
  const LabelWithTextfield({
    super.key,
    required this.label,
    required this.controller,
    required this.prefixIcon,
    required this.hintText,
    this.suffixIcon,
    this.obscureText = false,
  });

  @override
  State<LabelWithTextfield> createState() => _LabelWithTextfieldState();
}

class _LabelWithTextfieldState extends State<LabelWithTextfield> {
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
          obscureText: widget.obscureText,
          controller: widget.controller,
          validator: (value) => value == null || value.isEmpty
              ? '${widget.label} cannot be empty'
              : null,
          decoration: InputDecoration(
            prefixIcon: Icon(widget.prefixIcon),
            suffixIcon: widget.suffixIcon,
            suffixIconColor: AppColors.grey,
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
