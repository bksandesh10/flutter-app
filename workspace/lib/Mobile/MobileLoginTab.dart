import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Mobilelogintab extends StatefulWidget {
  const Mobilelogintab({super.key});

  @override
  State<Mobilelogintab> createState() => _MobilelogintabState();
}

class _MobilelogintabState extends State<Mobilelogintab> {

  final _loginUpKey = GlobalKey<FormState>();
  String access_token = "";
  String referesh_token = "";
  String adminName = "";
  String sessionId= "";
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String serverMessage = "";

  Future<dynamic> handleLogin({ required Map<String , String> body}) async{
      try{
        Map<String, String> headers = {
          "Content-type" : "application/json"
        };

        http.Response response;
        String url = "http://127.0.0.1:8000/login/";
        String method = "POST";

        if (method == "POST"){
          response = await http.post(
            Uri.parse(url),
            headers: headers,
            body: jsonEncode(body)
          );
        }else {
          throw Exception("invalid method");
        }
        if(response.statusCode == 200){
          Map<String, dynamic> data = jsonDecode(response.body);
          setState(() {
            serverMessage = data["message"];
            access_token = data["access"];
            referesh_token = data["refresh"];
            adminName = data["user"]["username"];
            sessionId = data["user"]["sessionId"];
          });

          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.pushReplacementNamed(context, "/dashboard",arguments: {
              "access_token" : access_token,
              "username" : adminName,
              "sessionId" : sessionId
            },);
          });

          print(serverMessage);

        }

        if(response.statusCode == 400){
          Map<String, dynamic> data = jsonDecode(response.body);
          setState(() {
            serverMessage = data["message"];
          });
          print(serverMessage);

        }

      } catch (e) {
        return {
          "error": true,
          "message": e.toString(),
        };
      }
  }

  void handleClick(){
    Map<String, String> body = {
      "username" : usernameController.text,
      "password" : passwordController.text
    };

    handleLogin(body: body);
  }


  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title:Center(
          child:  Text("Workspace",style: TextStyle(
            fontFamily: "Poppins",
            color: Color(0xFF1f319d)
          ),),
        ),
        backgroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(
                left: screenWidth * 0.09, top: screenWidth * 0.07),
            child: Text(
              "Login to your account",
              style: TextStyle(fontFamily: "Poppins", fontSize: 17),
            ),
          ),
          SizedBox(height: 20),
          Container(
            margin: EdgeInsets.only(left: screenWidth * 0.09),
            child: Form(
                key: _loginUpKey,
                child: Column(
                  children: [

                    Container(
                      width: screenWidth * 0.8,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextFormField(
                        controller: usernameController,
                        decoration: InputDecoration(
                          hintText: "Enter your Email or username",
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide
                                .none, // important for clean shadow look
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your Email";
                          }
                          // if (!value.contains("@")) {
                          //   return "Enter a valid email";
                          // }
                          // final emailRegex = RegExp(
                          //   r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$",
                          // );
                          //
                          // if (!emailRegex.hasMatch(value)) {
                          //   return "Enter a valid email address";
                          // }

                          return null;
                        },
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      width: screenWidth * 0.8,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextFormField(
                        obscureText: true,
                        controller: passwordController,
                        decoration: InputDecoration(
                          hintText: "Enter your Password",
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide
                                .none, // important for clean shadow look
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter new Password ";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return null;
                        },
                      ),
                    ),

                  ],
                )),
          ),
          SizedBox(height: 10,),
          Container(
              child: Center(
                child: Text(serverMessage, style: TextStyle(
                    fontFamily: "Poppins"
                ),),
              )
          ),
          SizedBox(height: 20),

          Container(
            margin: EdgeInsets.only(left: screenWidth * 0.1, top: screenWidth * 0.2),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Container(
                width: screenWidth * 0.8,
                child: ElevatedButton(
                    onPressed: () {
                      handleClick();
                      if (_loginUpKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Processing data')));
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF1f319d),
                      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),

                      ),
                    ),

                    child: Text("Login",
                      style: TextStyle(
                          fontFamily: "Poppins",
                          color: Colors.white
                      ),)),
              ),
            ),
          ),

          Container(

            child: GestureDetector(
                onTap: (){
                  Navigator.pushNamed(context, '/');
                },
                child: Center(
                  child: Text("Create New Account",style: TextStyle(
                    fontFamily: "Poppins-Regular",

                  ),),
                )
            ),
          ),

        ],
      ),
    );
  }
}
