import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../styles/styles.dart';

class NButton extends StatefulWidget {
  final String? titleText;
  final IconData? iconButton;
  final Function() onPressed;
  final Widget? iconWidget;
  final Color? backgroundColor;
  final bool secondary;
  final double? height;
  final Color borderColor;
  final TextStyle? textStyle;
  final double? widthBorder;
  final bool littleSize;
  NButton({
    required this.titleText,
    this.iconButton,
    required this.onPressed,
    this.backgroundColor,
    this.iconWidget,
    this.secondary = false,
    this.height,
    this.borderColor = Colors.white,
    this.textStyle,
    this.widthBorder,
    this.littleSize = false,
  }) : super();

  @override
  State<NButton> createState() => _NButtonState();
}

class _NButtonState extends State<NButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        shadowColor: WidgetStateProperty.all<Color>(
            widget.backgroundColor ?? Get.theme.colorScheme.secondary),
        foregroundColor: WidgetStateProperty.all<Color>(Colors.white),
        textStyle: WidgetStateProperty.all<TextStyle>(ksubText),
        backgroundColor: WidgetStateProperty.all<Color>(
            widget.backgroundColor ?? Get.theme.colorScheme.secondary),
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25.0),
            side: widget.secondary
                ? BorderSide(
                    color: widget.borderColor, width: widget.widthBorder ?? 1)
                : BorderSide.none,
          ),
        ),
      ),
      child: Container(
        height: widget.littleSize ? 35 : 50,
        padding: EdgeInsets.fromLTRB(
            widget.littleSize ? 0 : 7, 7, widget.littleSize ? 0 : 7, 10),
        // height: widget.height ?? 50,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.iconButton != null) ...[
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(
                  widget.iconButton,
                  color: Colors.black,
                ),
              ),
              SizedBox(
                width: 10,
              ),
            ],
            Text(
              widget.titleText ?? "",
              style: widget.littleSize
                  ? kTextSmallStyle.copyWith(color: Colors.white)
                  : widget.textStyle,
            ),
          ],
        ),
      ),
      onPressed: widget.onPressed,
    );
  }
}
