import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
void main(){runApp(MaterialApp(debugShowCheckedModeBanner:false,home:Login()));}
class Login extends StatefulWidget{State<Login> createState()=>_L();}
class _L extends State<Login>{
TextEditingController n=TextEditingController(),k=TextEditingController(),info=TextEditingController();
void initState(){super.initState();load();}
void load() async {var p=await SharedPreferences.getInstance();n.text=p.getString('name')??'';k.text=p.getString('key')??'';info.text=p.getString('info')??'';}
void save() async {
if(n.text.isEmpty||k.text.isEmpty){ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Naam aur Key dono dalo')));return;}
var p=await SharedPreferences.getInstance();
await p.setString('name',n.text);await p.setString('key',k.text);await p.setString('info',info.text);
Navigator.pushReplacement(context,MaterialPageRoute(builder:(c)=>Chat(name:n.text,key:k.text,info:info.text)));
}
Widget f(TextEditingController c,String h,bool obs){return TextField(controller:c,obscureText:obs,style:TextStyle(color:Colors.white),maxLines:obs?1:3,decoration:InputDecoration(hintText:h,hintStyle:TextStyle(color:Colors.white54),enabledBorder:OutlineInputBorder(borderSide:BorderSide(color:Colors.white),borderRadius:BorderRadius.circular(15)),focusedBorder:OutlineInputBorder(borderSide:BorderSide(color:Colors.white),borderRadius:BorderRadius.circular(15))));}
Widget build(BuildContext c){return Scaffold(backgroundColor:Colors.black,body:SingleChildScrollView(padding:EdgeInsets.all(20),child:Column(children:[SizedBox(height:50),Text('SAHIN',style:TextStyle(color:Colors.white,fontSize:45,fontWeight:FontWeight.bold)),Text('AI - Google Search Wala',style:TextStyle(color:Colors.white54)),SizedBox(height:30),f(n,'Tumhara Naam',false),SizedBox(height:15),f(k,'Tumhari Gemini API Key',true),SizedBox(height:15),f(info,'Tumhari Information',false),SizedBox(height:20),SizedBox(width:double.infinity,child:ElevatedButton(style:ElevatedButton.styleFrom(backgroundColor:Colors.white,padding:EdgeInsets.all(15)),onPressed:save,child:Text('SAHIN AI START KARO',style:TextStyle(color:Colors.black,fontWeight:FontWeight.bold))))])));}
}
class Chat extends StatefulWidget{final String name,key,info;Chat({required this.name,required this.key,required this.info});State<Chat> createState()=>_C();}
class _C extends State<Chat>{
List<Map<String,String>> m=[];TextEditingController t=TextEditingController();bool load=false;
Future<String> ask(String q) async {
String sys='Tumhara naam SAHIN hai, Sahin AI. Tum Gemini nahi ho, tum Sahin AI ho. User ka naam '+widget.name+' hai. Uski information: '+widget.info+'. Is info ko yaad rakho. Har sawal ka jawab dene se pehle Google par search karo aur latest sahi jankari do. Hindi/Hinglish me dosti wale style me jawab do. Hamesha apne aap ko SAHIN bolo.';
try{
var url=Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key='+widget.key);
var body={'contents':[{'parts':[{'text':sys+'\nUser ka sawal: '+q}]}],'tools':[{'google_search':{}}]};
var r=await http.post(url,headers:{'Content-Type':'application/json'},body:json.encode(body)).timeout(Duration(seconds:25));
if(r.statusCode==200){var d=json.decode(r.body);return d['candidates'][0]['content']['parts'][0]['text'].toString();}
else{return 'Sahin ko dikkat aayi: '+r.statusCode.toString()+' - Key check karo.';}
}catch(e){return 'Internet ya Key me dikkat hai.';}
}
void s() async {if(t.text.trim().isEmpty)return;String q=t.text;t.clear();setState((){m.add({'r':'u','t':q});load=true;});String a=await ask(q);setState((){load=false;m.add({'r':'a','t':a});});}
void logout() async {var p=await SharedPreferences.getInstance();await p.clear();Navigator.pushReplacement(context,MaterialPageRoute(builder:(c)=>Login()));}
Widget build(BuildContext c){return Scaffold(backgroundColor:Colors.black,appBar:AppBar(backgroundColor:Colors.black,title:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('SAHIN AI',style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold)),Text('Hi '+widget.name+' - Google Search ON',style:TextStyle(color:Colors.white54,fontSize:12))]),actions:[IconButton(icon:Icon(Icons.logout,color:Colors.white),onPressed:logout)]),body:Column(children:[Expanded(child:ListView.builder(itemCount:m.length,itemBuilder:(c,i){bool u=m[i]['r']=='u';return Align(alignment:u?Alignment.centerRight:Alignment.centerLeft,child:Container(margin:EdgeInsets.all(8),padding:EdgeInsets.all(12),decoration:BoxDecoration(color:u?Colors.white:Colors.white10,borderRadius:BorderRadius.circular(15),border:Border.all(color:Colors.white,width:1)),child:Text(m[i]['t'].toString(),style:TextStyle(color:u?Colors.black:Colors.white))));})),if(load)Padding(padding:EdgeInsets.all(8),child:Text('Sahin Google pe search kar raha hai...',style:TextStyle(color:Colors.white54))),Container(padding:EdgeInsets.all(10),child:Row(children:[Expanded(child:TextField(controller:t,style:TextStyle(color:Colors.white),decoration:InputDecoration(hintText:'Sahin se kuch bhi pucho...',hintStyle:TextStyle(color:Colors.white54),enabledBorder:OutlineInputBorder(borderSide:BorderSide(color:Colors.white),borderRadius:BorderRadius.circular(25)),focusedBorder:OutlineInputBorder(borderSide:BorderSide(color:Colors.white),borderRadius:BorderRadius.circular(25))))),SizedBox(width:8),CircleAvatar(backgroundColor:Colors.white,child:IconButton(icon:Icon(Icons.send,color:Colors.black),onPressed:s))]))]));}
}
