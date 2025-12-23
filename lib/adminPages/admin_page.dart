import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:help_disk_app/services/auth_services.dart';
import 'package:help_disk_app/services/complains_services.dart';
import 'package:help_disk_app/authPages/login_page.dart';
import 'package:help_disk_app/classes/user_coomplains_response.dart';
import 'package:intl/intl.dart';

import 'update_complain_page.dart';

class AdminPage extends StatefulWidget {
  AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  final searchController = TextEditingController();

  final data = <UserWithComplains>[].obs;
  final pickUpData=<UserWithComplains>[].obs;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final result = await ComplainsServices().selectComplainsWithUsers();
    data.value = result ?? [];
    pickUpData.assignAll(data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          toolbarHeight: 100,
          backgroundColor: Colors.teal,
          titleSpacing: 0,
          title: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'All Complaints',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white
                      ),
                    ),
                    IconButton(onPressed: () async {
                      await AuthServices().logOut();
                      Get.off(LoginPage());
                    }, icon: Icon(Icons.logout,color: Colors.white,))
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: TextField(
                    onChanged: (a){
                      data.assignAll(pickUpData.where(
                              (value)=>value.user.userName.toLowerCase().contains(a.toLowerCase())||
                                  value.complainTitle.toLowerCase().contains(a.toLowerCase())
                        ).toList()
                      );
                    },
                    decoration: InputDecoration(
                      hintStyle: TextStyle(color: Colors.grey),
                      hintText: 'Search Complaints...',
                      prefixIcon: const Icon(Icons.search,color: Colors.grey,),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
                SizedBox(height: 15,)
              ],
            ),
          ),
      ),
        backgroundColor: Color(0xFFEDE8E8),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                      onTap: (){
                        data.assignAll(pickUpData);
                      },
                    child: buildCard('All')),
                  InkWell(
                    onTap: (){
                      data.assignAll(pickUpData.where((value)=>value.isFinished==false).toList());
                    },
                    child: buildCard('Pending')
                  ),
                  InkWell(
                      onTap: (){
                        data.assignAll(pickUpData.where((value)=>value.isFinished==true).toList());
                      },
                    child: buildCard('Done')
                  ),
                ],
              ),
            ),

            Obx(() {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (ctx, index) =>
                        Column(
                          children: [

                            InkWell(
                              onTap:() async {
                                final result = await Get.to(() => UpdateComplainPage(), arguments: data[index].id);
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
                                        mainAxisAlignment: MainAxisAlignment
                                            .spaceBetween,
                                        children: [
                                          Text(data[index].complainTitle,
                                            style: TextStyle(fontSize: 25,
                                                fontWeight: FontWeight.w600),),
                                          Obx(() {
                                            return Card(
                                              color: data[index].isFinished !=
                                                  false ? Colors.teal : Colors.amber,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(4.0),
                                                child: data[index].isFinished != false ? Text('Done',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 17,
                                                      fontWeight: FontWeight.bold),) :
                                                Text('Not Done', style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold),),
                                              ),
                                            );
                                          })
                                        ],
                                      ),
                                      SizedBox(height: 7,),
                                      Text(data[index].user.userName,
                                          style: TextStyle(
                                              color: Colors.grey, fontSize: 20)),SizedBox(height: 7,),
                                      Text(
                                        DateFormat('MM/dd/yyyy').format(
                                            data[index].createdAt),
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 15),
                                      ), SizedBox(height: 10,)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 15,)
                          ],
                        ),
                  ),
                ),
              );
            }),
          ],
        )
    );
  }

  Widget buildCard(String text) {
    return InkWell(
      child: Card(
        color: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        child: Padding(
          padding: const EdgeInsets.only(
              left: 20, right: 20, top: 5, bottom: 5),
          child: Text(text, style: TextStyle(
              color: Colors.black, fontSize: 22, fontWeight: FontWeight.w400),),
        ),
      ),
    );
  }
}
