import 'package:flutter/material.dart';

class NButtonStyle extends ButtonStyle {
  final WidgetStateProperty<Color>? backgroundColor;
  final WidgetStateProperty<OutlinedBorder>? shape;
  final WidgetStateProperty<double>? elevation;
  final WidgetStateProperty<EdgeInsetsGeometry>? padding;

  NButtonStyle._({
    this.backgroundColor,
    this.shape,
    this.elevation,
    this.padding,
  }) : super(backgroundColor: backgroundColor, shape: shape, padding: padding);

  factory NButtonStyle.primary() {
    return NButtonStyle._(
      elevation: WidgetStateProperty.all<double>(0),
      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
              side: BorderSide(color: Colors.black))),
      backgroundColor:
          WidgetStateProperty.all<Color>(Colors.black.withOpacity(0.8)),
    );
  }

  factory NButtonStyle.secondary() {
    return NButtonStyle._(
      elevation: WidgetStateProperty.all<double>(0),
      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
              side: BorderSide(color: Colors.black))),
      backgroundColor: WidgetStateProperty.all<Color>(Colors.white),
    );
  }

  factory NButtonStyle.square() {
    return NButtonStyle._(
        elevation: WidgetStateProperty.all<double>(0),
        backgroundColor: WidgetStateProperty.all<Color>(Colors.black),
        padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
            EdgeInsets.fromLTRB(50, 15, 50, 15)));
  }
}
