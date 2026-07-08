import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'features/splash/presentation/splash_screen.dart';
import 'firebase_options.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     debugShowCheckedModeBanner: false,
      theme: ThemeData(
          scaffoldBackgroundColor: Color(0xffF8FAFC),

          appBarTheme: AppBarTheme(

            backgroundColor: Color(0xffF8FAFC),

            surfaceTintColor: Colors.transparent,

            elevation: 0,
            scrolledUnderElevation: 0,

            centerTitle: true,
            titleTextStyle: TextStyle(

              color: Colors.black,

              fontSize: 20,

              fontWeight: FontWeight.bold,

            ),

          ),

          inputDecorationTheme: InputDecorationTheme(

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Colors.grey.shade400,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Colors.green,
                width: 2,
              ),
            ),

            labelStyle: TextStyle(
              color: Colors.grey,
            ),

            floatingLabelStyle: TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),

          ),

        ),
      home: SplashScreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {


  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(

          mainAxisAlignment: .center,
          children: [
            Text('You have pushed the button this many times:'),

          ],
        ),
      ),
    );
  }
}
