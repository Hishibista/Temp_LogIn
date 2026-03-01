import 'package:flutter/material.dart';
import 'package:responsive_design/profile_card.dart';
import 'firebase_options.dart';
//import 'package:firebase_core/fire_core.dart';
import 'package:firebase_core/firebase_core.dart';


void main() async{

  // Initialize the firebase service *before* we display widgets
  // make sure flutter is ready before calling login service 
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});



  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Responsive Design',
      home: const ProfileCard(),
    );
  }
}
