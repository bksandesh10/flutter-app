import 'package:flutter/material.dart';


class Overview extends StatefulWidget {
  const Overview({super.key});

  @override
  State<Overview> createState() => _OverviewState();
}

class _OverviewState extends State<Overview> {

  @override
  Widget build(BuildContext context) {
    int crossAxisCount = MediaQuery.of(context).size.width > 600 ? 4 : 2;
    return Scaffold(
      body: Column(
        children: [
         Expanded(child:  GridView.count(crossAxisCount: crossAxisCount,
           children: [
             Padding(padding: EdgeInsets.all(8.0),
               child: Container(
                 height: 50,
                 width: 50,
                 decoration: BoxDecoration(
                     color: Colors.deepPurple,
                   borderRadius: BorderRadius.circular(12)
                 ),
                 child: Text("groups"),
               ),
             ),
             Padding(padding: EdgeInsets.all(8.0),
               child: Container(
                 height: 50,
                 width: 50,
                 decoration: BoxDecoration(
                     color: Colors.deepPurple,
                     borderRadius: BorderRadius.circular(12)
                 ),
                 child: Text("groups"),
               ),
             ),
             Padding(padding: EdgeInsets.all(8.0),
               child: Container(
                 height: 50,
                 width: 50,
                 decoration: BoxDecoration(
                     color: Colors.deepPurple,
                     borderRadius: BorderRadius.circular(12)
                 ),
                 child: Text("groups"),
               ),
             ),
             Padding(padding: EdgeInsets.all(8.0),
               child: Container(
                 height: 50,
                 width: 50,
                 decoration: BoxDecoration(
                     color: Colors.deepPurple,
                     borderRadius: BorderRadius.circular(12)
                 ),
                 child: Text("groups"),
               ),
             )
           ],
         ))
        ],
      ),
    );
  }
}
