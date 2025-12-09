import 'package:flutter/material.dart';
import 'package:yove/presentation/core/styles/styles.dart';

class YesNoSelector extends StatelessWidget {
  final bool? value;
  final ValueChanged<bool> onChanged;
  final Color kPrimary;

  const YesNoSelector({
    super.key,
    required this.value,
    required this.onChanged,
    required this.kPrimary,
  });

  @override
  Widget build(BuildContext context) {
    // couleurs externes selon sélection
    final leftBorderColor = value == true ? kPrimary : Colors.black;
    final rightBorderColor = value == false ? kPrimary : Colors.black;

    return Container(
      color: Colors.white,
      child: Row(
        children: [
          // OUI
          Expanded(
            child: GestureDetector(
              onTap: () => onChanged(true),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  // top, bottom et left ont la même couleur -> pas de conflit avec borderRadius
                  border: Border(
                    top: BorderSide(color: leftBorderColor, width: 2),
                    bottom: BorderSide(color: leftBorderColor, width: 2),
                    left: BorderSide(color: leftBorderColor, width: 2),
                    // pas de bordure interne: right none
                    right: BorderSide.none,
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    bottomLeft: Radius.circular(8),
                  ),
                ),
                child: Text(
                  'Oui',
                  style: kTitleTwoStyle.copyWith(color: leftBorderColor),
                ),
              ),
            ),
          ),

          // séparateur central toujours kPrimary
          Container(
            width: 2,
            height: 48, // ajustez la hauteur si nécessaire
            color: kPrimary,
          ),

          // NON
          Expanded(
            child: GestureDetector(
              onTap: () => onChanged(false),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  // top, bottom et right ont la même couleur -> pas de conflit avec borderRadius
                  border: Border(
                    top: BorderSide(color: rightBorderColor, width: 2),
                    bottom: BorderSide(color: rightBorderColor, width: 2),
                    // pas de bordure interne: left none
                    left: BorderSide.none,
                    right: BorderSide(color: rightBorderColor, width: 2),
                  ),
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(8),
                    bottomRight: Radius.circular(8),
                  ),
                ),
                child: Text(
                  'Non',
                  style: kTitleTwoStyle.copyWith(color: rightBorderColor),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
