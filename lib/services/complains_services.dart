import 'dart:convert';

import 'package:help_disk_app/classes/complain.dart';
import 'package:help_disk_app/classes/complain_userName_response.dart';
import 'package:help_disk_app/main.dart';
import 'package:help_disk_app/classes/user_coomplains_response.dart';

class ComplainsServices{

  Future<List<Complain>?> selectComplainsByUserId(int id) async {
    final resp=await cloud.from('Complains').select().eq('userId', id);

    if(resp.isEmpty){
      return null;
    }
    print(jsonEncode(resp));
    final result=complainFromJson(jsonEncode(resp));
    return result;
  }

  Future<List<UserWithComplains>?> selectComplainsWithUsers() async {
    final resp=await cloud.from('Complains').select('created_at,complainTitle,isFinished,id,User(userName)');
    print(jsonEncode(resp));
    if(resp.isNotEmpty){
      return userWithComplainsFromJson(json.encode(resp));
    }
    return null;
  }

  Future<void> updateComplain(int id, {bool? isFinished, bool? isSeen}) async {
    final updateData = <String, dynamic>{};

    if (isFinished != null) updateData['isFinished'] = isFinished;
    if (isSeen != null) updateData['isSeen'] = isSeen;

    if (updateData.isNotEmpty) {
      await cloud.from('Complains').update(updateData).eq('id', id);
    }
  }


  Future<void> addComplain(Complain complain) async {
    final resp=await cloud.from('Complains').insert(complain);
  }

  Future<List<ComplainWithUserName>?> selectAllComplainWithUser(int id) async {
    final resp=await cloud.from('Complains').select('*,User(userName)').eq('id', id);
    print(jsonEncode(resp));
    if(resp.isNotEmpty){
      final result=complainWithUserNameFromJson(json.encode(resp));
      return result;
    }
    return null;
  }
  Future<void> adminUpdateComplain(int id, {String ?resp, bool? isSeen}) async {
    final updateData = <String, dynamic>{};

    if (resp != null) updateData['resp'] = resp;
    if (isSeen != null) updateData['isSeen'] = isSeen;

    if (updateData.isNotEmpty) {
      await cloud.from('Complains').update(updateData).eq('id', id);
    }
  }

}