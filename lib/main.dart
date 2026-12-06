import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';

void main() => runApp(SahinApp());

class SahinApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SahinHome(),
      theme: ThemeData.dark(),
    );
  }
}

class SahinHome extends StatefulWidget {
  @override
  _SahinHomeState createState() => _SahinHomeState();
}

class _SahinHomeState extends State<SahinHome> {
  FlutterTts tts = FlutterTts();
  SpeechToText stt = SpeechToText();
  String status = "MIC dabao aur bolo Hey Sahin";
  String jawab = "";

  void bolo(String text) async {
    setState(() { jawab = "Sahin: $text"; });
    await tts.setLanguage("hi-IN");
    await tts.speak(text);
  }

  void suno() async {
    bool available = await stt.initialize();
    if (available) {
      setState(() { status = "Sun raha hu... Bolo"; });
      stt.listen(onResult: (result) {
        setState(() { status = "Tumne bola: ${result.recognizedWords}"; });
        String t = result.recognizedWords.toLowerCase();
        if (t.contains("kaise ho")) {
          bolo("Mai badhiya hu, tum batao kya chahiye?");
        } else if (t.contains("kaun ho")) {
          bolo("Mai Sahin hu, tumhara dost, jo haan me haan nahi milata, pehle samajh kar bolta hai");
        } else {
          bolo("Samajh gaya, tumne kaha ${result.recognizedWords}");
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0A1A),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.account_circle, size: 120, color: Colors.amber),
            Text("SAHIN AI", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            Text("Hey Sahin Voice Assistant", style: TextStyle(color: Colors.grey)),
            SizedBox(height: 20),
            Text(status, style: TextStyle(color: Colors.grey)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: suno,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, foregroundColor: Colors.black, minimumSize: Size(280, 60)),
              child: Text("🎤 HEY SAHIN - BOLO", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 20),
            Text(jawab, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
