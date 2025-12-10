import 'package:flutter/cupertino.dart';

import '../../../Service/util.dart';

noData({required String message}){
  return  Center(
    child: Column(
      children: [
        Image(
            height: Utils.iphoneSize(150, height: false),
            width: Utils.iphoneSize(150, height: false),
            image: const AssetImage('assets/homecats/trophy-no-data.gif')),
        Text(
            style: const TextStyle(
                color: Color.fromRGBO(216, 115, 151, 1),
                fontSize: 19,
                fontWeight: FontWeight.w400),
            message),
      ],
    ),
  );
}