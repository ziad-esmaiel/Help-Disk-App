import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:help_disk_app/userPages/add_complain_page.dart';
import 'package:help_disk_app/services/auth_services.dart';
import 'package:help_disk_app/classes/complain.dart';
import 'package:help_disk_app/userPages/complain_page.dart';
import 'package:help_disk_app/userPages/profile_page.dart';
import 'package:help_disk_app/classes/user.dart';
import 'package:intl/intl.dart';


import '../authPages/login_page.dart';
import '../services/complains_services.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {


  final userId = Get.arguments as int;
  final complains = <Complain>[].obs;

  final done =<RxBool> [].obs;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final result = await ComplainsServices().selectComplainsByUserId(userId);
    complains.value = result ?? [];
    done.assignAll(List.generate(complains.length, (_)=>false.obs));
    print(complains);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(preferredSize: Size.fromHeight(75),
        child: AppBar(
          actions: [
            IconButton(onPressed: () async {
              await AuthServices().logOut();
              Get.off(LoginPage());
            }, icon: CircleAvatar(
              backgroundColor: Color(0xFFE0E6E8),
              radius: 20,
              child: Icon(Icons.logout, color: Colors.teal, size: 30,),
            )),
            IconButton(onPressed: (){
              Get.to(ProfilePage(),arguments:userId );
            }, icon: CircleAvatar(
              backgroundColor: Color(0xFFE0E6E8),
              radius: 20,
              child: Icon(Icons.person,color: Colors.teal,size: 30,),
            ))
          ],
          title: FittedBox(
            child: Text('My Complaints',
              style: TextStyle(fontSize: 30,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),),
          )
          , backgroundColor: Colors.teal,),),
      backgroundColor: Color(0xFFEDE8E8),
      body: Column(
        children: [
          Obx(() {
            return complains.isEmpty?  Center(child: Text('No complains',style: TextStyle(color: Colors.grey,fontSize: 20),)):
             Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                    itemCount: complains.length,
                    itemBuilder: (ctx, index) =>
                        Column(
                          children: [
                            SizedBox(height:15 ,),
                            InkWell(
                              onTap:() async {
                                final result = await Get.to(() => ComplainPage(), arguments: complains[index]);
                                if (result == true) {
                                  await loadData();
                                }
                              } ,
                              child: Card(
                                elevation: 4,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(complains[index].complainTitle,
                                            style: TextStyle(fontSize: 25,fontWeight: FontWeight.w600),),
                                          Obx(() {
                                            return Card(
                                              color: complains[index].isFinished!=false?Colors.teal:Colors.amber,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(4.0),
                                                child: complains[index].isFinished!=false?Text('Done',style: TextStyle(color: Colors.white,fontSize: 17,fontWeight: FontWeight.bold),):
                                                Text('Not Done',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),),
                                              ),
                                            );
                                          })
                                        ],
                                      ),
                                      SizedBox(height: 15,),
                                      Text(
                                        DateFormat('MM/dd/yyyy').format(complains[index].createdAt!),
                                        style: TextStyle(color: Colors.grey,fontSize: 15),
                                      ),SizedBox(height: 10,)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            );
          })
        ],
      ),
      floatingActionButton:Container(
        width: 75,
        height: 75,
        decoration: BoxDecoration(
            color: Colors.teal,
            shape: BoxShape.circle,
            boxShadow:[
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 4),
              )
            ]
        ),
        child: IconButton(onPressed: () async {
          final result = await Get.to(AddComplainPage(),arguments: userId);
          if (result == true) {
            await loadData();
          }
        }, icon: Icon(Icons.add,color: Colors.white,size: 30,)),
      ),
    );
  }
}
