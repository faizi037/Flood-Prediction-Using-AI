import 'package:firebase_core/firebase_core.dart';
import 'package:myfyp/theme/colors.dart';
// import 'package:floodwatch_weather/views/auth/login.dart';
// import 'package:floodwatch_weather/views/auth/signup.dart';
// import 'package:floodwatch_weather/views/dashboard.dart';
import 'package:myfyp/views/splashscreen.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'controller/splashController.dart';
import 'firebase_options.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
  ));
  await _requestLocationPermission(); // Ensure permission before app starts
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp( const MyApp());

}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flood Prediction',
      theme: ThemeData(
        primarySwatch: Colors.indigo,

        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.grey),
        useMaterial3: true,
      ),
      //home:S(),
      home: SplashScreen(),
      initialBinding: BindingsBuilder(
            () {
          //del this controller after check
          /*Get.put(
            MapPolyController(),
          );*/
          Get.put(
            SplashController(),
          );

        },
      ),
    );
  }
}

Future<void> _requestLocationPermission() async {
  LocationPermission permission;

  while (true) {
    // Check if location services are enabled
    bool isLocationEnabled = await Geolocator.isLocationServiceEnabled();
    if (!isLocationEnabled) {
      Get.snackbar(
        "Location Service Disabled",
        "Please enable location services to proceed.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      // Optionally open location settings for the user
      await Geolocator.openLocationSettings();
      await Future.delayed(Duration(seconds: 3)); // Wait before retrying
      continue; // Retry the loop to recheck
    }

    // Check and request location permissions
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar(
        "Location Permission Denied",
        "Please enable location permissions from settings.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      await Future.delayed(Duration(seconds: 3)); // Wait before retrying
    } else if (permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always) {
      break; // Exit loop if permission is granted
    }
  }
}


// Future<void> _requestLocationPermission() async {
//   LocationPermission permission;
//
//   while (true) {
//     permission = await Geolocator.checkPermission();
//
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//     }
//
//     if (permission == LocationPermission.deniedForever) {
//       Get.snackbar("Location Required", "Please enable location from settings.",
//           backgroundColor: Colors.red, colorText: Colors.white);
//       await Future.delayed(Duration(seconds: 3)); // Wait before retrying
//     } else if (permission == LocationPermission.whileInUse ||
//         permission == LocationPermission.always) {
//       break; // Exit loop if permission is granted
//     }
//   }
// }