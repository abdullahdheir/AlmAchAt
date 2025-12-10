import 'package:alma_chat/Service/util.dart';
import 'package:flutter/material.dart';

class CurvedContainer extends StatelessWidget {
  final double height;
  final double width;
  final Color bgColor;
  final String image;
  final Widget child;

  const CurvedContainer(
      {required this.height,
      required this.width,
      required this.bgColor,
      required this.image,
      required this.child,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            image,
            height: Utils.iphoneSize(98, height: false),
            width: Utils.iphoneSize(98, height: false),
          ),
          ClipPath(
            clipper: ArcClipper(),
            child: Container(
              height: height,
              width: width,
              decoration: BoxDecoration(
                color: bgColor,
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromRGBO(98, 181, 255, 1),
                    blurRadius: 4,
                    offset: Offset(0, 3),
                  ),
                ],
                borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(60.0),
                    bottomRight: Radius.circular(60.0)),
              ),
              child: Container(
                padding: EdgeInsets.only(
                  top: height / 7.65,
                  bottom: height / 14,
                  left: width / 20.4,
                  right: width / 20.4,
                ),
                child: Material(
                  color: Colors.transparent,
                  child: child,
                ),
                // Column(
                //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //   children: [
                //     Utils.containerToTest(500, 20, Colors.orangeAccent),
                //     Utils.containerToTest(500, 20, Colors.orangeAccent),
                //     Utils.containerToTest(500, 20, Colors.orangeAccent),
                //     Utils.containerToTest(500, 20, Colors.orangeAccent),
                //   ],
                // ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ArcClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path0 = Path();
    path0.moveTo(0, size.height);
    path0.quadraticBezierTo(size.width * 0.0100000, size.height * 0.2695440,
        size.width * 0.0166667, size.height * 0.1661238);
    path0.cubicTo(
        size.width * 0.0308333,
        size.height * 0.0684039,
        size.width * 0.0433333,
        size.height * 0.0162866,
        size.width * 0.1666667,
        size.height * 0.0032573);
    path0.cubicTo(
        size.width * 0.3341667,
        size.height * 0.0008143,
        size.width * 0.3358333,
        size.height * 0.1001629,
        size.width * 0.5000000,
        size.height * 0.1107492);
    path0.cubicTo(
        size.width * 0.6691667,
        size.height * 0.0993485,
        size.width * 0.6666667,
        size.height * 0.0016287,
        size.width * 0.8333333,
        size.height * 0.0032573);
    path0.cubicTo(
        size.width * 0.9566667,
        size.height * 0.0154723,
        size.width * 0.9716667,
        size.height * 0.0708469,
        size.width * 0.9833333,
        size.height * 0.1661238);
    path0.quadraticBezierTo(size.width * 0.9891667, size.height * 0.2850163,
        size.width, size.height);
    path0.lineTo(0, size.height);
    path0.close();

    return path0;

    // canvas.drawPath(path0, paint0);
  }

  @override
  bool shouldReclip(CustomClipper oldClipper) => false;
}

// const Color darkBlue = Color.fromARGB(255, 18, 32, 47);
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: darkBlue),
//       debugShowCheckedModeBanner: false,
//       home: const Scaffold(
//         body: Center(
//           child: CurvedContainer(),
//         ),
//       ),
//     );
//   }
// }
