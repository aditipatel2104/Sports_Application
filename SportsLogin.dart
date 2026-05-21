import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sports_management/Resources/urlResources.dart';
import 'package:sports_management/SportsHome.dart';
import 'package:http/http.dart' as http;

class SportsLogin extends StatefulWidget {
  const SportsLogin({super.key});

  @override
  State<SportsLogin> createState() => _SportsLoginState();
}

class _SportsLoginState extends State<SportsLogin> {
  var formkey = GlobalKey<FormState>();
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1C1B2F),
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(height: 100),
              Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage("assets/images/girlvolley.jpg"),
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.70,
              decoration: BoxDecoration(
                color: Color(0xFF2C2B3F),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(24.0),
                child: SingleChildScrollView(
                  child: Form(
                    key: formkey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 20),
                        Text(
                          "Log In",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28.0,
                            fontWeight: FontWeight.bold,
                            fontFamily: "SourceSans",
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Log in now to begin an amazing journey",
                          style: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 16.0,
                          ),
                        ),
                        SizedBox(height: 30),
                        TextFormField(
                          controller: username,
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: "User Name",
                            labelStyle: TextStyle(color: Colors.grey),
                            filled: true,
                            fillColor: Color(0xFF1A1928),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          validator: (val) {
                            if (val!.isEmpty) {
                              return "Please Enter Usrname";
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          controller: password,
                          obscureText: true,
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: "Password",
                            labelStyle: TextStyle(color: Colors.grey),
                            suffixIcon: Icon(
                              Icons.visibility_off,
                              color: Colors.grey,
                            ),
                            filled: true,
                            fillColor: Color(0xFF1A1928),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          validator: (val) {
                            if (val!.isEmpty) {
                              return "Please Enter Password";
                            }
                            return null;
                          },
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: Text(
                              "Forgot Password?",
                              style: TextStyle(
                                color: Color(0xFFC4626A),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFA94442),
                            minimumSize: Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () async{
                            if (formkey.currentState!.validate()) {
                              var nm = username.text.toString();
                              var pass = password.text.toString();
                              // print("==========================================================================================btn click");
                              // print("============================================================btn click" + nm.toString());
                              // print("============================================================btn click" + pass.toString());


                              Uri url = Uri.parse(urlResources.login);
                              var param = {"UserName":nm.toString(),"UserPass":pass.toString()};
                              var res = await http.post(url,body:param );
                             if(res.statusCode==200)
                               {
                                 var json = jsonDecode(res.body.toString());
                                if(json["status"]=="Success")
                                  {

                                    // print(json["data"]["p_id"]);
                                    // print(json["data"]["p_code"]);
                                    // print(json["data"]["p_name"]);
                                    SharedPreferences pref = await SharedPreferences.getInstance();
                                    pref.setString("playerid", json["data"]["p_id"].toString());
                                    pref.setString("playercode", json["data"]["p_code"].toString());
                                    pref.setString("playername", json["data"]["p_name"].toString());
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("Success: " + json["message"].toString()),
                                        backgroundColor: Colors.green,
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => SportsHome(),
                                      ),
                                    );
                                  }
                                else
                                  {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("Fail: " + json["message"].toString()),
                                        backgroundColor: Colors.green,
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  }

                               }
                              else
                                {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("API is not working"),
                                      backgroundColor: Colors.green,
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                }

                            }
                          },
                          child: Text(
                            "Log In",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20.0,
                            ),
                          ),
                        ),
                        SizedBox(height: 128),
                        Center(
                          child: Text.rich(
                            TextSpan(
                              text: "Haven't any account?",
                              style: TextStyle(color: Colors.grey.shade500),
                              children: [
                                TextSpan(
                                  text: "Register",
                                  style: TextStyle(
                                    color: Color(0xFFC4626A),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
