import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
   
     return Scaffold(
      appBar: AppBar(
        title: Text("Text Field"),
      ),
      body: Container(
        child: TextField(
          //child:isObscure ? Icon(Icons.visiblity)
          //texteditingcontroller
          //scaffoldmessenger.of(context).showsnackbar(
          //)
          
          //inkwell / Gesture 
          style: const TextStyle(color: Colors.red,fontSize: 20),
          decoration: InputDecoration(
            //prefix 
            hintText: "abc@gmail.com",
            hintStyle: TextStyle(),

            enabledBorder: OutlineInputBorder(borderSide: BorderSide(color : Colors.amber)),
            disabledBorder: OutlineInputBorder(borderSide: BorderSide(color : const Color.fromARGB(255, 82, 199, 245))),
            focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.pink)),

            
            // prefixIcon: Icon(Icons.email_outlined, size: 36,color: const Color.fromARGB(255, 17, 16, 16),),
            // suffixIcon:Icon(Icons.remove_red_eye),
          ),  
        ),
      ),
    );}
    }

    //stack(push,pop)
    // return Scaffold(
    //   appBar: AppBar(
    //     title: Text("Text Field"),
    //   ),
    // child :ElevatedButton(
    //   onpressed(){
    //     var route = MaterialPageRoute(Builder:(name){
    //       return profile();
    //     });
    //     Navigator.push(context,route);
    //   }
    // );
