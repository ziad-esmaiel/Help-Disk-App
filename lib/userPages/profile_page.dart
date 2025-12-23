import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:help_disk_app/services/auth_services.dart';
import 'package:help_disk_app/authPages/login_page.dart';
import 'package:help_disk_app/classes/user.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  final user = Rxn<User>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    user.value = await AuthServices().userData(Get.arguments as int);
  }

  String splitName(String name) {
    final parts = name.trim().split(' ');

    if (parts.length >= 2) {
      return parts[0][0].toUpperCase() + parts[1][0].toUpperCase();
    } else if (parts.isNotEmpty) {
      return parts[0][0].toUpperCase();
    } else {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(preferredSize: Size.fromHeight(75),
        child: AppBar(
          // actions: [
          //   IconButton(onPressed: () async {
          //     await AuthServices().logOut();
          //     Get.off(LoginPage());
          //   }, icon: CircleAvatar(
          //     backgroundColor: Color(0xFFE0E6E8),
          //     radius: 20,
          //     child: Icon(Icons.logout, color: Colors.teal, size: 30,),
          //   )), SizedBox(width: 13,)
          // ],
          iconTheme: IconThemeData(color: Colors.white, size: 30),
          title: FittedBox(
            child: Text('Profile',
              style: TextStyle(fontSize: 30,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),),
          )
          , backgroundColor: Colors.teal,),),
      backgroundColor: Color(0xFFEDE8E8),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height:20,),
            Obx(() {
              return user.value==null? Center(child: CircularProgressIndicator()) :Column(
                children: [
                     SizedBox(
                       width: Get.width
                       ,child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            children: [
                                CircleAvatar(
                                  radius: 55,
                                  backgroundColor: Colors.teal,
                                  child: Text(splitName(user.value!.userName,),
                                    style: TextStyle(color: Colors.white,fontSize: 25,fontWeight: FontWeight.bold),),
                                ),
                              SizedBox(height: 10,),
                              Text(user.value!.userName,style: TextStyle(color: Colors.black,fontWeight: FontWeight.w500,fontSize: 25),),
                              SizedBox(height: 5,),
                              Text(user.value!.gmail,style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w500,fontSize: 20),),
                              SizedBox(height: 15,)
                            ],
                          ),
                        ),
                      ),
                     ),
                  SizedBox(height: 10,),
                  SizedBox(
                    width:Get.width,
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child:Column(
                        children: [
                          Container(
                            height: 70,
                            width: Get.width
                            ,decoration: BoxDecoration(
                              color: Colors.grey,
                              shape: BoxShape.rectangle,
                              // borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text('Account Information',style: TextStyle(color: Colors.black,fontSize: 25,fontWeight: FontWeight.bold),),
                            ),
                          ),SizedBox(height: 15,),
                          buildRow(Icons.person,massage: 'Full Name',des: user.value!.userName),
                          SizedBox(height: 10,),
                          Divider(),
                          buildRow(Icons.email_outlined,massage: 'Email Address',des: user.value!.gmail),
                          SizedBox(height: 25,),
                        ],
                      ) ,
                    ),
                  )
                ],
              );
            }),
          ],
        ),
      )

    );
  }

  Row buildRow(IconData icon,{String ?massage, String ?des}) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            width: 50,
            height: 50,
            child: Card(
              elevation: 2,
              color: Color(0xFFD0F6F3),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)
              ),
              child: Icon(icon, color: Colors.teal, size: 30,),
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(massage!, style: TextStyle(color: Colors.grey,fontSize: 20),),
            Text(des! ,style: TextStyle(color: Colors.black,fontSize: 20),),
          ],
        ),
      ],
    );
  }
}
