import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../utils/validators.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

import 'login_screen.dart';



class RegisterScreen extends StatefulWidget {


  const RegisterScreen({
    super.key,
  });



  @override
  State<RegisterScreen> createState()=>_RegisterScreenState();

}



class _RegisterScreenState extends State<RegisterScreen>{



  final _formKey = GlobalKey<FormState>();


  final nameController = TextEditingController();


  final emailController = TextEditingController();


  final passwordController = TextEditingController();



  final ApiService api = ApiService();



  bool loading=false;




  Future<void> register() async{


    if(!_formKey.currentState!.validate()){

      return;

    }



    setState(() {

      loading=true;

    });



    try{


      await api.register(

        name:nameController.text.trim(),

        email:emailController.text.trim(),

        password:passwordController.text.trim(),

      );



      if(!mounted)return;



      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

          content:Text(
            "Account created successfully",
          ),

        ),

      );



      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder:(_)=>const LoginScreen(),

        ),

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
  void dispose(){


    nameController.dispose();

    emailController.dispose();

    passwordController.dispose();


    super.dispose();

  }





  @override
  Widget build(BuildContext context){


    return Scaffold(


      appBar:AppBar(

        title:const Text(
          "Create Account",
        ),

      ),



      body:SingleChildScrollView(


        padding:const EdgeInsets.all(24),



        child:Form(


          key:_formKey,



          child:Column(


            children:[



              const Icon(

                Icons.person_add,

                size:80,

              ),



              const SizedBox(height:30),




              CustomTextField(

                controller:nameController,

                hintText:"Name",

                prefixIcon:Icons.person,

                validator:Validators.validateName,

              ),



              const SizedBox(height:20),




              CustomTextField(

                controller:emailController,

                hintText:"Email",

                prefixIcon:Icons.email,

                keyboardType:TextInputType.emailAddress,

                validator:Validators.validateEmail,

              ),



              const SizedBox(height:20),




              CustomTextField(

                controller:passwordController,

                hintText:"Password",

                prefixIcon:Icons.lock,

                obscureText:true,

                validator:Validators.validatePassword,

              ),




              const SizedBox(height:30),




              CustomButton(

                text:"Register",

                isLoading:loading,

                onPressed:register,

              ),




              const SizedBox(height:20),




              TextButton(


                onPressed:(){


                  Navigator.pushReplacement(

                    context,

                    MaterialPageRoute(

                      builder:(_)=>const LoginScreen(),

                    ),

                  );


                },


                child:const Text(

                  "Already have an account? Login",

                ),

              )



            ],

          ),

        ),

      ),

    );

  }

}