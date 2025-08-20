

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_coding_albertus/config/routes/app_routes.dart';
import 'package:test_coding_albertus/config/themes/app_themes.dart';

class App extends StatelessWidget {
  const App({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Test Coding Albertus",
      debugShowCheckedModeBanner: false,
      // routing
      initialRoute: loginPageRoute,
      getPages: appRoutes,
      theme: AppThemes.defaultTheme(context),
      builder: ((buildContext, child){
        return MediaQuery(
            data: MediaQuery.of(buildContext).copyWith(textScaler: TextScaler.linear(1.0)),
            child: Navigator(
              onGenerateRoute: (_) => MaterialPageRoute(
                  builder: (_) => child ?? SizedBox()
              ),
            )
        );
      }),

    );
  }
}