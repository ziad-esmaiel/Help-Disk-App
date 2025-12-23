import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:help_disk_app/adminPages/admin_page.dart';
import 'package:help_disk_app/userPages/user_page.dart';

import '../services/auth_services.dart';
import 'register_page.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final service = AuthServices();

  final nameController = TextEditingController();

  final gmailController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  final see = true.obs;

  final confirmSee = true.obs;

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEDE8E8),
      body: Column(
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
                Text('Help Desk',style: TextStyle(color: Colors.white,fontSize: 25),),
                SizedBox(height: 15,),
                Text('Welcome back! Sign in to continue',style: TextStyle(color: Colors.white70,fontSize: 20),),
              ],
            ),
          ),
          SizedBox(height: 20,),
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Email Address',style: TextStyle(fontSize: 18),),
                    buildGmailField(gmailController, 'Email'),
                    SizedBox(height: 20,),
                    Text('Password',style: TextStyle(fontSize: 18),),
                    buildPasswordField(passwordController, 'Password', see),
                    SizedBox(height: 30,),
                    Center(
                      child: SizedBox(
                        height:40,
                        width: 250,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)
                            )
                          ),
                          onPressed: () async {
                            if (formKey.currentState!.validate()) {
                              final userId = await service.signIn(gmailController.text,
                                  passwordController.text);
                              if (userId!=null) {
                                Get.snackbar('Result', 'Logged in successfully');
                                gmailController.clear();
                                passwordController.clear();
                                print(userId);
                                if(userId['roleId']==1){
                                  Get.off(AdminPage());
                                }else{
                                  Get.off(UserPage(),arguments:userId['id']);
                                }
                              } else {
                                Get.snackbar('Result', 'An issue occurred');
                              }
                            }
                          }, child: Text('Sign in',style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),)),
                      ),
                    ),SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text("Don't have an account?",style: TextStyle(color: Colors.grey,fontSize: 16),),
                        TextButton(onPressed: (){
                          Get.off(RegisterPage());
                        }, child: Text('Register here',style: TextStyle(color: Colors.teal,fontSize: 16))),
                      ],
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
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
}