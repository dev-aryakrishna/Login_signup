import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Loginpage()
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          Icon(Icons.home),
          TextButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => Loginpage()),
              );
            },
            child: Text("Logout"),
          ),
        ],
      ),
    );
  }
}

class Loginpage extends StatefulWidget {
  @override
  State<Loginpage> createState() => _Loginpage();
}

class _Loginpage extends State<Loginpage> {\

bool isHidden = true;
  final _formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Login", style: TextStyle(color: Colors.white)),
        actions: [Icon(Icons.login)],
        backgroundColor: const Color.fromARGB(255, 26, 87, 218),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              Image.network("https://i.pinimg.com/1200x/65/dc/a6/65dca69f78972935caf61580e7c17bd9.jpg"),

              SizedBox(
                width: 300,
              //_______________email________________
              child:  TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  label: Text("Email"),
                  hint: Text("Enter your email"),
                  suffix: Icon(Icons.email),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                validator: (value) {
                  // VALIDATION FOR EMAIL

                  if (value == null || value.isEmpty) {
                    return "Please enter an email";
                  }
                  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                    return "Please enter an valid mail";
                  }
                  return null;
                },
              ),),
              SizedBox(height: 20,),

              //_______________Password________________
              SizedBox(
                width: 300,
             child:  TextFormField(
                obscureText: isHidden,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  
                  label: Text("Password"),
                  hint: Text("Enter Password"),
                  suffixIcon: IconButton(onPressed: (){
                    setState(() {
                      isHidden = !isHidden;
                    });
                  }, icon: Icon(isHidden)),
                  
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                validator: (value) {
                  // VALIDATION FOR PASSWORD
                  if (value == null || value.isEmpty) {
                    return "Please enter a password";
                  }
                  if (value.length < 6) {
                    return "Password must be at least 6 characters";
                  }
                  return null;
                },
              ),
              ),

              SizedBox(height: 20,),
              ElevatedButton(
                
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Processing Data"),
                      duration: Duration(seconds: 1),
                    ),
                  );
                  if (_formkey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  }
                },
                child: Text("  Login  ",style: TextStyle(color: const Color.fromARGB(255, 10, 120, 209)),),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => signup()),
                  );
                },
                child: Text(" Signup " , style: TextStyle(color: const Color.fromARGB(255, 10, 115, 201)),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class signup extends StatefulWidget {
  @override
  State<signup> createState() => signuppage();
}

class signuppage extends State<signup> {
  final _signkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        title: Text("SignUp", style: TextStyle(color: Colors.white)),

        backgroundColor: const Color.fromARGB(255, 26, 87, 218),
      ),

      body: SingleChildScrollView(
        child: Form(
          
          key: _signkey,
          child: Column(
            children: [
              Center(child: 
              Image.network("https://i.pinimg.com/736x/e5/8a/51/e58a5166cc42ccb26cd0c112ed59343b.jpg",height: 300,width: 300,),
              ),
              SizedBox(height: 20),
              SizedBox(width: 300,
              child: TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  label: Text("First Name"),
                  hint: Text("Enter your first name"),
                  suffix: Icon(Icons.person),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return " Please Enter Name";
                  }
                  if (!RegExp(r'^[a-zA-z]+$').hasMatch(value)) {
                    return "This field should contain letters";
                  }
                  return null;
                },
              ),),

              SizedBox(height: 20),
              SizedBox( width: 300,

              child :TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  label: Text("Last Name"),
                  hint: Text("Enter last name"),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              ),
              SizedBox(height: 20),

              SizedBox(width: 300,

              child: TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  label: Text("Phone No"),
                  hint: Text("Enter Your Phone number"),
                  suffix: Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                validator: (value) {
                  // VALIDATION FOR EMAIL

                  if (value == null || value.isEmpty) {
                    return "Please enter an email";
                  }
                  if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                    return "This field should contain numbers";
                  }

                  return null;
                },
              ),),

              SizedBox(height: 20),
               
               SizedBox(width: 300,
                child:  TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  label: Text("Email"),
                  hint: Text("Enter your email"),
                  suffix: Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                validator: (value) {
                  // VALIDATION FOR EMAIL

                  if (value == null || value.isEmpty) {
                    return "Please enter an email";
                  }
                  if (!value.contains("@")) {
                    return "Please enter an valid mail";
                  }
                  return null;
                },
              ),
               ),
              //_______________Password________________
              SizedBox(height: 20),
              SizedBox(width: 300,
         child:
              TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  label: Text("Password"),
                  hint: Text("Enter Password"),
                  suffix: Icon(Icons.password),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                validator: (value) {
                  // VALIDATION FOR PASSWORD
                  if (value == null || value.isEmpty) {
                    return "Please enter a password";
                  }
                  if (value.length < 6) {
                    return "Password must be at least 6 characters";
                  }
                  return null;
                },
              ),),
              SizedBox(height: 20,),
              ElevatedButton(
                onPressed: () {
                  if (_signkey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  }
                },
                child: Text("SignUp",style: TextStyle(color: const Color.fromARGB(255, 26, 134, 223)),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
