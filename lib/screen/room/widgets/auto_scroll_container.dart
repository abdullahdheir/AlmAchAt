import 'package:flutter/material.dart';

class AutoScrollContainer extends StatefulWidget {
  final List<String> textList;

  const AutoScrollContainer({Key? key, required this.textList})
      : super(key: key);

  @override
  _AutoScrollContainerState createState() => _AutoScrollContainerState();
}

class _AutoScrollContainerState extends State<AutoScrollContainer> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  void _scrollToBottom() {
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: _scrollController,
      itemCount: widget.textList.length,
      itemBuilder: (BuildContext context, int index) {
        return Text(widget.textList[index]);
      },
    );
  }
}
