import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:help_disk_app/classes/complain.dart';
import 'package:help_disk_app/services/complains_services.dart';
import 'package:intl/intl.dart';

class ComplainPage extends StatelessWidget {
  ComplainPage({super.key});

  final complain = Get.arguments as Complain;



  @override
  Widget build(BuildContext context) {
    final done = complain.isFinished.obs;
    final see=complain.isSeen.obs;
    return Scaffold(
      appBar: PreferredSize(preferredSize: Size.fromHeight(75),
        child: AppBar(
          iconTheme: IconThemeData(color: Colors.white, size: 28),
          title: FittedBox(
            child: Text('My Complaints',
              style: TextStyle(fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),),
          )
          , backgroundColor: Colors.teal,
          actions: [
            TextButton.icon(onPressed: () async {
              await ComplainsServices().updateComplain(complain.id!,isFinished: done.value,isSeen: see.value);
              Get.back(result: true);
            }, icon: Icon(Icons.save,color: Colors.white,size: 25,),
              label: Text('Save',style:TextStyle( color:Colors.white,fontSize: 20)),)
          ],

        ),),
      backgroundColor: Color(0xFFEDE8E8),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              color: Colors.white,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(complain.complainTitle,
                          style: TextStyle(fontSize: 22),),
                        Obx(() {
                          return Card(
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            color: done.value ? Colors.teal : Colors.amber,
                            child: Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: done.value == true ? Text('Done',
                                style: TextStyle(fontSize: 18,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),) : Text(
                                  'Not Done', style: TextStyle(fontSize: 18,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                            ),
                          );
                        }),
                      ],
                    ),
                    SizedBox(height: 25,),
                    Text('Data',
                      style: TextStyle(fontSize: 18, color: Colors.grey),),
                    SizedBox(height: 5,), Text(
                      DateFormat('MM/dd/yyyy').format(complain.createdAt!),
                      style: TextStyle(color: Colors.black87, fontSize: 20),
                    ), SizedBox(height: 20,),
                    Text('Description',
                        style: TextStyle(fontSize: 18, color: Colors.grey)),
                    SizedBox(height: 5,),
                    Text(complain.complainDescription,
                        style: TextStyle(color: Colors.black87, fontSize: 20)),
                    SizedBox(height: 20,),
                    Text('Attached Image',
                        style: TextStyle(fontSize: 18, color: Colors.grey)),
                    SizedBox(height: 5,),
                    complain.image != null ? Container(
                      height: 150,
                      width: 450,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                            image: NetworkImage(complain.image!),fit: BoxFit.fill),
                      ),
                    ) : Text("You don't upload image",
                        style: TextStyle(color: Colors.black87, fontSize: 20)),
                    SizedBox(height: 15,),
                    Obx(() {
                      return Center(
                        child: OutlinedButton(onPressed: () {
                          done.toggle();
                        },
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)
                              ),
                                side: BorderSide(
                                    color: Colors.teal,
                                    width: 2
                                )
                            ),
                            child: done.value ? Text('Mark as not done',
                              style: TextStyle(color: Colors.teal),) : Text(
                              'Mark as done',
                              style: TextStyle(color: Colors.teal),)),
                      );
                    }),
                  ],
                ),
              ),
            ),SizedBox(height: 30,),
            Card(
              color: Colors.white,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                      Text('The Solution :',style: TextStyle(fontSize: 18, color: Colors.grey)),
                        complain.resp != null
                            ? Obx(() {
                          return TextButton.icon(
                            onPressed: !see.value ? () async {
                              see.toggle();
                            } : null,
                            icon: Icon(Icons.remove_red_eye,
                                color: !see.value ? Colors.grey : Colors.teal),
                                label: !see.value
                                  ? Text('mark as seen',
                                  style: TextStyle(
                                      color: !see.value ? Colors.grey : Colors.teal))
                                  : Text('marked as seen',
                                  style: TextStyle(color: Colors.teal)),
                          );
                        })
                            : SizedBox.shrink(),
                    ],),
                    SizedBox(height: 20,),
                    complain.resp!=null?Text(complain.resp!,style: TextStyle(color: Colors.black87, fontSize: 22)):
                    Center(child: SizedBox(height:50,child: Text('Waiting for admin response',style: TextStyle(color: Colors.grey, fontSize: 20)))),
                    SizedBox(height: 10,)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
