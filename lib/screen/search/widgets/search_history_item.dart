import 'package:alma_chat/screen/search/controller/search_controller.dart';
import 'package:flutter/material.dart' hide SearchController;
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';

class SearchHistoryItem extends GetView<SearchPageController> {
  final String searchHistory;

  const SearchHistoryItem({required this.searchHistory, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Chip(
        label: SizedBox(
          child: GestureDetector(
            onTap: () {
              // Clipboard.setData(ClipboardData(text: searchHistory));
              // Utils.openSnackBar(
              //     title: 'copied id successfully'.tr, message: searchHistory);
              controller.searchTextFieldController.text = searchHistory;
            },
            child: Text(
              searchHistory,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
              ),
            ),
          ),
        ),
        deleteIcon: Image.asset(
          'assets/images/delete_search_history.png',
        ),
        onDeleted: () {
          if (controller.searchHistoryItems != null) {
            controller.searchHistoryItems!.remove(searchHistory);
          }
        },
        backgroundColor: const Color(0xFFD9D9D9),
      ),
    );
  }
}
