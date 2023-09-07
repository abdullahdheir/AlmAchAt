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
  final Color color;
  final Color side;
  final double borderredu;
  final void Function(String)? submittedFun;
  final TextStyle? textStyle;

  const MyTextField(
      {Key? key,
      this.textStyle,
      this.cont,
        this.color = Colors.white,
        this.side = Colors.black,
        this.borderredu = 10.0,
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
          suffixIcon: Padding(
            padding: EdgeInsets.only(right: 8,left: 8),
            child: icon ?? icon,
          ),
       fillColor: color,
          hintText: hint ?? '',
          hintStyle: const TextStyle(
            color: Colors.grey,
            fontSize: 15,
            fontWeight: FontWeight.w400,
            fontStyle: FontStyle.normal,
          ),

          border: OutlineInputBorder(
            borderSide: BorderSide(color: side),
            borderRadius: BorderRadius.circular(borderredu),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderredu),
            borderSide: BorderSide(color: side),
          ),

        ),
      ),
    );
  }
}
