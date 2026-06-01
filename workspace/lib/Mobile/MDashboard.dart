import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Mgroup.dart';
import 'Overview.dart';
import 'package:http/http.dart' as http;

class Mdashboard extends StatefulWidget {
  const Mdashboard({super.key});

  @override
  State<Mdashboard> createState() => _MdashboardState();
}

class _MdashboardState extends State<Mdashboard> {
  String adminName = "";
  String token = "";
  String sessionId = "";
  String pageStatus = "overview";
  String dashboardMessage = "";


  @override
  void initState() {
    super.initState();
    initialize();
  }

  Future<void> initialize() async {
    await loadData();
    await handleDashboard();
  }


  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)?.settings.arguments as Map?;


    if (args != null) {
      saveData(
        args["username"],
        args["access_token"],
        args["sessionId"],
      );
    }


  }



  Future<void> saveData(
      String username, String tokenValue, String usersessionId) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("admin", username);
    await prefs.setString("token", tokenValue);
    await prefs.setString("sessionId", usersessionId);


  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      adminName = prefs.getString("admin") ?? "No admin";
      token = prefs.getString("token") ?? "No token";
      sessionId = prefs.getString("sessionId") ?? "No sessionId";
    });

    print("Loaded admin: $adminName");
    print("Loaded token: $token");
    print("Loaded sessionId: $sessionId");
  }

  Future<dynamic> handleDashboard() async {
    String rawToken = token..replaceAll(" ", "");
        // .replaceAll("\n", "")
        // .trim();
    print("rawToken $token");
    try{
      String url = "http://127.0.0.1:8000/dashboard/";
      http.Response response;
      String method = "GET";
      Map<String, String> headers = {
        // "Authorization": "Bearer $token",
        "Content-Type": "application/json", // Good practice
      };


      if (rawToken != null) {
        headers["Authorization"] = "Bearer $rawToken";
        print("no issues");
      }else{
        print("null token");
      }

      if (method == "GET"){
        response = await http.get(Uri.parse(url),headers: headers);
      } else {
        throw Exception("Invalid HTTP Method");
      }

      if ( response.statusCode == 200){
        Map<String , dynamic> data = jsonDecode(response.body);
        setState(() {
          dashboardMessage = data["message"];
        });
print("username :  $dashboardMessage");
      } else {
        throw Exception("Invalid HTTP Method");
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
    double Width = MediaQuery.of(context).size.width;

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.menu),
              Text(
                "Workspace",
                style: TextStyle(
                  color: Color(0xFF1f319d),
                  fontFamily: "Poppins",
                ),
              ),
              Icon(Icons.search)
            ],
          ),
          elevation: 8.0, // Size of the shadow
          // shadowColor: Colors.grey, // Color of the shadow
          // scrolledUnderElevation: 5.0,

          bottom: PreferredSize(
            preferredSize: Size.fromHeight(1),
            child: Container(
              color: Colors.grey,
              height: 1,
            ),
          ),
        ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child:Row(

                  children: [
                    Text("Welcome!" ,style: TextStyle(fontFamily: "Poppins", fontSize: 30, color: Color(0xFF1f319d)),),
                    SizedBox(width: 8,),
                    Text(dashboardMessage ,style: TextStyle(fontFamily: "Poppins", fontSize: 30),)
                  ],
                )),
              SizedBox(height: 2,),
              Center(
                child: Container(
                  margin: EdgeInsets.only(top: 10),
                  width: 350,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Color(0xFF1f319d),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              pageStatus = "overview";
                            });
                          },
                          child: Text(
                            "Overview",
                            style: TextStyle(
                                color: Colors.white, fontFamily: "Poppins"),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 10, right: 15),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              pageStatus = "group";
                            });
                          },
                          child: Text(
                            "Group",
                            style: TextStyle(
                                color: Colors.black, fontFamily: "Poppins"),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 10, right: 10),
                        child: Text(
                          "Friends",
                          style: TextStyle(
                            color: Colors.black,
                            fontFamily: "Poppins",
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 10, right: 10),
                        child: Text(
                          "Profile",
                          style: TextStyle(
                            color: Colors.black,
                            fontFamily: "Poppins",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10,),
              Expanded(
                  child: pageStatus == "overview"
                      ? Overview()
                      : pageStatus == "group"
                          ? Mgroup()
                          : Text("No page"))
            ],
          ));
  }
}
