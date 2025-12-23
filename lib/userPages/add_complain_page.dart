import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:help_disk_app/classes/complain.dart';
import 'package:help_disk_app/services/complains_services.dart';
import 'package:help_disk_app/main.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'user_page.dart';

class AddComplainPage extends StatelessWidget {
  AddComplainPage({super.key});

  final titleController = TextEditingController();
  final titleChecker = 0.obs;

  final descriptionController = TextEditingController();
  final descriptionChecker = 0.obs;

  final file = Rxn<File>();

  final userId = Get.arguments as int;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(preferredSize: Size.fromHeight(75),
        child: AppBar(
          iconTheme: IconThemeData(color: Colors.white, size: 28),
          title: FittedBox(
            child: Text('Add Complaints',
              style: TextStyle(fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),),
          )
          , backgroundColor: Colors.teal,
        ),),
      backgroundColor: Color(0xFFEDE8E8),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 15,),
                    Text('Title',
                      style: TextStyle(color: Colors.black87, fontSize: 20),),
                    TextField(
                      onChanged: (a) {
                        titleChecker.value = a.length;
                      },
                      controller: titleController,
                      decoration: InputDecoration(
                        hintStyle: TextStyle(color: Colors.grey),
                        hintText: 'Enter complaint title',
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
                    ),
                    SizedBox(height: 25,),
                    Text('Describe your issue',
                        style: TextStyle(color: Colors.black87, fontSize: 20)),
                    TextField(
                      onChanged: (a) {
                        descriptionChecker.value = a.length;
                      },
                      maxLines: 3,
                      controller: descriptionController,
                      decoration: InputDecoration(
                        hintStyle: TextStyle(color: Colors.grey),
                        hintText: 'Please describe the issue in detail...',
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
                    ),
                    SizedBox(height: 30,),
                    Text('Attach Image (Optional)',
                      style: TextStyle(color: Colors.black87, fontSize: 20),),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          height: 40
                          , child: ElevatedButton(
                          onPressed: () async {
                            final picker = ImagePicker();
                            final result = await picker.pickImage(
                                source: ImageSource.camera);
                            if (result != null) {
                              file.value = File(result.path);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8))),
                          child: Row(
                            children: [
                              Icon(Icons.camera_alt_outlined,
                                color: Colors.black54, size: 25,),
                              SizedBox(width: 10,),
                              Text('Camera', style: TextStyle(
                                  color: Colors.black54, fontSize: 20),)
                            ],
                          ),
                        ),
                        ),
                        ElevatedButton(onPressed: () async {
                          final picker = ImagePicker();
                          final result = await picker.pickImage(
                              source: ImageSource.gallery);
                          if (result != null) {
                            file.value = File(result.path);
                          }
                        },
                            style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8))),
                            child: Row(
                              children: [
                                Icon(Icons.photo, color: Colors.black54,
                                  size: 25,),
                                SizedBox(width: 10,),
                                Text('Gallery', style: TextStyle(
                                    color: Colors.black54, fontSize: 20),),
                              ],
                            )),
                      ],
                    ), SizedBox(height: 10,),
                    Obx(() =>
                    file.value == null ?
                    SizedBox.shrink() : Stack(
                        children: [
                          Container(
                            height: 150,
                            width: 450,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                  image: FileImage(file.value!,),
                                  fit: BoxFit.fill),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: InkWell(
                              onTap: () {
                                file.value = null;
                              },
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                padding: const EdgeInsets.all(4),
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                            ),
                          ),
                        ]
                    )
                    ),
                    SizedBox(height: 20,),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Obx(() {
                        return SizedBox(width: double.infinity,
                            child: ElevatedButton(
                                onPressed: titleChecker.value == 0 ||
                                    descriptionChecker.value == 0
                                    ? null
                                    : () async {
                                  if (file.value != null) {
                                    final fileExe = file.value!.path.split('.').last;
                                    final fileName = '${titleController.text}.$fileExe';
                                    await cloud.storage.from('Images').upload(
                                        fileName, file.value!,
                                        fileOptions: FileOptions(upsert: true));
                                    final url = cloud.storage.from('Images').getPublicUrl(fileName);
                                    final comp = Complain(complainTitle: titleController.text,
                                        complainDescription: descriptionController.text,
                                        userId: userId, image: url);
                                    final result = await ComplainsServices().addComplain(comp);
                                    Get.back(result: true);
                                  } else {
                                    print("----------------------------- $userId");
                                    final comp = Complain(
                                        complainTitle: titleController.text,
                                        complainDescription: descriptionController.text, userId: userId);
                                    final result = await ComplainsServices().addComplain(comp);
                                    Get.back(result: true,);
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.teal,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            8))),
                                child: Text('Submit Complaint',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 20),)));
                      }),
                    )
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
