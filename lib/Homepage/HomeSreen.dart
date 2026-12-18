import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:islami_app/AppColor.dart';

import '../Buildshadownavigationbottom.dart';

class HomeScreen extends StatefulWidget {
  static const String routename = "HomeScreen";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Stack(children: [
      Image.asset(
        "assets/images/mousq_bg.png",
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
      ),
      Scaffold(
        bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(
            canvasColor: AppColor.navigationbackgroundcolor,
          ),
          child: BottomNavigationBar(
            onTap: (index) {
              currentIndex = index;
              setState(() {});
            },
            currentIndex: currentIndex,
            showSelectedLabels: true,
            showUnselectedLabels: false,
            selectedItemColor: AppColor.Wightcolor,
            unselectedItemColor: AppColor.Blackcolor,
            //type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                label: "Quraan",
                icon: buildebottomshadowcontainer(index: 0, currentIndex: currentIndex , image: "quraan_ic-1.png"),
              ),
              BottomNavigationBarItem(
                label: "Hadeth",
                icon: buildebottomshadowcontainer(index: 1, currentIndex: currentIndex ,image: "ic_hadeth.png"),
              ),
              BottomNavigationBarItem(
                icon: buildebottomshadowcontainer(index: 2 , currentIndex: currentIndex , image: "ic_sebha.png"),
                label: "Sebha",
              ),
              BottomNavigationBarItem(
                  icon: buildebottomshadowcontainer(index: 3, currentIndex: currentIndex , image: "ic_radio.png"),
                  label: "Radio"),
              BottomNavigationBarItem(
                  icon: buildebottomshadowcontainer(index: 4, currentIndex: currentIndex , image: "ic_time.png"),
                  label: "Time")
            ],
          ),
        ),
      )
    ]);
  }


}
