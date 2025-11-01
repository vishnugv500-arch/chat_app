
import 'package:flutter/material.dart';

class Mybutton extends StatelessWidget {
   final void Function()? onTap;
  final String button;
   const Mybutton({super.key,required this.button,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.circular(10)
        ),
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.symmetric(horizontal: 30),
        child:Center(
          child: Text(button,),
        ),
      ),
    );
  }
}