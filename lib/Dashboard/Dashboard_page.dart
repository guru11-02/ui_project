import 'package:flutter/material.dart';
import 'package:untitled1/Dashboard/dashboard_home.dart';
import 'package:untitled1/leads/lead_page.dart';
import 'package:untitled1/propfile/profile_page.dart';
import 'package:untitled1/status/Status.dart';
import 'package:untitled1/status/ToolBar.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {



  int myindex = 0;

  List<Widget> navi = const [
    homedash(),
    lead_page(),
    Tool_Bar(),
    pro()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:navi[myindex] ,
      bottomNavigationBar: BottomNavigationBar(


          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey,


          selectedIconTheme: IconThemeData(
            color: Colors.black
          ),
         unselectedIconTheme: IconThemeData(
           color: Colors.grey
         ),
          //type: BottomNavigationBarType.shifting,
          onTap: (index) {
            setState(() {
              myindex = index;
            });

          },
          currentIndex:myindex ,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home,),
              label:"Home",),
            BottomNavigationBarItem(icon: Icon(Icons.leaderboard,),
                label: "leads",

            ),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book,),
              label:"Status",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person),
                label: "profile")
          ]),

    );
  }
}