import 'package:flutter/material.dart';

import '../model/user.dart';

class CountryCodeDropdown extends StatefulWidget {

  final TextEditingController codeController;
  final User? user;

  const CountryCodeDropdown({
    super.key,
    required this.codeController,
    this.user,
  });

  @override
  State<CountryCodeDropdown> createState() => _CountryCodeDropdownState();
}

class _CountryCodeDropdownState extends State<CountryCodeDropdown> {
  final List<String> codes = ['1', '44', '91', '971', '61'];

  String? selectedCode;

  @override
  void initState() {
    super.initState();

    if (widget.user?.countryCode.toString() != null &&
        widget.user!.countryCode.toString().isNotEmpty) {
      selectedCode = widget.user?.countryCode.toString();
    } else if (widget.codeController.text.isNotEmpty) {
      selectedCode = widget.codeController.text;
    } else {
      selectedCode = codes[0]; // default
    }

  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: "Country Code",
        prefixIcon: const Icon(Icons.flag),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      hint: const Text("Select Country Code"),
      value: selectedCode,
      items: codes.map((dept) {
        return DropdownMenuItem<String>(
          value: dept,
          child: Text(dept),
        );
      }).toList(),
      onChanged: (String? value) {
        if (value == null) return;

        setState(() {
          selectedCode = value;
          // store locally selected value
          widget.codeController.text = value;
        });
      },
    );
  }

}