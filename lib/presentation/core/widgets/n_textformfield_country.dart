import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

import '../styles/styles.dart';

class NTextFormFieldCountry extends StatefulWidget {
  final String? titleText;
  final String? placeholder;
  final Function(String value)? onChanged;
  final TextEditingController? textEditingController;
  final IconData? icon;

  NTextFormFieldCountry({
    this.textEditingController,
    this.titleText,
    this.placeholder,
    this.onChanged,
    this.icon,
  }) : super();

  @override
  State<NTextFormFieldCountry> createState() => _NTextFormFieldCountryState();
}

class _NTextFormFieldCountryState extends State<NTextFormFieldCountry> {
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
        readOnly: true,
        controller: widget.textEditingController,
        cursorColor: Colors.black,
        onTap: () {
          showCountryPicker(
            countryListTheme: CountryListThemeData(
                backgroundColor: Colors.white,
                inputDecoration: InputDecoration(label: Text("Chercher.."))),
            context: context,
            showPhoneCode: false, // ou true si vous voulez l'indicatif
            onSelect: (Country country) {
              print(country.name); // pays sélectionné
              widget.textEditingController?.text = country.name;
            },
          );
        },
        decoration: InputDecoration(
            hintText: "Sélectionnez un pays",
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
            hintStyle: ksubText.copyWith(color: Colors.grey)),
      ),
    );
  }
}
