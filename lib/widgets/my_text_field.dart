import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final TextEditingController? cont;
  final double? width;
  final double? height;
   final double? borderWidth;
  final String? hint;
  final String? initial;
  final bool? isPassword;
  final bool? isPostField;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final Widget? icon;
  final bool? underLineBorder;
  final bool? readOnly;
  final double? fontSize;
  final FocusNode? focusNode;
  final FontWeight? fontWeight;
  final Color color;
  final bool? filled ;
  final Color? textColor ;
  final Color side;
  final double borderredu;
  final void Function(String)? submittedFun;
  final TextStyle? textStyle;

  const MyTextField(
      {Key? key,
      this.textStyle,
      this.borderWidth,
      this.fontSize,
      this.focusNode,
      this.fontWeight,
      this.underLineBorder,
      this.textColor,
      this.filled=false,
      this.isPostField = false,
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
        focusNode: focusNode,
        readOnly: readOnly ?? false,
        obscureText: isPassword!,
        obscuringCharacter: '*',
        maxLines: isPostField??false? height?.toInt():1,
        controller: cont,
        keyboardType: textInputType,
        textInputAction: textInputAction,
        textAlign: TextAlign.right,
        onSubmitted: submittedFun,
        style: textStyle,
        decoration: InputDecoration(
          alignLabelWithHint: true,
          suffixIcon: Padding(
            padding: const EdgeInsets.only(right: 8,left: 8),
            child: icon ?? icon,
          ),
       fillColor: color,
       filled: filled,
          hintText: hint ?? '',
          hintStyle:  TextStyle(
            color:textColor?? Colors.grey,
            fontSize: fontSize?? 15,
            fontWeight: fontWeight??FontWeight.w400,
            fontStyle: FontStyle.normal,
          ),

          border: underLineBorder??false?UnderlineInputBorder(
           borderSide: BorderSide(color: Colors.black,width: 1),
            borderRadius: BorderRadius.circular(0),
          ): OutlineInputBorder(
            borderSide: BorderSide(color: side),
            borderRadius: BorderRadius.circular(borderredu),
          ),
          focusedBorder:underLineBorder??false?UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black,width: 1),
            borderRadius: BorderRadius.circular(0),
          ): OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderredu),
            borderSide: BorderSide(color: side ,),
          ),

        ),
      ),
    );
  }
}
