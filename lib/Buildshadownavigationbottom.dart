import 'package:flutter/cupertino.dart';

import 'AppColor.dart';

Widget buildebottomshadowcontainer(
    {required int index, required int currentIndex, required String image}) {
  ;

  if (index == currentIndex) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 19, vertical: 16),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColor.navigationshadowdcolor),
      child: ImageIcon(AssetImage("assets/images/$image")),
    );
  } else
    return ImageIcon(AssetImage("assets/images/$image"));
}
