import 'package:auto_size_text/auto_size_text.dart';
import 'package:edu_app/core/text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onPressed,
    required this.textColor,
    required this.bgColor,
    this.text,
    this.icon,
    this.width,
    this.height = 55,
    this.radius = 50,
    this.textHeight = 1,
    this.elevation = 0,
    this.enabled = true,
    this.textSize,
    this.borderColor,
    this.borderWidth = 1,
    this.horizontalPadding = 8,
    this.verticalPadding = 8,
    this.isLoading = false,
    this.isTooltip = false,
  });

  final VoidCallback? onPressed;
  final String? text;
  final Widget? icon;

  final Color textColor;
  final Color bgColor;
  final Color? borderColor;

  final double? textSize;
  final double? width;
  final double height;
  final double radius;
  final double textHeight;
  final double elevation;
  final double borderWidth;
  final double horizontalPadding;
  final double verticalPadding;
  final bool isLoading;
  final bool isTooltip;

  final bool enabled;

  @override
  Widget build(BuildContext context) {

    final isDisabled = !enabled || onPressed == null;

    return MaterialButton(
      onPressed: isDisabled ? null : onPressed,
      color: bgColor,
      elevation: elevation,
      disabledColor: isTooltip ? Colors.transparent : AppColors.border,
      minWidth: width,
      height: height,
      padding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: BorderSide(
          width: borderWidth,
          color: borderColor ?? textColor
        ),
      ),
      child: Container(
        width: width,
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
        alignment: Alignment.center,
        child: isLoading ?  ThreeDotsLoading(textColor) : _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    // 🟢 Icon + Text
    if (icon != null && text != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          icon!,
          const SizedBox(width: 10),
          _buildText(),
        ],
      );
    }

    // 🟡 Icon Only
    if (icon != null) {
      return icon!;
    }

    // 🔵 Text Only
    if (text != null) {
      return _buildText();
    }

    // ⚪ Empty
    return const SizedBox.shrink();
  }

  Widget _buildText() {
    return AutoSizeText(
      text ?? '',
      style: AppTextStyle.bold.copyWith(
        color: textColor,
        fontSize: textSize ?? 15,
        height: textHeight,
      ),
      overflow: TextOverflow.ellipsis,
      maxLines: 2,
      textAlign: TextAlign.center,
    );
  }
}

class ThreeDotsLoading extends StatelessWidget {
  ThreeDotsLoading([this.color = AppColors.white]);

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SpinKitThreeBounce(
      color: color,
      size: 20.h,
    );
  }
}