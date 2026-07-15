import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'register_screen.dart';


class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: Padding(

          padding: const EdgeInsets.all(30),

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [


              const Icon(
                Icons.meeting_room,
                size: 90,
              ),


              const SizedBox(height:20),


              const Text(

                "Room Booking",

                style: TextStyle(

                  fontSize:32,

                  fontWeight:FontWeight.bold,

                ),

              ),


              const SizedBox(height:50),



              SizedBox(

                width:double.infinity,

                child:ElevatedButton(

                  onPressed:(){

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:(_)=>const LoginScreen(),

                      ),

                    );

                  },

                  child:const Text(
                    "Login",
                  ),

                ),

              ),



              const SizedBox(height:20),



              SizedBox(

                width:double.infinity,

                child:OutlinedButton(

                  onPressed:(){

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:(_)=>const RegisterScreen(),

                      ),

                    );

                  },


                  child:const Text(
                    "Create Account",
                  ),

                ),

              )

            ],

          ),

        ),

      ),

    );

  }

}