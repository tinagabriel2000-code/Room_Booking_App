import 'package:flutter/material.dart';

import '../models/room.dart';
import '../services/api_service.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';



class EditRoomScreen extends StatefulWidget {


  final Room room;



  const EditRoomScreen({

    super.key,

    required this.room,

  });



  @override
  State<EditRoomScreen> createState()=>_EditRoomScreenState();


}



class _EditRoomScreenState extends State<EditRoomScreen>{



  final ApiService _api = ApiService();



  late TextEditingController nameController;


  late TextEditingController priceController;



  late String status;



  bool loading=false;



  @override
  void initState(){

    super.initState();


    nameController =
        TextEditingController(
          text:widget.room.name,
        );


    priceController =
        TextEditingController(
          text:widget.room.price.toString(),
        );


    status=widget.room.status;

  }




  Future<void> updateRoom() async{


    setState(() {

      loading=true;

    });



    try{


      await _api.updateRoom(

        id:widget.room.id,

        name:nameController.text.trim(),

        price:double.parse(
          priceController.text,
        ),

        status:status,

      );



      if(!mounted)return;


      Navigator.pop(
        context,
        true,
      );



    }catch(e){


      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(

          content:Text(
            e.toString(),
          ),

        ),

      );

    }finally{

      if(mounted){

        setState(() {

          loading=false;

        });

      }

    }

  }




  @override
  Widget build(BuildContext context){


    return Scaffold(


      appBar:AppBar(

        title:const Text(
          "Edit Room",
        ),

      ),



      body:Padding(

        padding:const EdgeInsets.all(20),


        child:Column(

          children:[


            CustomTextField(

              controller:nameController,

              hintText:"Room Name",

              prefixIcon:Icons.meeting_room,

            ),



            const SizedBox(height:20),



            CustomTextField(

              controller:priceController,

              hintText:"Price",

              prefixIcon:Icons.attach_money,

              keyboardType:TextInputType.number,

            ),



            const SizedBox(height:20),



            DropdownButtonFormField<String>(


              value:status,


              items:const[

                DropdownMenuItem(

                  value:"available",

                  child:Text("Available"),

                ),


                DropdownMenuItem(

                  value:"occupied",

                  child:Text("Occupied"),

                ),

              ],



              onChanged:(value){

                setState(() {

                  status=value!;

                });

              },

            ),



            const SizedBox(height:30),



            CustomButton(

              text:"Save Changes",

              isLoading:loading,

              onPressed:updateRoom,

            )

          ],

        ),

      ),

    );

  }

}