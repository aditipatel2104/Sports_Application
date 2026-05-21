import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sports_management/MatchesPage.dart';
import 'package:sports_management/Player_detailsPage.dart';
import 'package:sports_management/PlayersPage.dart';
import 'package:sports_management/Resources/urlResources.dart';
import 'package:sports_management/countdown_timer_widget.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<List<dynamic>?>? alldata;
  Future<List<dynamic>?>? allCoachdata;
  Future<List<dynamic>?>? tournamentData;
  Future<List<dynamic>?>? winnerdata;
  Future<List<dynamic>?>? upcomingteamdata;

  var touid;

  Future<List<dynamic>?>? getAllPlayers() async {
    //print("call playersssss.................");
    Uri url = Uri.parse(urlResources.playerlist);
    var res = await http.get(url);
    if (res.statusCode == 200) {
      // print("call playersssss................." + res.statusCode.toString());

      var json = jsonDecode(res.body.toString());
      //  print(json["data"]);

      return json["data"];
    } else {
      print("Api is not found");
      return null;
    }
  }
  Future<List<dynamic>?>? getAllCoaches() async {
    //print("call playersssss.................");
    Uri url = Uri.parse(urlResources.coachlist);
    var res = await http.get(url);
    if (res.statusCode == 200) {
      var json = jsonDecode(res.body.toString());
      if (json["status"] == "Success") {
        return json["data"];
      } else {
        return null;
      }
    } else {
      print("Api is not found");
      return null;
    }
  }
  Future<List<dynamic>?>? getTournamentData() async {
    Uri url = Uri.parse(urlResources.tournamenttitle);
    var res = await http.get(url);
    if (res.statusCode == 200) {
      var json = jsonDecode(res.body.toString());
      if (json["status"] == "Success") {

        setState(() {
          touid = json["data"][0]["t_id"];
          winnerdata = getWinningTeam();
          print("complete winnerdata" + winnerdata.toString());
        });

        return json["data"];

      } else {
        print ("There is no incoming event");
        return null;
      }
    } else {
      print("Api is not found");
      return null;
    }
  }
  Future<List<dynamic>?>? getWinningTeam() async {
    // print("call winning team.................");
    Uri url = Uri.parse(urlResources.winningteam);
    var res = await http.post(url,body: {"tou_id":touid});
    if (res.statusCode == 200) {
      var json = jsonDecode(res.body.toString());
      if (json["status"] == "Success") {
        // print("=================" + json["data"].toString());
        return json["data"];
      } else {
        print ("There is no winner team information");
        return null;
      }
    } else {
      print("Api is not found");
      return null;
    }
  }

  Future<List<dynamic>?>? getUpcomingTeam() async {
    print("call upcommingggggg.................");
    Uri url = Uri.parse(urlResources.upcomingteams);
    var res = await http.get(url);

    if (res.statusCode == 200) {
      print("call upcoming................." + res.statusCode.toString());
      var json = jsonDecode(res.body.toString());
       print(json["data"]);
      return json["data"];
    } else {
      print("Api is not found");
      return null;
    }
  }



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      alldata = getAllPlayers();
      allCoachdata = getAllCoaches();
      tournamentData = getTournamentData();
      upcomingteamdata = getUpcomingTeam();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1C1B2F),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/images/bg_3.jpg',
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  height: 250,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.9),
                        Colors.transparent,
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
                FutureBuilder(
                 future: tournamentData,
                 builder: (context,snapsort)
             {
               if(snapsort.hasData)
                 {
                    if(snapsort.data!.length<=0)
                      {
                        return Center(child: Text("There is no upcoming tournament"),);
                      }
                    else
                      {
                        return    Positioned(
                          left: 20,
                          top: 30,
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.8,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  snapsort.data![0]["t_name"],
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 26,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    shadows: [
                                      Shadow(
                                        blurRadius: 9,
                                        color: Colors.black45,
                                        offset: Offset(2, 2),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Join us for an exciting day of competition at our sports event! Athletes of all skill levels will showcase their talents, and you can cheer for your favorites.',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w200,
                                    fontSize: 14,
                                    height: 1.4,
                                  ),
                                ),
                                SizedBox(height: 5),
                                CountdownTimerWidget(
                                  targetDate: DateTime(2025, 7, 25, 25, 0, 0),
                                  textStyle: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                                SizedBox(height: 10),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xFFC4626A),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 24,
                                      vertical: 12,
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => MatchesPage(),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    'Book Tournaments',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                 }
               else
                 {
                   return Center(child: CircularProgressIndicator(),);
                 }
             }),
              ],
            ),

            // Winner vs Runner-up section
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              child:
            FutureBuilder(
                future: winnerdata,
                builder: (context,snapsort1)
                {
            if(snapsort1.hasData)
              {
                // print("length =========== " +snapsort1.data!.length.toString());

                if(snapsort1.data!.length > 0)
                  {
                    // print("=====display data=====");

                    //code
                    return
                      Row(
                      children: [
                        Expanded(
                          child:
                          Column(
                            children: [
                              Image.asset('assets/images/soccer1.jpg', height: 60),
                              Text(
                                  snapsort1.data![0]["cl_name"].toString() +
                              "\n (win)",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          'VS',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Image.asset('assets/images/soccer2.jpg', height: 60),
                               Text(snapsort1.data![1]["cl_name"].toString() + " \n(second)",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }
                else
                  {
                    return Center(child: Text("There are not record found for last winning team",style: TextStyle(color: Colors.white),),);
                  }
              }
            else
              {
                return Center(child: CircularProgressIndicator(),);
              }
            }),
            ),
            // All Players
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "All Players",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  TextButton(
                    child: Text(
                      "View All",
                      style: TextStyle(color: Colors.white),
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => PlayersPage()),
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 190,
              child: FutureBuilder(
                future: alldata,
                builder: (context, snapsort) {
                  if (snapsort.hasData) {
                    if (snapsort.data!.length > 0) {
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        itemCount: snapsort.data!.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Player_detailsPage(
                             playerid :snapsort.data![index]["p_id"].toString()
                              ),
                              ),
                              );
                            },
                            child: Container(
                              width: 110,
                              margin: const EdgeInsets.only(right: 12),
                              child: Column(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(
                                      urlResources.playerimg+snapsort.data![index]["player_img"].toString(),
                                      height: 80,
                                      width: 80,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Text(
                                    snapsort.data![index]["p_name"],
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Poppins',
                                      fontSize: 14,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  Text(
                                    snapsort.data![index]["s_name"],
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontFamily: 'Poppins',
                                      fontSize: 12,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  Text(
                                    snapsort.data![index]["p_birthdate"],
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontFamily: 'Poppins',
                                      fontSize: 12,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  Text(
                                    snapsort.data![index]["cl_name"],
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontFamily: 'Poppins',
                                      fontSize: 12,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  Text(
                                    snapsort.data![index]["course_name"],
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontFamily: 'Poppins',
                                      fontSize: 12,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    } else {
                      return Center(child: Text("No data found"));
                    }
                  } else {
                    return Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ),
            SizedBox(height: 20),

            // Upcoming Matches Table (simplified)
         Padding(
           padding: EdgeInsets.all(16.0),
           child: Container(
             decoration: BoxDecoration(
               color: Color(0xFF1C1B2F),
               borderRadius: BorderRadius.circular(16),
               boxShadow: [
                 BoxShadow(
                   color: Colors.black.withOpacity(0.6),
                   offset: Offset(0, 4),
                   blurRadius: 8,
                 ),
               ],
             ),
             child:Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Padding(
                   padding: EdgeInsets.all(16.0),
                   child: Text
                     (
                       "Upcoming Match",
                     style: TextStyle(
                       fontSize: 18,
                       fontWeight: FontWeight.bold,
                       color: Colors.white,
                     ),
                   ),
                 ),

                 FutureBuilder(
                   future: upcomingteamdata,
                   builder: (context, snapshot) {
                     if (snapshot.connectionState == ConnectionState.waiting) {
                       return Center(child: CircularProgressIndicator());
                     } else if (snapshot.hasError) {
                       return Center(child: Text("Error: ${snapshot.error}"));
                     } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                       return Center(child: Text("No upcoming matches"));
                     } else {
                       List upcomingteamdata = snapshot.data!;

                       return Table(
                         border: TableBorder.symmetric(
                           inside: BorderSide(color: Colors.grey.shade800),
                           outside: BorderSide.none,
                         ),
                         columnWidths: {
                           0: FixedColumnWidth(30),
                           1: FlexColumnWidth(),
                           2: FixedColumnWidth(80),
                           3: FixedColumnWidth(100),
                           4: FixedColumnWidth(60),
                         },
                         children: [
// Header row
                           TableRow(
                             decoration: BoxDecoration(
                               color: Color(0xFFC4626A),
                               borderRadius: BorderRadius.only(
                                 topLeft: Radius.circular(16),
                                 topRight: Radius.circular(16),
                               ),
                             ),
                             children: [
                               headerCell("#"),
                               headerCell("Upcoming Matches"),
                               headerCell("Time"),
                               headerCell("Date"),
                               headerCell("Players"),
                             ],
                           ),

// Data rows from API
                           ...upcomingteamdata.asMap().entries.map((entry) {
                             int index = entry.key;
                             var team = entry.value;

                             return TableRow(
                               decoration: BoxDecoration(color: Color(0xFF1C1B2F)),
                               children: [
                                 dataCell("${index + 1}"),
                                 dataCell(team['t_name'] ?? ''),
                                 dataCell(team['t_starttime']?.toString().substring(0, 5) ?? ''),
                                 dataCell(team['t_date'] ?? ''),
                                 dataCell(team['no_of_players'].toString()),
                               ],
                             );
                           }).toList(),
                         ],
                       );
                     }
                   },
                 )
               ],
             ),


             // Table(
             //   border: TableBorder.symmetric(
             //     inside: BorderSide(color: Colors.grey.shade800),
             //     outside: BorderSide.none,
             //   ),
             //   columnWidths: {
             //     0 : FixedColumnWidth(30),
             //     1 : FlexColumnWidth(),
             //     2 : FixedColumnWidth(80),
             //     3 : FixedColumnWidth(100),
             //     4 : FixedColumnWidth(60),
             //   },
             //   children: [
             //     TableRow(
             //       decoration: BoxDecoration(
             //         color: Color(0xFFC4626A),
             //         borderRadius: BorderRadius.only(
             //           topLeft: Radius.circular(16),
             //           topRight: Radius.circular(16),
             //         ),
             //       ),
             //       children: [
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("#",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 11),textAlign: TextAlign.center,),
             //         ),
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("Upcoming Matches",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 11),textAlign: TextAlign.center,),
             //         ),
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("Time",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 11),textAlign: TextAlign.center,),
             //         ),
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("Date",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 11),textAlign: TextAlign.center,),
             //         ),
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("Players",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 11),textAlign: TextAlign.center,),
             //         ),
             //       ],
             //     ),
             //
             //     TableRow(
             //       decoration: BoxDecoration(
             //         color:  Color(0xFF1C1B2F),
             //       ),
             //       children: [
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("1",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
             //         ),
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("VolleyPro",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
             //         ),
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("09:00",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
             //         ),
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("May 7,2025",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
             //         ),
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("9",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
             //         ),
             //       ],
             //     ),
             //     TableRow(
             //       decoration: BoxDecoration(
             //         color:  Color(0xFF1C1B2F),
             //       ),
             //       children: [
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("2",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
             //         ),
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("The Spinopen",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
             //         ),
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("11:00",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
             //         ),
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("Apr 30,2025",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
             //         ),
             //         Padding(
             //           padding: EdgeInsets.all(8.0),
             //           child: Text("2",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
             //         ),
             //       ],
             //     ),
             //   ],
             // ),
           ),
         ),

            const SizedBox(height: 20),

            // Coach Details (carousel placeholder)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Coach Details",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => MatchesPage()),
                      );
                    },
                    child: Text(
                      "View All",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 180,
              child: FutureBuilder(
                future: allCoachdata,
                builder: (context, snapsort) {
                  if (snapsort.hasData) {
                    //code implement
                    if (snapsort.data!.length > 0) {
                      //data display
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: snapsort.data!.length,
                        itemBuilder: (context, index) {
                          return Container(
                            width: 160,
                            margin: const EdgeInsets.all(8),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 136,
                                  width: 140,
                                  child: CircleAvatar(
                                    backgroundImage: NetworkImage(urlResources.coachimg+snapsort.data![index]["coach_img"].toString()),
                                  ),
                                  // Image.asset(snapsort.data![index]['image'],
                                  //   fit: BoxFit.cover,
                                  // ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  snapsort.data![index]["co_name"],
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    } else {
                      return Center(child: Text("No Data Found"));
                    }
                  } else {
                    return Center(child: CircularProgressIndicator());
                  }
                },
              ),

              // ListView.builder(
              //   scrollDirection: Axis.horizontal,
              //   itemCount: coaches.length,
              //   itemBuilder: (context, index) {
              //     final coach = coaches[index];
              //     return Container(
              //       width: 160,
              //       margin: const EdgeInsets.all(8),
              //       child: Column(
              //         children: [
              //           SizedBox(
              //             height: 136,
              //             width: 140,
              //             child:
              //             Image.asset(coach['image']!,
              //             fit: BoxFit.cover,
              //             ),
              //           ),
              //            SizedBox(height: 8),
              //            Text(coach['name']!,
              //             style: TextStyle(color: Colors.white),),
              //         ],
              //       ),
              //     );
              //   },
              // ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
Widget headerCell(String text) => Padding(
  padding: EdgeInsets.all(8.0),
  child: Text(
    text,
    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11),
    textAlign: TextAlign.center,
  ),
);

Widget dataCell(String text) => Padding(
  padding: EdgeInsets.all(8.0),
  child: Text(
    text,
    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
    textAlign: TextAlign.center,
  ),
);