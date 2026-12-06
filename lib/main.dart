import 'package:flutter/material.dart';
void main() => runApp(SahinApp());
class SahinApp extends StatefulWidget {
  @override
  _SahinAppState createState() => _SahinAppState();
}
class _SahinAppState extends State<SahinApp> {
  final TextEditingController ctrl = TextEditingController();
  String text = "Neeche likho, Sahin jawab degi...";
  void jawab() {
    String cmd = ctrl.text.toLowerCase();
    if (cmd.isEmpty) return;
    String ans = "Tumne kaha $cmd, bahut achha laga";
    if (cmd.contains("hello") || cmd.contains("hi")) ans = "Hello! Mai Sahin hu, tumhara dost.";
    if (cmd.contains("naam")) ans = "Mera naam Sahin AI hai, Wasim ne banaya hai";
    setState(() => text = ans);
    ctrl.clear();
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFF0A0A1A),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.account_circle, size: 100, color: Colors.amber),
                Text("SAHIN AI", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                SizedBox(height: 20),
                Container(padding: EdgeInsets.all(15), decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(15)), child: Text(text, textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 16))),
                SizedBox(height: 20),
                TextField(controller: ctrl, style: TextStyle(color: Colors.white), decoration: InputDecoration(hintText: "Yaha likho... Hello", hintStyle: TextStyle(color: Colors.grey), filled: true, fillColor: Colors.white10, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)))),
                SizedBox(height: 15),
                ElevatedButton(onPressed: jawab, style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, foregroundColor: Colors.black, minimumSize: Size(280, 60)), child: Text("HEY SAHIN - BOLO", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
