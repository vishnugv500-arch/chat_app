import 'package:flutter/material.dart';

class MytextField extends StatelessWidget {
  // ignore: prefer_typing_uninitialized_variables
  final String teXt;
  final bool obse;
  final TextEditingController contRoller;
  final FocusNode? focusNode;
  final Function(String)? onchanged;

  const MytextField({
    super.key,
    required this.teXt,
    required this.obse,
    required this.contRoller,
    this.focusNode,
    this.onchanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: TextField(
        style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),
        obscureText: obse,
        controller: contRoller,
        focusNode: focusNode,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.tertiary,
            ),
            borderRadius: BorderRadius.circular(50),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
            borderRadius: BorderRadius.circular(50),
          ),

          fillColor: Theme.of(context).colorScheme.secondary,
          filled: true,
          hintText: teXt,
          hintStyle: TextStyle(color: Theme.of(context).colorScheme.primary),
        ),
        onChanged: onchanged,
      ),
    );
  }
}
