import 'package:apq_alsham/core/constant_app.dart';
import 'package:apq_alsham/core/lanaguage.dart';
import 'package:apq_alsham/view/home_page/home_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ConstantApp.sharedPreferences = await SharedPreferences.getInstance();
  ConstantApp.lang = ConstantApp.sharedPreferences!.getString("lang") ?? "ar";
  ConstantApp.countryCode =
      ConstantApp.sharedPreferences!.getString("country") ?? "Ar";
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final Future<FirebaseApp> _inti = Firebase.initializeApp();
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      translations: Language(),
      title: 'توصيل  فوري | مندوب توصيل | توصيل | شركة عبق شام توصيل VIP',
      debugShowCheckedModeBanner: false,
      locale: Locale(
          ConstantApp.lang.toString(), ConstantApp.countryCode.toString()),
      //fallbackLocale: const Locale("en", "US"),
      fallbackLocale: const Locale("ar", "Ar"),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: FutureBuilder(
        future: _inti,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            debugPrint("Error");
          }
          if (snapshot.connectionState == ConnectionState.done) {
            return const HomePage();
          }
          return const CircularProgressIndicator();
        },
      ),
    );
  }
}
