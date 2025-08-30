import 'package:flutter/material.dart';

class ShowBottomDynamicSheet{
    void showDynamicBottomSheet(BuildContext context, Widget childPage) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
      ),
      isScrollControlled: true,
      constraints: BoxConstraints.tight(
        Size(
          MediaQuery.of(context).size.width,
          MediaQuery.of(context).size.height * .93,
        ),
      ),
      builder: (ctx) => childPage,
    );
  }
}