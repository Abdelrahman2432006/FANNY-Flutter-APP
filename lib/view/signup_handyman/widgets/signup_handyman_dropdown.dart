import 'package:flutter/material.dart';

class SignupHandymanDropdown extends StatelessWidget {
  final List<String> items;
  final String value;
  final void Function(String?) onChanged;

  const SignupHandymanDropdown({
    super.key,
    required this.items,
    required this.value,
    required this.onChanged,
  });

  InputDecoration _inputDecoration() {
    return InputDecoration(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: const BorderSide(color: Color(0xff29496E)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: const BorderSide(color: Color(0xff29496E), width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      icon: const Icon(Icons.keyboard_arrow_down),
      decoration: _inputDecoration(),
      items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: onChanged,
    );
  }
}
