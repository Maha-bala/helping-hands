import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'Homepage.dart';
import 'Signup.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  late Future<Map<String,dynamic>> f1;



  final key = GlobalKey<FormState>();
  bool show = false;

  TextEditingController username=TextEditingController();
  TextEditingController password=TextEditingController();

  a() {
    setState(() {
      if (username.text.isNotEmpty &&
          password.text.isNotEmpty
      ) {
        show = true;
      } else {
        show = false;
      }
    });
  }

  List items=[];

  Map<String,dynamic> bodydata={};

  var isSuccess=false;

  Future<void> postlogin() async{
    try {
      var apiResponse = await http.post(
          Uri.parse("http://92.205.109.210:8132/user/login"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            // "_id": "686caad3dd65373e8c7047d6",
            "username": username.text,
            "password": password.text,

          })
      );

      username.clear();
      password.clear();


      if (apiResponse.statusCode==200) {

        bodydata=jsonDecode(apiResponse.body);
        if (bodydata["success"] ==true) {

          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(bodydata["message"])));
          print("Navigation successful");
          Navigator.push(context, MaterialPageRoute(builder: (context)=>MapBackgroundPage()));

        }
        else {
          throw Exception("Login failed");
        }
      }
      else
      {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid User")));
      }

    }
    catch(e){
      throw Exception(e);
    }
  }

  //Future<void> postlogin()async
  //{
  //Map<String,dynamic> data=
  // {
  //  "username" : username.text.trim(),
//  "password" : password.text.trim()
  //  };

  //Response response = await Dio().post("http://92.205.109.210:8132/api/user/login",data: data,
  //  options: Options(
  //    headers: {
//     "Content-Type":"application/json;charset=utf-8"
  //      }
  //  )
  //);
  //print("Response Data: ${response.data}");

//setState(() {

//  });
  //}




  //Future<void> login() async
  //{
//  Response response=await Dio().get("http://92.205.109.210:8132/api/user/login");
  // }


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
                    image: AssetImage("assets/orph.jpg"),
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
                      "Love Without Limits.",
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
                    onPressed: () {},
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
                    onPressed: ()
                    {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Register()));
                    },
                    child: Text("Sign Up", style: TextStyle(fontSize: 18)),
                  ),
                ],
              ),

              SizedBox(height: 25),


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
                    Text("Welcome back!",style: TextStyle(fontSize: 20),),
                    SizedBox(height: 18),
                    TextFormField(
                      controller: username,
                      validator: (input){
                        if(!RegExp(r"^[a-zA-Z]+(?: [a-zA-Z]+)*$").hasMatch(input!))
                        {
                          return"Enter Valid name";
                        }
                        return null;
                      },
                      onChanged: (i){
                        a();
                      },
                      keyboardType: TextInputType.name,
                      decoration: InputDecoration(
                        labelText: "Username",
                        prefixIcon: Icon(Icons.phone_android),
                        filled: true,
                        fillColor: Colors.grey[100],

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    TextFormField(
                      controller: password,
                      onChanged: (i) {
                        a();
                      },
                      validator: (input) {
                        if (!RegExp(
                          r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$',
                        ).hasMatch(input!)) {
                          return 'Password must be strong (8+ chars, uppercase, lowercase, digit, special char).';
                        }
                        return null;
                      },
                      keyboardType: TextInputType.name,
                      decoration: InputDecoration(
                        labelText: "Password",
                        prefixIcon: Icon(Icons.message),
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    SizedBox(height: 25),

                    // Register button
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
                      ),onPressed: () async {
                      if (key.currentState!.validate()) {
                        postlogin();
                      }
                    },

                      child: Text("Login",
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
