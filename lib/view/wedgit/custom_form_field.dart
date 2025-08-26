import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isRequired;
  final int maxLines;
  final TextInputType? keyboardType;
  final Function(String?)? onChanged;
  final String? Function(String?)? validator;
  final List<String>? dropdownItems;
  final TextEditingController? textEditingController;
  final String? selectedValue; // Add selectedValue to accept it

  const CustomFormField({
    required this.label,
    required this.icon,
    this.isRequired = false,
    this.maxLines = 1,
    this.keyboardType,
    this.onChanged,
    this.validator,
    this.dropdownItems,
    this.textEditingController,
    this.selectedValue, // Accept selected value
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: dropdownItems != null
          ? _buildDropdown(context)
          : _buildTextFormField(context),
    );
  }

  Widget _buildTextFormField(BuildContext context) {
    return TextFormField(
      controller: textEditingController,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: '$label${isRequired ? ' *' : ''}',
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
      ),
      validator: validator,
      onChanged: onChanged,
    );
  }

  Widget _buildDropdown(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selectedValue ?? dropdownItems!.first, // Ensure a valid value is passed
      decoration: InputDecoration(
        labelText: '$label${isRequired ? ' *' : ''}',
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
      ),
      items: dropdownItems!
          .map((value) => DropdownMenuItem<String>(
        value: value,
        child: Text(value),
      ))
          .toList(),
      onChanged: onChanged,
      validator: validator,
    );
  }

}
