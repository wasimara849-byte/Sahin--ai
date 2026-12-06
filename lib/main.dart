import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';
void main()=>runApp(MaterialApp(debugShowCheckedModeBanner:false,home:Sahin()));
class Sahin extends StatefulWidget{State<Sahin> createState()=>_S();}
class _S extends State<Sahin>{
FlutterTts tts=FlutterTts(); SpeechToText stt=SpeechToText();
TextEditingController c=TextEditingController();
String t='HEY SAHIN bolo...';
bool lis=false;
Map m={'python':'Python me: print(123)','termux':'Termux me: pkg install python','dark web':'Dark Web Tor se khulta hai, scam bahut hai bach ke raho','india capital':'New Delhi','tor':'Tor identity chhupata hai'};
jawab(String r) async{String cmd=r.toLowerCase(); String ans=''; m.forEach((k,v){if(cmd.contains(k)) ans=v;}); if(ans=='') ans='Tumne pucha '+r; setState(()=>t=ans); await tts.speak(ans); c.clear();}
suno() async{await stt.initialize(); setState(()=>lis=true); await stt.listen(onResult:(x){if(x.finalResult){setState(()=>lis=false); jawab(x.recognizedWords);}});}
Widget build(BuildContext context){return Scaffold(backgroundColor:Colors.black,body:Padding(padding:EdgeInsets.all(20),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Container(width:130,height:130,decoration:BoxDecoration(shape:BoxShape.circle,color:Colors.black,border:Border.all(color:Colors.white,width:3),boxShadow:[BoxShadow(color:Colors.white38,blurRadius:20)]),child:Icon(lis?Icons.mic:Icons.chat_bubble,size:65,color:Colors.white)),SizedBox(height:20),Text('SAHIN AI',style:TextStyle(color:Colors.white,fontSize:30,fontWeight:FontWeight.bold)),SizedBox(height:15),Container(padding:EdgeInsets.all(15),decoration:BoxDecoration(color:Colors.white10,borderRadius:BorderRadius.circular(15),border:Border.all(color:Colors.white24)),child:Text(t,style:TextStyle(color:Colors.white))),SizedBox(height:15),TextField(controller:c,style:TextStyle(color:Colors.white),decoration:InputDecoration(hintText:'Pucho... python ya dark web',hintStyle:TextStyle(color:Colors.grey),filled:true,fillColor:Colors.white10)),SizedBox(height:10),ElevatedButton(onPressed:()=>jawab(c.text),style:ElevatedButton.styleFrom(backgroundColor:Colors.white,foregroundColor:Colors.black,minimumSize:Size(280,50)),child:Text('SEARCH')),SizedBox(height:10),ElevatedButton(onPressed:suno,style:ElevatedButton.styleFrom(backgroundColor:Colors.white,foregroundColor:Colors.black,minimumSize:Size(280,55)),child:Text(lis?'SUN RAHI HU...':'HEY SAHIN - BOLO'))])));}}
}
