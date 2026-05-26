import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class HomePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Home"),actions: [Icon(Icons.home)],),);
  }
}

class Loginpage extends StatefulWidget{
  @override
  State<Loginpage>createState()=>_Loginpage();
 }

 class _Loginpage extends State<Loginpage>{
  final _formkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(title: Text("Login"),
    actions: [
      Icon(Icons.login)
      ],
      ),
    body:SingleChildScrollView(
      child: Form(
        key: _formkey,
        child:  Column(
          children: [

  //_______________email________________
            TextFormField(
              decoration: InputDecoration(
                label: Text("Email"),
                hint: Text("Enter your email"),
                prefix: Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                ),
          ),

     //__________validation_______________
          validator: (value) {
            
            if(value == null || value.isEmpty){
              return "Please enter an email";
            }
            if(!value.contains("@")){
              return "Please enter an valid mail";
            }
            return null;
          },
              
            ),



//_______________Password________________

            SizedBox(height: 20),

            TextFormField(
              decoration:InputDecoration(
                label: Text("Password"),
                hint:Text("Enter Password"),
                prefix: Icon(Icons.password),
                border:OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
              validator: (value){
               if(value == null || value.isEmpty){
              return "Please enter a password";
            }
            if(value.length<6){
              return "Password must be at least 6 characters";
            }
            return null;
              }
            )
          ],
        ))
    )
    
    );
  }
 }

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      );
    }
}
