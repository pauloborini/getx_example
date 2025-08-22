import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:motels/core/bindings/app_binding.dart';
import 'package:motels/core/constants/constants.dart';
import 'package:motels/core/ui/theme/custom_scroll_behavior.dart';
import 'package:motels/core/ui/theme/theme_config.dart';
import 'package:motels/features/home/bindings/home_binding.dart';
import 'package:motels/features/home/view/home_page.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      enableScaleWH: () => false,
      enableScaleText: () => true,
      builder: (context, child) {
        return GetMaterialApp(
          initialBinding: AppBinding(),
          scrollBehavior: CustomScrollBehavior(),
          title: AppConstants.appName,
          theme: ThemeConfig.theme,
          getPages: [
            GetPage(
              name: '/',
              page: () => const HomePage(),
              binding: HomeBinding(),
            ),
          ],
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
