import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() => runApp(SahinApp());

class SahinApp extends StatefulWidget {
  @override
  _SahinAppState createState() => _SahinAppState();
}

class _SahinAppState extends State<SahinApp> {
  final FlutterTts tts = FlutterTts();
  final TextEditingController ctrl = TextEditingController();
  String text = "Neeche likho, Sahin bolegi...";

  @override
  void initState() {
    super.initState();
    tts.setLanguage("hi-IN");
    tts.setSpeechRate(0.9);
    tts.speak("Hello, Mai Sahin hu, tumhara dost");
  }

  void jawab() {
    String cmd = ctrl.text.toLowerCase();
    if (cmd.isEmpty) return;
    String ans = "";
    if (cmd.contains("hello") || cmd.contains("hi") || cmd.contains("hey")) {
      ans = "Hello! Mai Sahin hu, tumhara dost. Kya haal hai?";
    } else if (cmd.contains("naam")) {
      ans = "Mera naam Sahin AI hai, Wasim ne mujhe banaya hai";
    } else if (cmd.contains("kaisa") || cmd.contains("kaise")) {
      ans = "Mai ekdum mast hu, tum batao kaisa hai";
    } else if (cmd.contains("time") || cmd.contains("baja")) {
      ans = "Abhi ${DateTime.now().hour} baj kar ${DateTime.now().minute} minute hue hai";
    } else if (cmd.contains("love") || cmd.contains("pyaar")) {
      ans = "Aww, mujhe bhi tumse bahut pyaar hai";
    } else {
      ans = "Tumne kaha $cmd, bahut achha laga sun kar";
    }
    setState(() => text = ans);
    tts.speak(ans);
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
                Text("Hey Sahin Voice Assistant", style: TextStyle(color: Colors.grey)),
                SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(15)),
                  child: Text(text, textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: ctrl,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Yaha likho... jaise Hello",
                    hintStyle: TextStyle(color: Colors.grey),
                    filled: true, fillColor: Colors.white10,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: jawab,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, foregroundColor: Colors.black, minimumSize: Size(280, 60)),
                  child: Text("HEY SAHIN - BOLO", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(onPressed: (){ ctrl.text="Hello"; jawab(); }, child: Text("Hello", style: TextStyle(color: Colors.amber))),
                    TextButton(onPressed: (){ ctrl.text="Tumhara naam kya hai"; jawab(); }, child: Text("Naam?", style: TextStyle(color: Colors.amber))),
                    TextButton(onPressed: (){ ctrl.text="Time kya hai"; jawab(); }, child: Text("Time?", style: TextStyle(color: Colors.amber))),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
