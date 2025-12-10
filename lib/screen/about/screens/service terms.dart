import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';

import '../../../Model/about.dart';
import '../../../Repository/auth_repository.dart';
import '../../../Service/util.dart';
import '../../store/widgets/app_bar.dart';

class ServiceTerms extends StatefulWidget {
  final AuthRepository authRepository;
  const ServiceTerms({Key? key, required this.authRepository})
      : super(key: key);

  @override
  State<ServiceTerms> createState() => _ServiceTermsState();
}

class _ServiceTermsState extends State<ServiceTerms> {
  List<About?> aboutList = [];
  About? about;
  bool isLoading = false;
  @override
  void initState() {
    _getSetting();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        elevation: 0,
        title: Text('service terms'.tr),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Column(
          children: [
            // Container(

            //   height: Utils.iphoneSize(
            //     200,
            //     height: true,
            //   ),
            //   decoration: BoxDecoration(
            //     borderRadius: BorderRadius.circular(20),
            //     image: const DecorationImage(
            //       fit: BoxFit.cover,
            //       image: AssetImage(
            //         'assets/images/service_terms_bg.gif',
            //       ),
            //     ),
            //   ),
            // ),

            Flexible(
              child: Padding(
                padding: const EdgeInsets.all(0.0),
                child: ListView(
                  children: [
                    Container(
                      width: Utils.iphoneSize(
                        374,
                        height: false,
                      ),
                      // height: Utils.iphoneSize(
                      //   370,
                      //   height: true,
                      // ),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(
                          228,
                          239,
                          251,
                          1,
                        ),
                        borderRadius: BorderRadius.circular(
                          23,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                const Text(
                                  'شــــروط الخـــدمة',
                                  style: TextStyle(
                                      color: Color.fromRGBO(
                                        0,
                                        97,
                                        198,
                                        1,
                                      ),
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  width: Utils.iphoneSize(
                                    25,
                                    height: false,
                                  ),
                                ),
                                const Text(
                                  'terms and conditions',
                                ),
                              ],
                            ),
                            const Divider(
                              color: Colors.black,
                            ),
                            isLoading
                                ? const Padding(
                                    padding: EdgeInsets.all(25.0),
                                    child: CircularProgressIndicator(),
                                  )
                                : Html(
                                    data: about!.value ?? '',
                                    style: {
                                      'p': Style(
                                        color: Colors.black,
                                        fontSize: FontSize(22),
                                      ),
                                      'span': Style(
                                        color: Colors.black,
                                        fontSize: FontSize(22),
                                      )
                                    },
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _getSetting() async {
    setState(() {
      isLoading = true;
    });
    final data = await widget.authRepository.getAbout();
    data.fold((l) {
      aboutList = l;
      _getAbout();
    }, (r) => null);
    setState(() {
      isLoading = false;
    });
  }

  _getAbout() {
    about = aboutList.firstWhereOrNull((e) => e!.key == 'FB_TERMS');
  }
}
