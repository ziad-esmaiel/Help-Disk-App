import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:help_disk_app/classes/complain_userName_response.dart';
import 'package:help_disk_app/services/complains_services.dart';
import 'package:intl/intl.dart';

class UpdateComplainPage extends StatefulWidget {
  const UpdateComplainPage({super.key});

  @override
  State<UpdateComplainPage> createState() => _UpdateComplainPageState();
}

class _UpdateComplainPageState extends State<UpdateComplainPage> {

  final respController = TextEditingController().obs;

  final id = Get.arguments as int;

  final data = Rxn<ComplainWithUserName>();

  final isEmpty=0.obs;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final result = await ComplainsServices().selectAllComplainWithUser(id);
    if (result != null && result.isNotEmpty) {
      data.value = result[0];
      respController.value.text = data.value!.resp??'';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(preferredSize: Size.fromHeight(75),
        child: AppBar(
          iconTheme: IconThemeData(color: Colors.white, size: 28),
          title: FittedBox(
            child: Text('Complaints Details',
              style: TextStyle(fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),),
          )
          , backgroundColor: Colors.teal,

        ),),
      backgroundColor: Color(0xFFEDE8E8),
      body: Obx(() {
        if (data.value == null) {
          return Center(child: CircularProgressIndicator());
        } else {
          return SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Card(
                  color: Colors.white,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(data.value!.complainTitle,
                                style: TextStyle(fontSize: 22)),
                            Card(
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              color: data.value!.isFinished
                                  ? Colors.teal
                                  : Colors.amber,
                              child: Padding(
                                padding: const EdgeInsets.all(6.0),
                                child: Text(
                                  data.value!.isFinished ? 'Done' : 'Not Done',
                                  style: TextStyle(fontSize: 18,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 25),
                        Text('Date', style: TextStyle(
                            fontSize: 18, color: Colors.grey)),
                        SizedBox(height: 5),
                        Text(DateFormat('MM/dd/yyyy').format(
                            data.value!.createdAt), style: TextStyle(
                            color: Colors.black87, fontSize: 20)),
                        SizedBox(height: 20),
                        Text('Description', style: TextStyle(
                            fontSize: 18, color: Colors.grey)),
                        SizedBox(height: 5),
                        Text(data.value!.complainDescription, style: TextStyle(
                            color: Colors.black87, fontSize: 20)),
                        SizedBox(height: 20),
                        Text('Attached Image', style: TextStyle(
                            fontSize: 18, color: Colors.grey)),
                        SizedBox(height: 5),
                        data.value!.image != null
                            ? Container(
                          height: 150,
                          width: 450,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                                image: NetworkImage(data.value!.image!,),fit: BoxFit.fill),
                          ),
                        )
                            : Text("user didn't upload image", style: TextStyle(
                            color: Colors.black87, fontSize: 20)),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                Card(
                  color: Colors.white,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                        top: 24, left: 24, right: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 4,
                              backgroundColor: Colors.teal,
                            ),
                            Text(' Admin Solution', style: TextStyle(
                                color: Colors.teal,
                                fontSize: 20,
                                fontWeight: FontWeight.w500),),
                            SizedBox(width: 50,),
                            Obx(() {
                              return data.value!.isSeen && data.value!.isFinished!=true? Text(
                                  " Didn't like \n the solution",
                                  style: TextStyle(color: Colors.teal,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500)) :
                              SizedBox.shrink();
                            }
                            )
                          ],
                        ),
                        SizedBox(height: 40,),
                        Text('Write your solution', style: TextStyle(
                            fontSize: 20),),
                        Obx(() {
                          return TextField(
                            onChanged: (a){
                              isEmpty.value=a.length;
                            },
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.black
                            ),
                            maxLines: 1,
                            controller: respController.value,
                            decoration: InputDecoration(
                              hintStyle: TextStyle(color: Color(0xFF919090)),
                              hintText: 'Enter the solution for the complaint...',
                              filled: true,
                              fillColor: Color(0xFFF5F5F5),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                    color: Color(0xFFCAC6C6), width: 3),
                              ),
                            ),
                          );
                        }),
                        SizedBox(height: 50,),
                        Center(
                          child: SizedBox(
                            width: 250,
                            height: 42,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.teal,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)
                                )
                              ),
                              onPressed:isEmpty.value>0? () async {
                                await ComplainsServices().adminUpdateComplain(id,isSeen: false,resp: respController.value.text );
                                Get.back(result: true);
                              }:null,
                              child: Text('Save Solution',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),)),
                          ),
                        ),
                        SizedBox(height: 20,)
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }
      }),
    );
  }
}
