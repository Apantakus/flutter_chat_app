import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_application1/main.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../services/auth_method.dart';
import 'home_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool loading = false;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      "https://static.vecteezy.com/system/resources/thumbnails/008/508/754/small/3d-chat-mail-message-notification-chatting-illustration-png.png",
                    ),
                  ),
                ),
              ),
            ),
            Text(
              "Flutter Chat App",
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 20),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 20),
                ),

                onPressed: () {
                  signInWithGoogle();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(
                      height: 36,
                      "https://www.citypng.com/public/uploads/preview/google-logo-icon-gsuite-hd-701751694791470gzbayltphh.png",
                    ),
                    SizedBox(width: 10),
                    Text("Sign in with Google", style: TextStyle(fontSize: 30)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Future<void> signInWithGoogle() async {
    setState(() {
      loading = true;
    });
    try{
      final userCredential = await GoogleSignInService.signInWithGoogle(context);
      if(!mounted) return;
      if(userCredential != null) {
        if(!mounted) return;
        Navigator.pushAndRemoveUntil(context,
            MaterialPageRoute(builder: (context)=> MyApp()),(route) =>false);
      }
    } catch(e){
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()),backgroundColor: Colors.red, ));
      rethrow;
    }
    finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

}
