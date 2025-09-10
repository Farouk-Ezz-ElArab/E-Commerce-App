import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

typedef OnValidator = String? Function(String?)?;

class CustomTextField extends StatelessWidget {
  Color boarderSideColor;
  String? hintText;
  TextStyle? hintStyle;
  String? labelText;
  TextStyle? labelStyle;
  Widget? prefixIcon;
  Widget? suffixIcon;
  TextEditingController controller;
  OnValidator? validator;
  TextInputType? keyboardType;
  bool obscureText;
  String? obscuringCharacter;
  int? maxLines;
  Color? filledColor;
  bool? enabled;

  CustomTextField({
    this.maxLines,
    this.obscuringCharacter,
    this.obscureText = false,
    super.key,
    this.keyboardType = TextInputType.text,
    required this.controller,
    this.boarderSideColor = AppColors.whiteColor,
    this.hintText,
    this.hintStyle,
    this.labelStyle,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.filledColor,
    this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: enabled,
      maxLines: maxLines ?? 1,
      decoration: InputDecoration(
        filled: true,
        fillColor: filledColor ?? AppColors.blackColor,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        hintStyle: hintStyle ?? AppStyles.light18HintText,
        hintText: hintText,
        labelStyle: labelStyle ?? AppStyles.light16White,
        labelText: labelText,
        enabledBorder: decorationBoarder(colorBoarderSide: boarderSideColor),
        focusedBorder: decorationBoarder(colorBoarderSide: boarderSideColor),
        errorBorder: decorationBoarder(colorBoarderSide: AppColors.redColor),
        focusedErrorBorder: decorationBoarder(
          colorBoarderSide: AppColors.redColor,
        ),
        errorStyle: AppStyles.light16White.copyWith(color: AppColors.redColor),
      ),
      cursorColor: AppColors.primaryColor,
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      obscureText: obscureText,
      obscuringCharacter: obscuringCharacter ?? '.',
      style: AppStyles.semi16TextWhite.copyWith(color: Colors.black),
    );
  }

  OutlineInputBorder decorationBoarder({required Color colorBoarderSide}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: colorBoarderSide, width: 1),
    );
  }
}
