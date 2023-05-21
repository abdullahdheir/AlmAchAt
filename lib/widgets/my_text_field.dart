import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final TextEditingController? cont;
  final double? width;
  final double? height;
  final String? hint;
  final String? initial;
  final bool? isPassword;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final Widget? icon;
  final bool? readOnly;
  final void Function(String)? submittedFun;
  final TextStyle? textStyle;

  const MyTextField(
      {Key? key,
      this.textStyle,
      this.cont,
      this.width,
      required this.height,
      this.icon,
      this.isPassword = false,
      required this.textInputType,
      this.textInputAction,
      this.hint,
      this.readOnly,
      this.submittedFun,
      this.initial})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? width,
      //height: height,
      child: TextField(
        readOnly: readOnly ?? false,
        obscureText: isPassword!,
        obscuringCharacter: '*',
        controller: cont,
        keyboardType: textInputType,
        textInputAction: textInputAction,
        textAlign: TextAlign.right,
        onSubmitted: submittedFun,
        style: textStyle,
        decoration: InputDecoration(
          alignLabelWithHint: true,
          suffixIcon: icon ?? icon,
          fillColor: Colors.white,
          hintText: hint ?? '',
          hintStyle: const TextStyle(
            color: Colors.grey,
            fontSize: 15,
            fontWeight: FontWeight.w400,
            fontStyle: FontStyle.normal,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          filled: true,
        ),
      ),
    );
  }
}
