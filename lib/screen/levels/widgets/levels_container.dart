import 'package:alma_chat/Service/util.dart';
import 'package:flutter/material.dart';

class LevelsContainer extends StatelessWidget {
  final Color color;
  final String title;
  final int start;
  final int end;
  final int points;
  const LevelsContainer(
      {required this.color,
      required this.start,
      required this.end,
      required this.title,
      required this.points,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Utils.iphoneSize(
        384,
        height: false,
      ),
      height: Utils.iphoneSize(
        60,
        height: true,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(
          12,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 4,
            child: Row(
              children: [
                SizedBox(
                  width: Utils.iphoneSize(
                    10,
                    height: false,
                  ),
                ),
                Image.asset(
                  'assets/images/door.png',
                  width: 25,
                  height: 25,
                ),
                Flexible(
                  child: FittedBox(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 2,
                  height: Utils.iphoneSize(
                    40,
                    height: true,
                  ),
                  color: Colors.white,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: FittedBox(
                        child: Text(
                          '($start-$end)',
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    Flexible(
                      child: FittedBox(
                        child: Text(
                          '$points Exp',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
