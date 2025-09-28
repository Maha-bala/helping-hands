import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;

import 'Homepage.dart';
import 'Login.dart';



class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {



  // Future<dynamic> Signup() async
  // {
  //   Map<String,dynamic> data =
  //       {
  //         "username" : name.text.trim(),
  //         "password" : Password.text.trim(),
  //         "mobileNo" : MobileNo.text.trim()
  //       };
  //
  //    Response response =await Dio().post("http://92.205.109.210:8132/api/user/signup/}",data: data,
  //    options: Options(
  //      headers: {
  //         "Content-Type" : "application/json; charset=utf-8"
  //      }
  //    )
  //    );
  //
  //    setState(() {
  //
  //    });
  //
  // }

  Map<String,dynamic> bodydata={};


  Future<dynamic> SIGNUP() async{
    var res = await http.post(Uri.parse("http://92.205.109.210:8132/user/signup"),
        headers: {
          'Content-Type' : 'application/json; charset=utf-8'
        },
        body: jsonEncode({
          "username" : name.text.trim(),
          "password" : Password.text.trim(),
          "mobileNo" : MobileNo.text.trim()
        })
    );
    bodydata=jsonDecode(res.body);
    name.clear();
    Password.clear();
    MobileNo.clear();

    if(res.statusCode==200||res.statusCode==201){
      print(bodydata["message"]);
      setState(() {

      });
    }
    else
    {
      print("Failed to add data");
      throw Exception("Failed to Add");
    }
  }




  final key = GlobalKey<FormState>();

  bool show = false;

  TextEditingController name = TextEditingController();
  TextEditingController Password = TextEditingController();
  TextEditingController MobileNo = TextEditingController();

  a() {
    setState(() {
      if (name.text.isNotEmpty &&
          Password.text.isNotEmpty &&
          MobileNo.text.isNotEmpty) {
        show = true;
      } else {
        show = false;
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Form(
          key: key,
          child: Column(
            children: [
              Container(
                height: MediaQuery.of(context).size.height/2.5,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/orph2.jpg"),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Helping Hands",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Together, We Make a Family.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      foregroundColor: Colors.black,
                      elevation: 4,
                      shadowColor: Colors.grey.shade500,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding:
                      EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    ),
                    onPressed: ()
                    {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));
                    },
                    child: Text("Login", style: TextStyle(fontSize: 18)),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[700],
                      foregroundColor: Colors.white,
                      elevation: 6,
                      shadowColor: Colors.black45,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding:
                      EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    ),
                    onPressed: () {},
                    child: Text("Sign Up", style: TextStyle(fontSize: 18)),
                  ),
                ],
              ),

              SizedBox(height: 25),

              // Grey shaded form card
              Container(
                height: MediaQuery.of(context).size.height/2,
                width: MediaQuery.of(context).size.width/1,
                margin: EdgeInsets.symmetric(horizontal: 16),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade400,
                      blurRadius: 8,
                      offset: Offset(3, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    TextFormField(
                      controller: name,
                      onChanged: (i){
                        a();
                      },
                      decoration: InputDecoration(
                        labelText: "User Name",
                        prefixIcon: Icon(Icons.people),
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (input){
                        if(!RegExp(r"^[a-zA-Z]+(?: [a-zA-Z]+)*$").hasMatch(input!))
                        {
                          return"Enter Valid name";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 18),
                    TextFormField(
                      controller: Password,
                      onChanged: (i) {
                        a();
                      },
                      decoration: InputDecoration(
                        labelText: "Password",
                        prefixIcon: Icon(Icons.password),
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      obscureText: true,
                      validator: (input) {
                        if (!RegExp(
                          r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#$&*~]).{8,}$',
                        ).hasMatch(input!)) {
                          return 'Password must be strong (8+ chars, uppercase, lowercase, digit, special char).';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 25),
                    TextFormField (
                      controller: MobileNo,
                      onChanged: (i) {
                        a();
                      },
                      decoration: InputDecoration(
                        labelText: "Mobile Number",
                        prefixIcon: Icon(Icons.password),
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      obscureText: true,
                      validator: (input) {
                        if (input == null || input.isEmpty) {
                          return "Enter Mobile Number";
                        }
                        if (!RegExp(r'^(?:\+91[\-\s]?|91[\-\s]?)?[6-9]\d{9}$').hasMatch(input)) {
                          return "Enter valid 10-digit Mobile Number";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 25),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[700],
                        foregroundColor: Colors.white,
                        elevation: 8,
                        shadowColor: Colors.grey.shade600,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: EdgeInsets.symmetric(
                            horizontal: 40, vertical: 14),
                      ),
                      onPressed: ()  {
                        SIGNUP();
                        if(key.currentState!.validate()){
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Registered")));
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>MapBackgroundPage()));
                        }
                      },
                      child: Text("Register",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


