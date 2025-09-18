import 'package:chat_application/screens/login_page.dart';
import 'package:chat_application/utils/configs.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  
  
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1500), (){
      checkSignedIn();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginPage()));
    });
  }

  checkSignedIn() {

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(Config.splashBgImage),
              fit: BoxFit.fitHeight
            )),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage(Config.appIcon),
              ),
              Text(
                "Bakar Bakar",
                style: TextStyle(
                  color: Color(0xffffffff),
                  fontSize: 20
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

}
