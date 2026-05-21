import 'package:shared_preferences/shared_preferences.dart';
import 'package:sports_management/ContactPage.dart';
import 'package:sports_management/HomePage.dart';
import 'package:sports_management/MatchesPage.dart';
import 'package:sports_management/PlayersPage.dart';
import 'package:sports_management/ResultsPage.dart';
import 'package:sports_management/SportsLogin.dart';
import 'package:flutter/material.dart';


class SportsHome extends StatefulWidget {
  const SportsHome({super.key});

  @override
  State<SportsHome> createState() => _SportsHomeState();
}

class _SportsHomeState extends State<SportsHome> {
  int selectedindex=0;
  var pid,pcode,pname;
  getPlayerdata() async
  {
    SharedPreferences pref = await SharedPreferences.getInstance();
     setState(() {
       pid=pref.getString("playerid");
       pcode=pref.getString("playercode");
       pname=pref.getString("playername");
     });
  }
  checklogin() async
  {
   SharedPreferences pref = await SharedPreferences.getInstance();
   if(!pref.containsKey("playerid"))
     {
        Navigator.of(context).pop();
        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SportsLogin()));
     }
   else
     {
       getPlayerdata();
     }
  }
  @override
  void initState(){
    // TODO: implement initState
    super.initState();
    checklogin();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1C1B2F),
      appBar: AppBar(
        backgroundColor: Color(0xFF1C1B2F),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back,color: Colors.white),
          onPressed: (){
            Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context)=>SportsLogin()),
            );
          },
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage("assets/images/girlvolley.jpg"),
            ),
            SizedBox(width: 10),
           Column(

             children: [
               Text(
                 pname.toString(),
                 style: TextStyle(
                   color: Colors.white,
                   fontSize: 18.0,
                   fontFamily: "SourceSans",
                 ),
               ),
               Text(
                 pcode.toString(),
                 style: TextStyle(
                   color: Colors.white,
                   fontSize: 15.0,
                   fontFamily: "SourceSans",
                 ),
               ),
             ],
           ),
            Spacer(),
            IconButton(onPressed: (){

              AlertDialog alert = new AlertDialog(
                title: Text("Alert!"),
                content: Text("are you sure you want to logout?"),
                actions: [
                  ElevatedButton(onPressed: () async{
                    SharedPreferences pref = await SharedPreferences.getInstance();
                    pref.clear();
                    Navigator.of(context).pop();
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SportsLogin()));
                  }, child: Text("Logout")),
                  ElevatedButton(onPressed: () async{

                    Navigator.of(context).pop();

                  }, child: Text("Cancle"))
                ],
              );
              showDialog(context: context, builder: (context){
                return alert;
              });

            }, icon:  Icon(Icons.person,color: Colors.white,size: 18.0),)
          ],
        ),
      ),
      body:Container(
        color: Color(0xFF1C1B2F),
        child: Center(
          child: selectedindex == 0
              ? HomePage()
              : selectedindex == 1
              ? MatchesPage()
              : selectedindex == 2
              ? PlayersPage()
              : selectedindex == 3
              ? ResultsPage()
              : ContactPage(),
        ),
      ),


      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF1C1B2F),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedindex,
        onTap: (index){
          setState(() {
            selectedindex=index;
          });
        },
        items:[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon:Icon(Icons.sports_cricket),
            label: "Matches",
          ),
          BottomNavigationBarItem(
            icon:Icon(Icons.group),
            label: "Players",
          ),
          BottomNavigationBarItem(
            icon:Icon(Icons.emoji_events),
            label: "Result",
          ),
          BottomNavigationBarItem(
            icon:Icon(Icons.contact_mail),
            label: "Contact",
          ),
        ],
      ),
    );
  }
}