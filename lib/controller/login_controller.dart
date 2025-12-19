import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:footware_client/model/user.dart';
import 'package:get/get.dart';
import 'package:otp_text_field_v2/otp_field_v2.dart';

class LoginController extends GetxController {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  late CollectionReference userCollection;

  TextEditingController registerNameCtrl = TextEditingController();
  TextEditingController registerNumberCtrl = TextEditingController();

  OtpFieldControllerV2 otpController = OtpFieldControllerV2();
  bool otpFieldShown = false;



  @override
  void onInit() {
    userCollection = firestore.collection('users');
    super.onInit();
  }


  addUser() {
    try {
      if(registerNameCtrl.text.isEmpty ||registerNumberCtrl.text.isEmpty){
        Get.snackbar(
          'Lỗi !!!',
          'Vui lòng điền vào ô trống này !',
          colorText: Colors.red,
        );
        return;
      }
      DocumentReference doc = userCollection.doc();
      User user = User(
        id: doc.id,
        name: registerNameCtrl.text,
        number: int.parse(registerNumberCtrl.text),

      );
      final userJson = user.toJson();
      doc.set(userJson);
      Get.snackbar(
        'Thành công',
        'Thêm người dùng thành công',
        colorText: Colors.green,
      );
    } catch (e) {
      Get.snackbar(
        'Lỗi !!!',
        e.toString(),
        colorText: Colors.red,
      );
      print(e);
    }
  }

  sendOtp() {
    final random = Random();
    int? otp = 1000 + random.nextInt(9000);
    print(otp);
    if (otp != null) {
      otpFieldShown = true;
      Get.snackbar('Thành công', 'OTP đã gửi thành công !!', colorText: Colors.green);
    }else{
      Get.snackbar('Error', 'Otp Not send !!', colorText: Colors.red);
    }
  }
}
