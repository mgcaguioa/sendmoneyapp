import 'package:flutter/material.dart';

class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    super.key,
    required this.label,
    this.foregroundColor,
    this.center = true,
    this.isWrapped,
    this.icon,
    this.onTap,
    this.textStyle,
    required this.outlineColor,
    this.iconSize,
    this.iconColor,
    this.isLoading = false,
    this.loadingColor,
    this.padding,
  });

  final String label;
  final Color? foregroundColor;
  final IconData? icon;
  final Color outlineColor;
  final bool? center;
  final bool? isWrapped;
  final Function? onTap;
  final TextStyle? textStyle;
  final double? iconSize;
  final Color? iconColor;
  final bool? isLoading;
  final Color? loadingColor;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {
        if (onTap != null && !(isLoading ?? false)) {
          onTap!();
        }
      },
      style: OutlinedButton.styleFrom(
        foregroundColor: foregroundColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12.0)),
        ),
        side: BorderSide(width: 1, color: outlineColor),
        minimumSize: Size.zero,
        padding: EdgeInsets.zero,
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),
        child: Row(
          mainAxisAlignment: center == true
              ? MainAxisAlignment.center
              : MainAxisAlignment.start,
          mainAxisSize: isWrapped == true ? MainAxisSize.min : MainAxisSize.max,
          spacing: 6,
          children: <Widget>[
            if (isLoading ?? false)
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    loadingColor ?? foregroundColor!,
                  ),
                ),
              )
            else ...[
              if (icon != null)
                Icon(icon, size: iconSize, color: iconColor),
              Text(
                label,
                style:
                    textStyle ??
                    TextStyle(
                      color: foregroundColor,
                      fontVariations: [FontVariation.weight(700)],
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
