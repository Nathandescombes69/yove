import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../styles/styles.dart';

class NTextFormField extends StatefulWidget {
  final String? titleText;
  final String? placeholder;
  final Function(String value)? onChanged;
  final TextEditingController? textEditingController;
  final IconData? icon;
  final bool? obscureText;
  final TextInputType? textInputType;
  final String? initialValue;
  final int? minLine;

  NTextFormField({
    this.textEditingController,
    this.titleText,
    this.placeholder,
    this.onChanged,
    this.icon,
    this.obscureText,
    this.textInputType,
    this.initialValue,
    this.minLine = 1,
  }) : super();

  @override
  State<NTextFormField> createState() => _NTextFormFieldState();
}

class _NTextFormFieldState extends State<NTextFormField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1), // Couleur de l’ombre
            blurRadius: 8, // Adoucit l’ombre
            offset: Offset(0, 4), // Décalage vertical
          ),
        ],
      ),
      child: TextFormField(
        minLines: widget.minLine,
        maxLines: widget.minLine,
        keyboardType: widget.textInputType,
        obscureText: widget.obscureText ?? false,
        controller: widget.textEditingController,
        onChanged: widget.textEditingController == null
            ? (value) {
                widget.onChanged!(value);
              }
            : null,
        cursorColor: Colors.black,
        decoration: InputDecoration(
            prefixIcon: widget.icon != null ? Icon(widget.icon) : null,
            hoverColor: Colors.white,
            focusColor: Colors.white,
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(18)),
                borderSide: BorderSide(color: Colors.transparent, width: 1)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(18)),
                borderSide: BorderSide(color: Colors.transparent, width: 1)),
            fillColor: Colors.white,
            border: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent, width: 1)),
            hintText: widget.placeholder ?? "",
            hintStyle: ksubText.copyWith(color: Colors.grey)),
      ),
    );
  }
}
