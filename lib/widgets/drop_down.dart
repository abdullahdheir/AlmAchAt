import 'package:flutter/material.dart';

class DropDownList extends StatelessWidget {
  final String hint;
  final value;
  final items;
  final Color color;
  final Color colorText;
  final Color dropdownColor;
  final Function(String? value) onChanged;
  const DropDownList(
      {Key? key,
      required this.hint,
      required this.value,
      required this.items,
        this.color = Colors.white,
        this.dropdownColor = Colors.white,
        this.colorText = Colors.black,
        required this.onChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      items: items,
      value: value,
      dropdownColor: dropdownColor,
      style: TextStyle(color: colorText),
      isExpanded: true,
      onChanged: onChanged,
      decoration: InputDecoration(
          hintText: hint,
        //  hintStyle: TextStyle(color: colorText),
          filled: true,
          fillColor: color,
          enabledBorder: UnderlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  const BorderSide(width: 1, color: Colors.transparent)),
          border: InputBorder.none
      ),
      // focusedBorder:
      // OutlineInputBorder(
      //   gapPadding: 1,
      //     borderRadius: BorderRadius.circular(10),
      //     borderSide: const BorderSide(width: 1, color: Colors.transparent))
      // ),
    );
  }
}
