import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.maxline = 1,
    this.fillColor,
    this.onChanged,
    this.onTap, this.isPassword = false, this.hintStyle, this.style,
  });
  final int maxline;
  final String hintText;
  final TextStyle? hintStyle,style;
  final TextEditingController? controller;
  final Widget? prefixIcon, suffixIcon;
  final Color? fillColor;
  final Function(String)? onChanged;
  final Function()? onTap;
  final bool ?isPassword;
  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool isPassword = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          validator: (value) {
            if (value!.isEmpty) {
              return 'هذا الحقل مطلوب';
            }
            return null;
          },
          textAlign: TextAlign.right,
        
          style:widget.style ?? AppTextStyles.title18White,
          onChanged: widget.onChanged,
          controller: widget.controller,
          onTap: widget.onTap,
          obscureText: widget.isPassword! ? !isPassword : false,
          decoration: InputDecoration(
            fillColor: widget.fillColor ?? Colors.white.withOpacity(0.1),
            filled: true,
            errorStyle: AppTextStyles.title16Black.copyWith(
              color: Colors.redAccent,
            ),
            prefixIcon: widget.prefixIcon,
            suffixIcon:widget.suffixIcon != null ? widget.suffixIcon : widget.isPassword!
                ? IconButton(
                    icon: Icon(
                      isPassword ? Icons.visibility : Icons.visibility_off,
                      color: Colors.white70,
                    ),
                    onPressed: () {
                      setState(() {
                        isPassword = !isPassword;
                      });
                    },
                  )
                : null,
            hintText: widget.hintText,
            hintStyle:widget.hintStyle ?? AppTextStyles.title16Grey.copyWith(
              color: Colors.white70,
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.06,
              vertical: SizeConfig.height * 0.017,
            ),
            border: buildBorder(),
            enabledBorder: buildBorder(),
            focusedBorder: buildBorder(),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder buildBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide.none,
    );
  }
}
