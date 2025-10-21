import 'dart:io';

import 'package:flutter/cupertino.dart';

class CustomNavigator {

  static Route createRoute(BuildContext context,Widget page){
    if(Platform.isIOS){
      return CupertinoPageRoute(
        builder: (_) => page,
      );
    }
    else{
      return PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeOut;

          var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      );
    }

  }

  static Future push (BuildContext context,Widget page){
    return Navigator.push(context, CustomNavigator.createRoute(context, page));
  }

  static Future pushReplacement (BuildContext context,Widget page){
    return Navigator.pushReplacement(context, CustomNavigator.createRoute(context, page));
  }

  static Future pushAndRemoveUntil(BuildContext context,Widget page){
    return Navigator.pushAndRemoveUntil(context, CustomNavigator.createRoute(context, page), (route) => false);
  }
}