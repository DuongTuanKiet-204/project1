import 'package:flutter/material.dart';
import 'package:footware_client/controller/login_controller.dart';
import 'package:get/get.dart';

import '../widgets/otp_text_field.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(builder: (ctrl) {
      return Scaffold(
        body: Container(
          width: double.maxFinite,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.blueGrey[50],
          ), // BoxDecoration
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Create Your Account !',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ), // TextStyle
              ), // Text
              const SizedBox(height: 20),
              TextField(
                keyboardType: TextInputType.phone,
                controller: ctrl.registerNameCtrl,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ), // OutlineInputBorder
                  prefixIcon: const Icon(Icons.phone_android),
                  labelText: 'Your Name',
                  hintText: 'Enter your Name',
                ), // InputDecoration
              ), // TextField
              const SizedBox(height: 20),
              TextField(
                controller: ctrl.registerNumberCtrl,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ), // OutlineInputBorder
                  prefixIcon: const Icon(Icons.phone_android),
                  labelText: 'Mobile Number',
                  hintText: 'Enter your mobile number',
                ), // InputDecoration
              ), // TextField
              const SizedBox(height: 20),
              OtpTextField(otpController: ctrl.otpController, visible: ctrl.otpFieldShown),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if(ctrl.otpFieldShown){
                    ctrl.addUser();
                  }else{
                    ctrl.sendOtp();
                  }
                },

                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.deepPurple,
                ),
                child: Text(ctrl.otpFieldShown ? 'register' : 'Send OTP'),
              ), // ElevatedButton
              TextButton(
                onPressed: () {}, child: const Text('Login'))
            ],
          ), // Column
        ), // Container
      );
    }); // Scaffold
  }
}
