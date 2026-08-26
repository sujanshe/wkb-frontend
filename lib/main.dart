import 'package:flutter/material.dart';
import 'package:wkb/controllers/cart_controller.dart';
import 'package:wkb/controllers/popular_product_controller.dart';
import 'package:wkb/controllers/recommended_product_controller.dart';
import 'package:wkb/pages/auth/sign_in_page.dart';
import 'package:wkb/pages/auth/sign_up_page.dart';
import 'package:wkb/pages/cart/cart_page.dart';
import 'package:wkb/pages/food/popular_food_detail.dart';
import 'package:wkb/pages/food/recommended_food_detail.dart';
import 'package:wkb/pages/home/food_page_body.dart';
import 'package:wkb/pages/home/main_food_page.dart';
import 'package:get/get.dart';
import 'package:wkb/pages/splash/splash_page.dart';
import 'package:wkb/routes/route_helper.dart';
import 'package:wkb/utils/colors.dart';
import 'helper/dependencies.dart' as dep;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dep.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    Get.find<CartController>().getCartData();
    return GetBuilder<PopularProductController>(builder:(_){
      return GetBuilder<RecommendedProductController>(builder: (_){
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          //home: SignInPage(),
          //home: SplashScreen(),
          initialRoute: RouteHelper.getSplashPage(),
          getPages: RouteHelper.routes,
          theme: ThemeData(
            primaryColor: AppColors.mainColor,
            fontFamily:  "Lato",
          ),

        );

      });
    });
  }
}

