import 'package:flutter/material.dart';
import 'package:to_do_app/ui/config/theme_color.dart';
class MyBottom extends StatelessWidget {
    final String text;
   final Function()? onTap;
  MyBottom({super.key, required this.text, required this.onTap});
 
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        width: 70,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(10),
        ),
        child:  Center(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}