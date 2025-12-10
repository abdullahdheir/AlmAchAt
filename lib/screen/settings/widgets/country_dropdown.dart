import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/country.dart';
import '../../../widgets/drop_down.dart';

class CountryDropDown extends StatefulWidget {
  final List<Country?> countries;
  final void Function(int) selectCountry;
  final int countryId;
  const CountryDropDown(this.countries, this.selectCountry, this.countryId,
      {Key? key})
      : super(key: key);

  @override
  State<CountryDropDown> createState() => _CountryDropDownState();
}

class _CountryDropDownState extends State<CountryDropDown> {
  List<DropdownMenuItem<String>> items = [];
  @override
  void initState() {
    items = widget.countries
        .map(
          (element) => DropdownMenuItem(
            value: element!.id!.toString(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 40,
                  width: 20,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(element.flag!),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 2,
                ),
                Text(
                  element.phoneCode.toString(),
                  textScaleFactor: 0.8,
                ),
              ],
            ),
          ),
        )
        .toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      height: 50,
      child: DropDownList(
        items: items,
        onChanged: ((value) {
          widget.selectCountry;
        }),
        hint: 'country'.tr,
        value: widget.countryId.toString(),
      ),
    );
  }
}

