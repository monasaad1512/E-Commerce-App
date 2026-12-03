import 'package:ecommerce_app/utils/app_routes.dart';
import 'package:ecommerce_app/views/pages/custome_bottom_navbar.dart';
import 'package:ecommerce_app/views/pages/products_details_page.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.homeRoute:
        return MaterialPageRoute(builder: (_) => const CustomeBottomNavbar(),settings: settings);
      case AppRoutes.productDetailsRoute:
        return MaterialPageRoute(builder: (_) => const ProductsDetailsPage(),settings: settings);
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}