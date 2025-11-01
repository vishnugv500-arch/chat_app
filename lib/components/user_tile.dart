//import 'package:flutter/ma';
// ignore: must_be_immutable
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Usertile extends StatelessWidget {
  final String text;
  final VoidCallback ontap;
  const Usertile({super.key, required this.text, required this.ontap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(text,style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary)),
      onTap: ontap,
      leading: CircleAvatar(
        child: Text(text[0].toUpperCase(), style: TextStyle(fontSize: 20)),
      ),
      trailing: Icon(CupertinoIcons.smiley,color: Theme.of(context).colorScheme.inversePrimary,),
      
    );
  }
}
