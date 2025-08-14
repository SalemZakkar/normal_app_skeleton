import 'package:flutter/material.dart';
import 'package:sports_booking/features/core/presentation/utils/ext/dynamic_svg_ext.dart';
import 'package:sports_booking/features/core/presentation/utils/ext/num_ext.dart';
import 'package:sports_booking/generated/generated_assets/assets.gen.dart';
import 'package:sports_booking/themes/app_theme.dart';

class IconText extends StatefulWidget {
  final String text;
  final dynamic icon;
  final TextStyle? textStyle;
  final double? size;

  const IconText({
    super.key,
    required this.icon,
    required this.text,
    this.textStyle,
    this.size,
  });

  @override
  State<IconText> createState() => _IconTextState();
}

class _IconTextState extends State<IconText> {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.icon is SvgGenImage)
          (widget.icon as SvgGenImage).dynamicSVGColor(
            context,
            color: context.appColors.primaryColor,
            width: widget.size ?? 20,
          ),
        if (widget.icon is Widget) widget.icon,
        4.width(),
        Flexible(
          child: Text(
            widget.text,
            maxLines: 2,
            style:
                widget.textStyle ??
                TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ],
    );
  }
}
