import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:sphere/bindings/general_bindings.dart';
import 'package:sphere/util/constants/colors.dart';
import 'package:sphere/util/theme/theme.dart';



class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: TAppTheme.lightTheme,
      darkTheme: TAppTheme.darkTheme,
      initialBinding: GeneralBindings(),
      home: const Scaffold(backgroundColor: SColors.primary, body: Center(child: CircularProgressIndicator(color: Colors.white))),
      // home: const LoginScreen(),
    );
  }
}
