import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sports_management/Resources/urlResources.dart';
import 'package:http/http.dart' as http;

class Player_detailsPage extends StatefulWidget {
  var playerid;
   Player_detailsPage({super.key,
   required this.playerid,
  });

  @override
  State<Player_detailsPage> createState() => _Player_detailsPageState();
}

class _Player_detailsPageState extends State<Player_detailsPage> {
  var pname ="";
  var pcode="";
  var pbirthdate="";
  var pemail="";
  var pgender="";
  var pcontact="";
  var pimg="";
  getsingleplayer() async
  {
    Uri url = Uri.parse(urlResources.singleplayer);
    var param = {"p_id":widget.playerid.toString()};
    var res = await http.post(url,body: param);
    if(res.statusCode==200){
      var json=jsonDecode(res.body.toString());
      // print("=========================================================== player id ========" +widget.playerid.toString());
      // print("=========================================================== status code ========" +res.statusCode.toString());
      // print("=========================================================== status code ========" + json["status"].toString());
      // print("=========================================================== json code ========" +json.toString());

      setState(() {
        pname=json["data"]["p_name"].toString();
        pcode=json["data"]["p_code"].toString();
        pbirthdate=json["data"]["p_birthdate"].toString();
        pemail=json["data"]["p_email"].toString();
        pgender=json["data"]["p_gender"].toString();
        pcontact=json["data"]["p_contact"].toString();
        pimg=json["data"]["player_img"].toString();
      });
    }
    else
    {
      print("api not found.");
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getsingleplayer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1B2F),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Player Details', style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  urlResources.playerimg+pimg.toString(),
                  height: 400,
                  width: 400,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 10),
            Text(pname, style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Text(pcode, style: const TextStyle(fontSize: 16, color: Colors.white70)),
            SizedBox(height: 5),
            Text(pbirthdate, style: const TextStyle(fontSize: 16, color: Colors.white70)),
            SizedBox(height: 5),
            Text(pemail, style: const TextStyle(fontSize: 16, color: Colors.white70)),
            SizedBox(height: 5),
            Text(pgender, style: const TextStyle(fontSize: 16, color: Colors.white70)),
            SizedBox(height: 5),
            Text(pcontact, style: const TextStyle(fontSize: 16, color: Colors.white70)),
            SizedBox(height: 20),
            Text(
              "This player is a dedicated and skilled athlete, striving to represent their team and country at the highest level. Their commitment to the sport is inspiring.",
              style: TextStyle(color: Colors.white60),
            ),
          ],
        ),
      ),
    );
  }
}
