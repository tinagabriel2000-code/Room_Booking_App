import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';


class AddRoomScreen extends StatefulWidget {

  const AddRoomScreen({super.key});


  @override
  State<AddRoomScreen> createState() => _AddRoomScreenState();

}



class _AddRoomScreenState extends State<AddRoomScreen> {


  final _formKey = GlobalKey<FormState>();


  final _nameController = TextEditingController();


  final _priceController = TextEditingController();


  final ApiService _api = ApiService();



  String status = "available";


  bool loading = false;



  Future<void> addRoom() async {


    if(!_formKey.currentState!.validate()) return;



    setState(() {

      loading = true;

    });



    try{


      await _api.addRoom(

        name: _nameController.text.trim(),

        price: double.parse(
          _priceController.text.trim(),
        ),

        status: status,

      );



      if(!mounted) return;


      Navigator.pop(
        context,
        true,
      );



    }catch(e){


      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(

          content: Text(
            e.toString(),
          ),

        ),

      );


    }finally{


      if(mounted){

        setState(() {

          loading = false;

        });

      }

    }

  }




  @override
  void dispose(){

    _nameController.dispose();

    _priceController.dispose();

    super.dispose();

  }




  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Add Room",
        ),

      ),


      body: Padding(

        padding: const EdgeInsets.all(20),


        child: Form(

          key: _formKey,


          child: Column(

            children: [


              CustomTextField(

                controller: _nameController,

                hintText: "Room Name",

                prefixIcon: Icons.meeting_room,

              ),



              const SizedBox(height:20),



              CustomTextField(

                controller: _priceController,

                hintText: "Price",

                prefixIcon: Icons.attach_money,

                keyboardType: TextInputType.number,

              ),



              const SizedBox(height:20),



              DropdownButtonFormField<String>(

                value: status,


                decoration: const InputDecoration(

                  labelText: "Status",

                  prefixIcon: Icon(
                    Icons.info_outline,
                  ),

                ),


                items: const [

                  DropdownMenuItem(

                    value:"available",

                    child:Text(
                      "Available",
                    ),

                  ),


                  DropdownMenuItem(

                    value:"occupied",

                    child:Text(
                      "Occupied",
                    ),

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

                text:"Add Room",

                isLoading:loading,

                onPressed:addRoom,

              )


            ],

          ),

        ),

      ),

    );

  }

}