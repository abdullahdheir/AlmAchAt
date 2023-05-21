import 'package:flutter/material.dart';

class DropDownList extends StatelessWidget {
  final String hint;
  final value;
  final items;
  final Function(String? value) onChanged;
  const DropDownList(
      {Key? key,
      required this.hint,
      required this.value,
      required this.items,
      required this.onChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      items: items,
      value: value,
      isExpanded: true,
      onChanged: onChanged,
      decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          enabledBorder: UnderlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  const BorderSide(width: 1, color: Colors.transparent)),
          border: UnderlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          )),
      // focusedBorder:
      // OutlineInputBorder(
      //   gapPadding: 1,
      //     borderRadius: BorderRadius.circular(10),
      //     borderSide: const BorderSide(width: 1, color: Colors.transparent))
      // ),
    );
  }
}
