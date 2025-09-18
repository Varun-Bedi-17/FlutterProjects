import 'package:chat_application/providers/google_sign_in_provider.dart';
import 'package:chat_application/providers/phone_autehntication_provider.dart';
import 'package:flutter/material.dart';

import '../utils/configs.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _userPhoneNumber = TextEditingController();
  bool _isButtonEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(Config.splashBgImage),
                  fit: BoxFit.fitHeight)),
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                      height: MediaQuery.of(context).size.height * 0.5,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(25),
                            bottomRight: Radius.circular(25),
                          ),
                          image: DecorationImage(
                              image: AssetImage(Config.loginGetStartedImg),
                              fit: BoxFit.fill),
                          boxShadow: [
                            BoxShadow(
                                color: Color(0xa8efb4e8),
                                spreadRadius: 10,
                                blurRadius: 10)
                          ])),
                  Container(
                    height: MediaQuery.of(context).size.height*0.4,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10.0, vertical: 35),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Column(
                            children: [
                              Text(
                                "Get Started",
                                style: TextStyle(
                                    fontSize: 25, color: Colors.white, height: 1.0),
                                textAlign: TextAlign.start,
                              ),
                              Text(
                                "with Bakar Bakar",
                                style: TextStyle(
                                    fontSize: 12, color: Colors.white, height: 1.0),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                          TextField(
                            controller: _userPhoneNumber,
                            keyboardType: TextInputType.number,
                            maxLength: 10,
                            cursorColor: Colors.white,
                            onChanged: (text) {
                              setState(() {
                                // Enable the button if the text length is 10
                                _isButtonEnabled = text.length == 10;
                              });
                            },
                            decoration: InputDecoration(
                                enabledBorder: const OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                    borderSide: BorderSide(
                                      color: Colors.black,
                                      width: 1,
                                    )),
                                focusedBorder: const OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                    borderSide: BorderSide(
                                      color: Colors.white,
                                      width: 1,
                                    )),
                                hintText: "Enter your mobile number",
                                contentPadding: const EdgeInsets.all(10),
                                prefixIcon: Image.asset(
                                  Config.indiaFlagImg,
                                  scale: 5.0,
                                ),
                                isCollapsed: true,
                                counterText: ""),
                          ),
                          Center(
                            child: ElevatedButton(
                              onPressed: _isButtonEnabled
                                  ? () {
                                String phoneNumber = '+91${_userPhoneNumber.text.toString()}';
                                print(phoneNumber);
                                      PhoneAuthenticationProvider.verifyPhoneNumber(phoneNumber);
                                    }
                                  : null,
                              style: ElevatedButton.styleFrom(
                                // Change the background color of the button
                                backgroundColor: const Color(0xfff5a6e7),
                              ),
                              child: Text(
                                "Send OTP",
                                style: TextStyle(
                                    color: _isButtonEnabled
                                        ? Colors.white
                                        : Colors.grey.shade800),
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 1.0, // Thickness of the line
                                width: 50.0, // Length of the line
                                color: Colors.black, // Color of the line
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text('or'),
                              ),
                              Container(
                                height: 1.0,
                                width: 50.0,
                                color: Colors.black,
                              ),
                            ],
                          ),
                          Center(
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width*0.7,
                              child: ElevatedButton(
                                onPressed: () {
                                  GoogleSignInHelperClass.signInWithGoogle();
                                },
                                style: ElevatedButton.styleFrom(
                                  // Change the background color of the button
                                  backgroundColor: const Color(0xfff5a6e7),
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                      radius: 15,
                                      backgroundImage:
                                          AssetImage(Config.googleLogoImg),
                                      backgroundColor: Colors.transparent,
                                    ),
                                    SizedBox(width: 15,),
                                    Text(
                                      "Sign in with Google",
                                      style: TextStyle(color: Colors.white),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )),
    );
  }
}
