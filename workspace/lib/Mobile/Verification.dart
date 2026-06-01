import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class Verification extends StatefulWidget {
  const Verification({super.key});


  @override
  State<Verification> createState() => _VerificationState();
}

class _VerificationState extends State<Verification> {
  String userEmail = "";
  final _otpKey = GlobalKey<FormState>();
  String email = "";
  String serverResponse = "";
  final TextEditingController otpController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)?.settings.arguments;

    if (args != null) {
      userEmail = args as String;
      saveData(userEmail); // save immediately
    }
    print(userEmail);

  }

  Future<void> saveData(String emailValue) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("email", emailValue);

    await loadData();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      email = prefs.getString("email") ?? "No email";
    });

    print("Loaded email: $email");
  }


  Future<dynamic> handleSendOtp({ required Map<String, String> body}) async{
    try{
      Map<String , String> headers = {
        "Content-type" : "application/json"
      };

      http.Response response;

      String method = "POST";
      String url = "http://127.0.0.1:8000/verify/";
      if (method == "POST"){
        response = await http.post(
          Uri.parse(url),
        headers: headers,
            body: jsonEncode(body)
        );
      }
      else {
        throw Exception("Invalid HTTP Method");
      }

      if (response.statusCode == 200){
        Map<String , dynamic> data = jsonDecode(response.body);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.pushReplacementNamed(context, '/login', arguments: serverResponse);
        });
        print(data["message"]);
      }
      
      if(response.statusCode == 400){
        Map<String , dynamic> data = jsonDecode(response.body);
        setState(() {
          serverResponse = data["message"] ?? "";
        });
        print(data["message"]);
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
        "token" : otpController.text,
        "email" : email
      };
      handleSendOtp(body: data);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: screenWidth * 0.1),
            child: Center(
              child: Text("Verify your Account",style: TextStyle(
                color: Color(0xFF1f319d),
                fontFamily: "Poppins",
                fontSize: 23,
              ),),
            ),
          ),
          Container(
            // margin: EdgeInsets.symmetric(vertical: screenWidth * 0.1),
            child: Center(
              child: Text("Check your email to verify code $email",style: TextStyle(
                fontFamily: "Poppins-Regular",
              ),),
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 40),
            child: Form(
                key: _otpKey,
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
                        controller: otpController,
                        decoration: InputDecoration(
                          hintText: "Enter your otp",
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
                            return "Please enter your otp";
                          }

                          return null;
                        },
                      ),
                    ),

                  ],
                )),
          ),
          Container(
            margin: EdgeInsets.only( top: screenWidth * 0.05),
            child:  Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Container(
                width: screenWidth * 0.8,
                child: ElevatedButton(
                    onPressed: () {
                      handleClick();
                      if (_otpKey.currentState!.validate()) {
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
                    child: Text("Send",
                      style: TextStyle(
                          fontFamily: "Poppins",
                          color: Colors.white
                      ),)),
              ),
            ),
          ),
          SizedBox(height: 10,),
          Container(
            child: Text(serverResponse, style: TextStyle(
              fontFamily: "Poppins"
            ),),
          )
        ],
      ),
    );
  }
}
