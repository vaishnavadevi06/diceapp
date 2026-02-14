import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Profilescreen extends StatefulWidget {
  const Profilescreen({super.key});

  @override
  State<Profilescreen> createState() => _ProfilescreenState();
}

class _ProfilescreenState extends State<Profilescreen> {
  bool showpassword = false;
  String emailaddress = "";
  String password = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 50,
              right: 50,
              top: 20,
              bottom: 20,
            ),
            child: TextField(
              onChanged: (value) {
                emailaddress = value;
                password = value;
              },
              
              decoration: InputDecoration(
                hintText: 'PLEASE ENTER THE EMAIL',

                fillColor: Colors.blueAccent,
                filled: true,
                border: OutlineInputBorder(
                  borderSide: BorderSide(width: 0),
                  borderRadius: BorderRadius.circular(40),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              obscureText: showpassword,
              decoration: InputDecoration(
                hintText: 'ENTER THE PASSWORD',
                suffixIcon: GestureDetector(
                  child:
                      showpassword == true
                          ? Icon(Icons.visibility_off)
                          : Icon(Icons.visibility),
                  onTap: () {
                    setState(() {
                      showpassword = !showpassword;
                    });
                  },
                ),
                fillColor: Colors.greenAccent,
                filled: true,
                border: OutlineInputBorder(
                  borderSide: BorderSide(width: 0),
                  borderRadius: BorderRadius.circular(40),
                ),
              ),
            ),
          ),
          RawMaterialButton(
            onPressed: () async {
              await FirebaseAuth.instance.createUserWithEmailAndPassword(
                email: emailaddress,
                password: password,
              );
            },
            child: Text("sign up"),
            fillColor: Colors.grey,
          ),
        ],
      ),
    );
  }
}
