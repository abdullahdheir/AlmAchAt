import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/screen/home/widgets/countries_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../../../widgets/party_by_country_grid_card.dart';
import '../widgets/adds_banner_widget.dart';

class PartyByCountry extends GetView<PartyController> {
  const PartyByCountry({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(children: [
        CountriesBar(
          country: controller.selectedCountryVal.value,
          statistics: controller.countryStatistics.value,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: MediaQuery.of(context).size.height / 2.2,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: controller.isLoadingCountryRooms
                ? Center(
                    child: CircularProgressIndicator(
                      color: pink,
                    ),
                  )
                : controller.countryRooms.isEmpty
                    ? Center(
                        child: Text(
                          'no live rooms'.tr,
                          style: text_style_page_title_black,
                        ),
                      )
                    : ListView(
                        controller: ScrollController(),
                        shrinkWrap: true,
                        children: [
                          addsBanner(),
                          SizedBox(
                            height: Utils.mySize(context, 10, height: true),
                          ),
                          SingleChildScrollView(
                            child: GridView.builder(
                                controller: ScrollController(),
                                scrollDirection: Axis.vertical,
                                padding: const EdgeInsets.only(top: 5),
                                shrinkWrap: true,
                                itemCount: controller.countryRooms.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 1.19,
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 20,
                                ),
                                itemBuilder: (ctx, index) {
                                  return PartyByCountryGridCard(index);
                                }),
                          ),
                        ],
                      ),
          ),
        ),
      ]),
    );
  }
}
