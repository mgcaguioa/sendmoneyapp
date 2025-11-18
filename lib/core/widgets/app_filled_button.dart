import 'package:flutter/material.dart';

class AppFilledButton extends StatelessWidget {
  const AppFilledButton({
    super.key,
    required this.label,
    required this.onTap,
    this.borderRadius,
    this.height,
    this.color,
    this.labelColor,
    this.labelSize,
    this.showBorder,
    this.padding,
    this.margin,
  });

  final String label;
  final Function()? onTap;
  final double? borderRadius;
  final double? height;
  final Color? color;
  final Color? labelColor;
  final double? labelSize;
  final bool? showBorder;
  final EdgeInsets? padding;
  final EdgeInsets? margin;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius ?? 8.0),
      ),
      padding: padding ?? EdgeInsets.all(16.0 + (showBorder == true ? 0 : 1)),
      color: color ?? Colors.transparent,
      disabledColor: color?.withAlpha(
        onTap != null ? 255 : (0.5 * 255).round(),
      ),
      elevation: 0,
      focusElevation: 0,
      highlightElevation: 0,
      highlightColor: Colors.black12,
      onPressed: onTap,
      child: Text(
        label,
        maxLines: 2,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: labelSize ?? 16.0,
          fontWeight: FontWeight.w900,
          color: labelColor ?? Colors.white,
          height: 1,
        ),
      ),
    );
  }
}
