import 'dart:ui';

import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

import 'custom_text_field.dart';

class PhoneNumberField extends StatefulWidget {
  final TextEditingController? controller;
  final Function(String fullPhone)? onChanged;

  const PhoneNumberField({Key? key, this.controller, this.onChanged}) : super(key: key);

  @override
  _PhoneNumberFieldState createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<PhoneNumberField> {
  String selectedCountryCode = "+1"; // Default country code
  String selectedCountryFlag = "🇺🇸"; // Default flag

  void _emitFullNumber() {
    final text = widget.controller?.text.trim() ?? '';
    final full = "$selectedCountryCode$text";
    widget.onChanged?.call(full);
  }

  @override
  void initState() {
    super.initState();
    widget.controller?.addListener(_emitFullNumber);
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_emitFullNumber);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFieldLabel("Phone Number"),
        const SizedBox(height: 6),
        Row(
          children: [
            GestureDetector(
              onTap: () {
                showCountryPicker(
                  context: context,
                  showPhoneCode: true,
                  onSelect: (Country country) {
                    setState(() {
                      selectedCountryCode = "+${country.phoneCode}";
                      selectedCountryFlag = country.flagEmoji;
                    });
                    _emitFullNumber();
                  },
                );
              },
              child: Row(
                children: [
                  Text(selectedCountryFlag, style: const TextStyle(fontSize: 22)),
                  const SizedBox(width: 6),
                  Text(selectedCountryCode,
                      style: const TextStyle(fontSize: 14, fontFamily: 'Poppins', fontWeight: FontWeight.w500, color: Color(0xFF23262F))),
                  const Icon(Icons.arrow_drop_down, color: Colors.black),
                ],
              ),
            ),
            const SizedBox(width: 2),
            Container(width: 1, height: 28, color: Colors.grey),
            const SizedBox(width: 2),
            Expanded(
              child: TextField(
                controller: widget.controller,
                decoration: const InputDecoration(
                  hintText: "85487 47853",
                  border: InputBorder.none,
                ),
                style: const TextStyle(fontSize: 14, fontFamily: 'Poppins', fontWeight: FontWeight.w500, color: Color(0xFF23262F)),
                keyboardType: TextInputType.phone,
              ),
            ),
          ],
        ),
        const SizedBox(height: 0.1),
        Container(height: 1, color: Colors.grey.shade400),
      ],
    );
  }
}
