import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';

void main() => runApp(SahinApp());

class SahinApp extends StatefulWidget {
  @override
  _SahinAppState createState() => _SahinAppState();
}

class _SahinAppState extends State<SahinApp> {
  final FlutterTts tts = FlutterTts();
  final SpeechToText stt = SpeechToText();
  String text = "Button dabao aur bolo...";
  bool listening = false;

  @override
  void initState() {
    super.initState();
    tts.setLanguage("hi-IN");
    tts.setSpeechRate(0.9);
  }

  Future<void> bolo(String msg) async {
    await tts.speak(msg);
    setState(() => text = msg);
  }

  Future<void> suno() async {
    bool avail = await stt.initialize();
    if (!avail) { bolo("Mic nahi mila"); return; }
    setState(() { listening = true; text = "Sun raha hu... Bolo"; });
    await bolo("Haan bolo, mai sun raha hu");
    await stt.listen(onResult: (r) {
      if (r.finalResult) {
        String cmd = r.recognizedWords.toLowerCase();
        setState(() { listening = false; text = "Tumne kaha: $cmd"; });
        jawab(cmd);
      }
    });
  }

  void jawab(String cmd) {
    if (cmd.contains("hello") || cmd.contains("hi") || cmd.contains("hey")) {
      bolo("Hello! Mai Sahin hu, tumhara dost. Kya haal hai?");
    } else if (cmd.contains("naam")) {
      bolo("Mera naam Sahin AI hai, Wasim ne mujhe banaya hai");
    } else if (cmd.contains("time") || cmd.contains("baja")) {
      bolo("Abhi time dekh kar batata hu, ${DateTime.now().hour} baj kar ${DateTime.now().minute} minute hue hai");
    } else if (cmd.contains("kaisa") || cmd.contains("kaise")) {
      bolo("Mai ekdum mast hu, tum batao");
    } else {
      bolo("Tumne kaha $cmd, bahut achha laga sun kar");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFF0A0A1A),
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(listening ? Icons.mic : Icons.account_circle, size: 120, color: Colors.amber),
                Text("SAHIN AI", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                Text("Hey Sahin Voice Assistant", style: TextStyle(color: Colors.grey)),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(15)),
                  child: Text(text, textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: suno,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, foregroundColor: Colors.black, minimumSize: Size(280, 60)),
                  child: Text(listening ? "SUN RAHA HU..." : "HEY SAHIN - BOLO", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                SizedBox(height: 10),
                Text("Mic permission Allow karna", style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
