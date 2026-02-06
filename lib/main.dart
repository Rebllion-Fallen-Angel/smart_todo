import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_todo/firebase_options.dart';
import 'package:firebase_todo/pages/addtodo.dart';
import 'package:firebase_todo/pages/home.dart';
import 'package:firebase_todo/pages/login.dart';
import 'package:firebase_todo/pages/mainpage.dart';
import 'package:firebase_todo/pages/register.dart';
import 'package:firebase_todo/pages/setting.dart';
import 'package:firebase_todo/service/authgate.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: [
        GetPage(name: '/home', page: () => HomePage()),
        GetPage(name: '/login', page: () => LoginPage()),
        GetPage(name: '/register', page: () => RegisterPage()),
        GetPage(name: '/addtodo', page: () => Addtodo()),
        GetPage(name: '/mainpage', page: () => Mainpage()),
        GetPage(name: '/authgate', page: () => AuthGate()),
        GetPage(name: '/setting', page: () => SettingPage()),
      ],
      initialRoute: '/authgate',
    )
  );
}



