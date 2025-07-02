import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class InputTanggal extends StatelessWidget {
  final String? placeholder;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final void Function()? onTap;
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool autofocus;
  final Color borderColor;

  InputTanggal(
      {this.placeholder,
      this.suffixIcon,
      this.prefixIcon,
      this.onTap,
      this.onChanged,
      this.autofocus = false,
      this.borderColor = const Color.fromRGBO(202, 209, 215, 1.0),
      this.controller,
      this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      readOnly: true, // Membuat TextField tidak dapat diketik langsung
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFFFFFFFF),
        labelText: placeholder,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4.0),
        ),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.0),
            borderSide: BorderSide(
                color: borderColor, width: 1.0, style: BorderStyle.solid)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.0),
            borderSide: BorderSide(
                color: borderColor, width: 1.0, style: BorderStyle.solid)),
      ),

      onTap: () async {
        DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2000), // Batas tanggal awal
          lastDate: DateTime(2100), // Batas tanggal akhir
        );
        if (pickedDate != null) {
          controller?.text =
              "${pickedDate.toLocal()}".split(' ')[0]; // Format tanggal
        }
      },
      validator: validator,
    );
  }
}
