import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Input extends StatelessWidget {
  final String? placeholder;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final bool readOnly;
  final Widget? prefixIcon;
  final void Function()? onTap;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final bool autofocus;
  final Color borderColor;

  Input(
      {this.placeholder,
      this.keyboardType,
      this.suffixIcon,
      this.prefixIcon,
      this.onTap,
      required this.readOnly,
      this.onChanged,
      this.validator,
      this.autofocus = false,
      this.borderColor = const Color.fromRGBO(202, 209, 215, 1.0),
      this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: const Color.fromRGBO(136, 152, 170, 1.0),
      onTap: onTap,
      keyboardType: keyboardType,
      onChanged: onChanged,
      validator: validator,
      controller: controller,
      autofocus: autofocus,
      readOnly: readOnly,
      style: const TextStyle(
          height: 0.85, fontSize: 14.0, color: Color.fromRGBO(23, 43, 77, 1.0)),
      textAlignVertical: TextAlignVertical(y: 0.6),
      decoration: InputDecoration(
        labelText: placeholder,
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        filled: true,
        fillColor: const Color(0xFFFFFFFF),
        hintStyle: TextStyle(
          color: Color.fromRGBO(136, 152, 170, 1.0),
        ),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.0),
            borderSide: BorderSide(
                color: borderColor, width: 1.0, style: BorderStyle.solid)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.0),
            borderSide: BorderSide(
                color: borderColor, width: 1.0, style: BorderStyle.solid)),
      ),
    );
  }
}
