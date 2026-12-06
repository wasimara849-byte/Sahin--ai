import 'package:flutter/material.dart';

void main() => runApp(SahinApp());

class SahinApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFF0A0A1A),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.account_circle, size: 120, color: Colors.amber),
              Text("SAHIN AI", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
              Text("Hey Sahin Voice Assistant", style: TextStyle(color: Colors.grey)),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, foregroundColor: Colors.black, minimumSize: Size(280, 60)),
                child: Text("HEY SAHIN - BOLO", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 20),
              Text("Version 1 - Design Ready", style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}
