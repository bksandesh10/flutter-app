import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart'  as http;
import '../Mobile/Verification.dart';
import '../VerifyRouter.dart';




class Mobilesigntab extends StatefulWidget {
  const Mobilesigntab({super.key});

  @override
  State<Mobilesigntab> createState() => _MobilesigntabState();
}

class _MobilesigntabState extends State<Mobilesigntab> {
  final _signUpKey = GlobalKey<FormState>();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  String invalidMessage = "";



  Future<dynamic> handleSignUp({required Map<String, String> body}) async {
    try {

      Map<String, String> headers = {
        "Content-type": "application/json"
      };
      // if (token != null) {
      //   headers["Authorization"] = "Bearer $token";
      // }
      http.Response response;
      String method = "POST";
      String url = "http://127.0.0.1:8000/register/";
      if (method == "POST") {
        response = await http.post(
          Uri.parse(url),
          headers: headers,
          body: jsonEncode(body),
        );
      }
      else {
        throw Exception("Invalid HTTP Method");
      }

      print(response.statusCode);
      print(response.body);

      if (response.statusCode == 200) {
        Map<String, dynamic> data =jsonDecode(response.body);
        if (!mounted) return;
        // Navigator.pushReplacementNamed(context, "/verify");

        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.pushReplacementNamed(context, "/verify",arguments: emailController.text);
        });

        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => Verifyrouter(userEmail: emailController.text),
        //   ),
        // );


        print(data["message"]);
      }

      if (response.statusCode == 400) {
        Map<String, dynamic> data =jsonDecode(response.body);
        setState(() {

          invalidMessage = data["message"];
        });
        print("UI UPDATED");
        print(invalidMessage);

      }

    } catch (e) {
      return {
        "error": true,
        "message": e.toString(),
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;


  void handleClick(){
    Map<String, String> data = {
      "first_name" : firstNameController.text,
      "last_name" : lastNameController.text,
      "email" : emailController.text,
      "password" : passwordController.text,
      "username" : usernameController.text
    };

    handleSignUp(body: data);
  }

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Center(
            child: Container(
              margin: EdgeInsets.only(top: screenWidth * 0.03),
              child: Text(
                "Workspace",
                style: TextStyle(
                    fontFamily: "Poppins", fontSize: 25, color: Color(0xFF1f319d)),
              ),
            )),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.only(
                  left: screenWidth * 0.09, top: screenWidth * 0.07),
              child: Text(
                "Create a new account",
                style: TextStyle(fontFamily: "Poppins", fontSize: 17),
              ),
            ),
            SizedBox(height: 20),
            Container(
              margin: EdgeInsets.only(left: screenWidth * 0.09),
              child: Form(
                  key: _signUpKey,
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
                          controller: firstNameController,

                          decoration: InputDecoration(
                            hintText: "Enter your First Name",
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
                              return "Please enter your first name";
                            }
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
                          controller: lastNameController,
                          decoration: InputDecoration(
                            hintText: "Enter your last Name",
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
                              return "Please enter your last name";
                            }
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
                          controller: emailController,
                          decoration: InputDecoration(
                            hintText: "Enter your Email",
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
                            final emailRegex = RegExp(
                              r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$",
                            );

                            if (!emailRegex.hasMatch(value)) {
                              return "Enter a valid email address";
                            }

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
                          controller: usernameController,
                          decoration: InputDecoration(
                            hintText: "Enter your username",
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
                              return "Please enter your username";
                            }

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
                          controller: passwordController,
                          obscureText: true,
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
            SizedBox(height: 20),
            Container(
              margin: EdgeInsets.only(left: screenWidth * 0.1),
              child: Text(invalidMessage,style: TextStyle(
                  fontFamily: "Poppins",
                  color: Colors.red

              ),),
            ),
            Container(
              margin: EdgeInsets.only(left: screenWidth * 0.1, top: screenWidth * 0.1),
              child:  Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Container(
                  width: screenWidth * 0.8,
                  child: ElevatedButton(
                      onPressed: () {
                        handleClick();
                        if (_signUpKey.currentState!.validate()) {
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
                      child: Text("Signup",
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
                    Navigator.pushNamed(context, '/login');
                  },
                  child: Center(
                    child: Text("Click here to login",style: TextStyle(
                      fontFamily: "Poppins-Regular",

                    ),),
                  )
              ),
            )

          ],
        ),
      ),
    );
  }
}
