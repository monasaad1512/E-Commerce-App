import 'package:ecommerce_app/utils/app_colors.dart';
import 'package:ecommerce_app/views/widgets/label_with_textfield_new_card.dart';
import 'package:flutter/material.dart';

class AddNewCardPage extends StatefulWidget {
  const AddNewCardPage({super.key});

  @override
  State<AddNewCardPage> createState() => _AddNewCardPageState();
}

class _AddNewCardPageState extends State<AddNewCardPage> {
  final TextEditingController _textEditingController = TextEditingController();
  final TextEditingController _cardHolderNameController =
      TextEditingController();
  final TextEditingController _expiryDateController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add New Card')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LabelWithTextfieldNewCard(
                label: 'Card Number',
                controller: _textEditingController,
                icon: Icons.credit_card,
                hintText: 'Enter Card Number',
              ),
              const SizedBox(height: 20),
              LabelWithTextfieldNewCard(
                label: 'Card Holder Name',
                controller: _cardHolderNameController,
                icon: Icons.person,
                hintText: 'Enter Card Holder Name',
              ),
              const SizedBox(height: 20),

              LabelWithTextfieldNewCard(
                label: 'Expiry Date',
                controller: _expiryDateController,
                icon: Icons.date_range,
                hintText: 'Enter Expiry Date',
              ),
              const SizedBox(height: 20),

              LabelWithTextfieldNewCard(
                label: 'CVV',
                controller: _cvvController,
                icon: Icons.password,
                hintText: 'Enter  CVV',
              ),

              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                  ),
                  child: Text('Add Card', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
