import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';
void main()=>runApp(MaterialApp(home:Sahin()));
class Sahin extends StatefulWidget{State<Sahin> createState()=>_S();}
class _S extends State<Sahin>{
FlutterTts tts=FlutterTts(); SpeechToText stt=SpeechToText();
TextEditingController c=TextEditingController();
String t='HEY SAHIN bolo...';
bool lis=false;
Map m={'python':'Python me: print(123)','termux':'Termux me: pkg install python','dark web':'Dark Web Tor se khulta hai, scam bahut hai bach ke raho','india capital':'New Delhi','tor':'Tor identity chhupata hai'};
suno() async{await stt.initialize(); setState(()=>lis=true); await stt.listen(onResult:(x){if(x.finalResult){setState(()=>lis=false); jawab(x.recognizedWords);}});}
Widget build(BuildContext context){return Scaffold(backgroundColor:Color(0xFF0A0A1A),body:Padding(padding:EdgeInsets.all(20),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Container(width:130,height:130,decoration:BoxDecoration(shape:BoxShape.circle,color:lis?Colors.green:Colors.blue,boxShadow:[BoxShadow(color:Colors.blue,blurRadius:30)]),child:Icon(lis?Icons.mic:Icons.account_circle,size:70,color:Colors.white)),SizedBox(height:20),Text('SAHIN AI',style:TextStyle(color:Colors.white,fontSize:30,fontWeight:FontWeight.bold)),SizedBox(height:15),Container(padding:EdgeInsets.all(15),decoration:BoxDecoration(color:Colors.white10,borderRadius:BorderRadius.circular(15)),child:Text(t,style:TextStyle(color:Colors.white))),SizedBox(height:15),TextField(controller:c,style:TextStyle(color:Colors.white),decoration:InputDecoration(hintText:'Pucho... python ya dark web',hintStyle:TextStyle(color:Colors.grey),filled:true,fillColor:Colors.white10)),SizedBox(height:10),ElevatedButton(onPressed:()=>jawab(c.text),child:Text('SEARCH')),ElevatedButton(onPressed:suno,child:Text('HEY SAHIN - BOLO'))])));}}
}
