import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jichat/services/auth/auth_service.dart';
import 'package:jichat/components/buttonF.dart';
import 'package:jichat/components/textField.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  final void Function()? onTap;
  LoginPage({super.key, required this.onTap});

  // login method
  void login(BuildContext context) async {
    // auth service
    final authservice = AuthService();
    try {
      await authservice.signInWithEmailPassword(
        emailController.text,
        passController.text,
      );
    } catch (e) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          icon: Icon(CupertinoIcons.xmark, size: 20, color: Colors.red),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20),
          ),
          title: Text(
            'Something went wrong !',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: SizedBox(
            height: 200,
            width: 300,
            child: Text(e.toString(), style: TextStyle(fontSize: 17)),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.message,
              size: 60,
              color: Theme.of(context).colorScheme.primary,
            ),

            SizedBox(height: 30),

            Text(
              "welcome back",
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 20,
              ),
            ),

            SizedBox(height: 30),

            MytextField(
              teXt: "E-mail",
              obse: false,
              contRoller: emailController,
            ),

            SizedBox(height: 10),

            MytextField(
              teXt: "Password",
              obse: true,
              contRoller: passController,
            ),

            SizedBox(height: 60),

            Mybutton(button: 'Login', onTap: () => login(context)),

            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Not a member? ",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    "Register now",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
