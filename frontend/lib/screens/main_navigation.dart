import 'package:flutter/material.dart';

import 'admin_room_screen.dart';
import 'customer_room_screen.dart';
import 'home_screen.dart';
import '../services/api_service.dart';


class MainNavigation extends StatefulWidget {

  final String role;


  const MainNavigation({

    super.key,

    required this.role,

  });


  @override
  State<MainNavigation> createState() => _MainNavigationState();

}



class _MainNavigationState extends State<MainNavigation> {


  final ApiService api = ApiService();


  int currentIndex = 0;



  Future<void> logout() async {


    await api.logout();


    if(!mounted) return;


    Navigator.pushAndRemoveUntil(

      context,

      MaterialPageRoute(

        builder: (_) => const HomeScreen(),

      ),

      (route)=>false,

    );

  }





  @override
  Widget build(BuildContext context) {


    final pages = widget.role == "admin"

        ? [

            const AdminRoomScreen(),

          ]

        : [

            const CustomerRoomScreen(),

          ];



    return Scaffold(


      body: pages[currentIndex],



      bottomNavigationBar: BottomNavigationBar(


        currentIndex: currentIndex,


        onTap: (index){


          if(index == 1){

            logout();

          }


          else{

            setState(() {

              currentIndex=index;

            });

          }


        },


        items: const [


          BottomNavigationBarItem(

            icon: Icon(Icons.home),

            label:"Home",

          ),



          BottomNavigationBarItem(

            icon: Icon(Icons.logout),

            label:"Logout",

          ),


        ],


      ),

    );

  }

}