import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sports_management/Resources/urlResources.dart';
import 'package:http/http.dart' as http;

class CoachDetailsPage extends StatefulWidget {
  var coachid;
   CoachDetailsPage({super.key,
     required this.coachid
   });

  @override
  State<CoachDetailsPage> createState() => _CoachDetailsPageState();
}

class _CoachDetailsPageState extends State<CoachDetailsPage> {
  var code,name,gen,con,add,cimg;
  getsinglecoach() async{
    Uri url= Uri.parse(urlResources.singlecoach);
    var param = {"co_id":widget.coachid.toString()};
    var res = await http.post(url,body: param);
    if(res.statusCode==200) {
      var json = jsonDecode(res.body.toString());
      setState(() {
        code=json["data"]["co_code"].toString();
        name=json["data"]["co_name"].toString();
        gen=json["data"]["co_gender"].toString();
        con=json["data"]["co_contact"].toString();
        add=json["data"]["co_address"].toString();
        cimg=json["data"]["coach_img"].toString();
      });
    }

       else{
         print("Api Not Found");

    }
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getsinglecoach();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1B2F),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("Coach Details", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    spreadRadius: 5,
                    blurRadius: 20,
                    offset: Offset(0, 10),
                  ),
                  BoxShadow(
                    color: Colors.white.withOpacity(0.05),
                    spreadRadius: 1,
                    blurRadius: 30,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                urlResources.coachimg+cimg.toString(),
                height: 400,
                width: 400,
                fit: BoxFit.cover,
              ),
            ),
            ),
            SizedBox(height: 20),
            Text(
              code.toString(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              name.toString(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              gen.toString(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              con.toString(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              add.toString(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 12),
            Text(
              "A passionate coach, empowering athletes through strategy and motivation to reach their peak performance.",
              style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
