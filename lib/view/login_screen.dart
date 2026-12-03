import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Colors.deepPurple,
      body: Container(
        
        
        decoration: BoxDecoration(
          
          gradient: RadialGradient(
            center: Alignment.topRight,
            colors: 
          [Colors.black,Colors.purple.withValues(alpha: 1),Colors.white])
        ),

        child: Column(
          children: [
            Container(
               height: 150,
            ),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.task_alt_rounded),
                Text("DSTP-TODO" , style: TextStyle(color: const Color.fromARGB(255, 17, 17, 17),fontSize: 23),)
              ],
            )
          ],
        ),
      ),
    );
  }}

// import 'package:flutter/material.dart';

// class field extends StatefulWidget {
//   const field({super.key});

//   @override
//   State<field> createState() => _fieldState();
// }

// class _fieldState extends State<field> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Text Field"),
//       ),
//       body: Container(
//         child: TextField(
//           style: const TextStyle(color: Colors.red,fontSize: 20),
//           decoration: InputDecoration(
//             //prefix 
//             prefixIcon: Icon(Icons.email_outlined, size: 36,color: const Color.fromARGB(255, 17, 16, 16),),
//             suffixIcon:Icon(Icons.remove_red_eye) ;
//           ),
//         ),
//       ),
//     );
//   }
// }