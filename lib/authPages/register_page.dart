import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:help_disk_app/authPages/login_page.dart';

import '../services/auth_services.dart';
import '../classes/user.dart';


class RegisterPage extends StatefulWidget {
  RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  final service=AuthServices();

  final nameController = TextEditingController();

  final gmailController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  final see = true.obs;

  final confirmSee = true.obs;

  final formKey=GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEDE8E8),
       body: SingleChildScrollView(
         child: Column(
           children: [
             Container(
               width: double.infinity,
               height: 250,
               decoration: BoxDecoration(
                 color: Colors.teal,
               ),
               child: Column(
                 children: [
                   SizedBox(height:78),
                   CircleAvatar(
                      radius: 30,
                       backgroundColor:  Color(0xFF33ABA0),
                       child: Icon(Icons.headset_mic,color: Colors.white,size: 35,),
                     ),SizedBox(height: 10,),
                   Text('Create Account',style: TextStyle(color: Colors.white,fontSize: 25),),
                   SizedBox(height: 15,),
                   Text('Join us and start managing complaints',style: TextStyle(color: Colors.white70,fontSize: 20),),
                 ],
               ),
             ),
             SizedBox(height: 20,),
         
             Padding(
               padding: const EdgeInsets.all(8.0),
               child: Card(
                 color: Colors.white,
                 elevation:4,
                 shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(8),
                 ),
                 child: Form(
                   key: formKey,
                   child: Padding(
                     padding: const EdgeInsets.all(16),
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text('Full Name',style: TextStyle(fontSize: 18),),
                         buildTextField2(nameController, 'Enter your full name'),
                         SizedBox(height: 20,),
                         Text('Email Address',style: TextStyle(fontSize: 18),),
                         buildGmailField(gmailController, 'Enter your email'),
                         SizedBox(height: 20,),
                         Text('Password',style: TextStyle(fontSize: 18),),
                         buildPasswordField(passwordController, 'Create a password', see),
                         SizedBox(height: 20,),
                         Text('Confirm Password',style: TextStyle(fontSize: 18),),
                         buildConfirmPasswordField(
                             confirmPasswordController, 'Confirm your password', confirmSee , passwordController),
                         SizedBox(height: 20,),
         
         
                         Center(
                           child: SizedBox(
                             width: 250,
                             height: 50,
                             child: ElevatedButton(
                               style: ElevatedButton.styleFrom(
                                 shape: RoundedRectangleBorder(
                                   borderRadius: BorderRadius.circular(8)
                                 ),
                                 backgroundColor: Colors.teal,
         
                               )
                               ,onPressed: () async {
         
                                 if(formKey.currentState!.validate()){
                                   final user=User(userName: nameController.text, gmail: gmailController.text,
                                       password: passwordController.text);
                                   final res = await service.register(user);
                                   if (res) {
                                     Get.snackbar('Result', 'Registered successfully');
                                     nameController.clear();
                                     gmailController.clear();
                                     passwordController.clear();
                                     confirmPasswordController.clear();
                                     Get.off(LoginPage());
                                   } else {
                                     Get.snackbar('Result', 'An issue occurred');
                                   }
                                 }
                               }, child: Text('Create Account',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),)),
                           ),
                         ),
                         SizedBox(height: 15,),
                         Row(
                           mainAxisAlignment: MainAxisAlignment.spaceAround,
                           children: [
                             Text('Already have an account?',style: TextStyle(color: Colors.grey,fontSize: 16),),
                             TextButton(onPressed: (){
                               Get.off(LoginPage());
                             }, child: Text('Sign in here',style: TextStyle(color: Colors.teal,fontSize: 16))),
                           ],
                         )
                       ],
         
                     ),
                   ),
                 )
                   ),
             ),
            ]  ,
         ),
       )
    );
  }




  Widget buildTextField2(TextEditingController controller, String mass) {
    return TextFormField(
      validator: (value){
        if(value==null||value.trim().isEmpty){
          return '$mass cannot be empty' ;
        }
        return null;
      },
      controller: controller,
      decoration: InputDecoration(
          hintText: mass,
        fillColor: Color(0xFFEDE9E9),
        filled: true,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none
        ),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey,
                width: 2.8)
        ),
      ),
    );
  }
}

Widget buildGmailField(TextEditingController controller, String mass ) {
  return TextFormField(
    validator: (value){
      if(value==null||value.trim().isEmpty){
        return '$mass cannot be empty' ;
      }
      if(!GetUtils.isEmail(value.trim())){
        return 'Enter a valid email';
      }
      return null;
    },
    controller: controller,
    decoration: InputDecoration(
        hintText: mass,
      fillColor: Color(0xFFEDE9E9),
      filled: true,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none
      ),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none
      ),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey,
              width: 2.8)
      ),
    ),
  );
}


Widget buildPasswordField(TextEditingController controller, String mass,RxBool see) {

  return Obx(() {
    return TextFormField(

      validator: (value){
        if(value==null||value.trim().isEmpty){
          return '$mass cannot be empty';
        }if(value.length<8){
          return 'Password must be at least 8 characters';
        }if (!RegExp(r'^(?=.*[A-Z])').hasMatch(value)) {
          return 'Password must contain at least one uppercase letter';
        }
        if (!RegExp(r'^(?=.*\d)').hasMatch(value)) {
          return 'Password must contain at least one number';
        }
        return null;
      },
      obscureText: see.value,
      controller: controller,
      decoration: InputDecoration(
          suffixIcon: IconButton(onPressed: () {
            see.toggle();
          },
              icon: see.value ? Icon(Icons.visibility) : Icon(
                  Icons.visibility_off)),
          hintText: mass,
        fillColor: Color(0xFFEDE9E9),
        filled: true,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none
        ),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey,
                width: 2.8)
        ),
      ),
    );
  });
}


Widget buildConfirmPasswordField(TextEditingController controller,
    String mass,RxBool see , TextEditingController pass) {

  return Obx(() {
    return TextFormField(

      validator: (value){
        if(value==null||value.trim().isEmpty){
          return '$mass cannot be empty';
        }if(value!= pass.text){
          return "Confirm password doesn't match the password";
        }
        return null;
      },
      obscureText: see.value,
      controller: controller,
      decoration: InputDecoration(
          suffixIcon: IconButton(onPressed: () {
            see.toggle();
          },
              icon: see.value ? Icon(Icons.visibility) : Icon(
                  Icons.visibility_off)),
          hintText: mass,
        fillColor: Color(0xFFEDE9E9),
        filled: true,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none
        ),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey,
                width: 2.8)
        ),
      ),
    );
  });
}
