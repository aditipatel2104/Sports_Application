import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sports_management/CoachDetailsPage.dart';
import 'package:sports_management/HomePage.dart';
import 'package:sports_management/Resources/urlResources.dart';
import 'package:http/http.dart' as http;

class MatchesPage extends StatefulWidget {
  const MatchesPage({super.key});

  @override
  State<MatchesPage> createState() => _MatchesPageState();
}

class _MatchesPageState extends State<MatchesPage> {
  Future<List<dynamic>?>? allCoachdata;
  Future<List<dynamic>?>? alltournamentdata;
  var playerid;
  Map<String, bool> _bookingStatus = {};

  Future<List<dynamic>?> getAllCoaches() async {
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
      print("Coach API is not found");
      return null;
    }
  }

  Future<List<dynamic>?> getAllTournamentData() async {
    Uri url = Uri.parse(urlResources.alltournaments);
    var res = await http.get(url);
    if (res.statusCode == 200) {
      var json = jsonDecode(res.body.toString());
      List<dynamic> tournaments = json["data"];

      // Check booking status for each tournament
      for (var tournament in tournaments) {
        Uri checkUrl = Uri.parse(urlResources.checkbookedtournament);
        var param = {
          "p_id": playerid,
          "t_id": tournament["t_id"]
        };
        var checkRes = await http.post(checkUrl, body: param);
        if (checkRes.statusCode == 200) {
          var checkJson = jsonDecode(checkRes.body.toString());
          _bookingStatus[tournament["t_id"]] = checkJson["status"] == "Success";
        } else {
          _bookingStatus[tournament["t_id"]] = true;
        }
      }

      return tournaments;
    } else {
      print("Tournament API is not found");
      return null;
    }
  }

  getUserdata() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    setState(() {
      playerid = pref.getString("playerid");
    });
  }

  @override
  void initState() {
    super.initState();
    getUserdata().then((_) {
      setState(() {
        allCoachdata = getAllCoaches();
        alltournamentdata = getAllTournamentData();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1C1B2F),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Banner
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/bg_3.jpg'),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.7),
                    blurRadius: 20,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white, size: 28.0),
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => HomePage()));
                      },
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Matches",
                          style: TextStyle(
                            fontSize: 30.0,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 1.2,
                            shadows: [
                              Shadow(
                                color: Colors.black.withOpacity(0.8),
                                blurRadius: 10,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Excitement, intensity & passion in every game.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Colors.white70,
                            shadows: [
                              Shadow(
                                color: Colors.black.withOpacity(0.7),
                                blurRadius: 8,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Upcoming Matches
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("All Matches", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 12),
                  Container(
                    height: 300,
                    child: FutureBuilder(
                      future: alltournamentdata,
                      builder: (context, snapshot) {
                        if (snapshot.hasData) {
                          if (snapshot.data!.length > 0) {
                            return ListView.builder(
                              itemCount: snapshot.data!.length,
                              itemBuilder: (context, index) {
                                final tournament = snapshot.data![index];
                                final DateTime today = DateTime.now();
                                final DateTime tDate = DateTime.parse(tournament["t_date"]);
                                final bool isFutureOrToday = !tDate.isBefore(DateTime(today.year, today.month, today.day));
                                final bool isBooked = _bookingStatus[tournament["t_id"]] ?? false;

                                return Card(
                                  margin: const EdgeInsets.symmetric(vertical: 8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  color: Colors.black38.withOpacity(0.5),
                                  elevation: 6,
                                  shadowColor: Colors.deepPurple.withOpacity(0.5),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          " Name: " + tournament["t_name"].toString(),
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                        SizedBox(height: 8),
                                        Text('Type: ' + tournament["tt_type"], style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                                        Text('Date: ' + tournament["t_date"], style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                                        Text('Time: ' + tournament["t_starttime"], style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                                        Text('Venue: ' + tournament["venue"], style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                                        SizedBox(height: 12),
                                        Align(
                                          alignment: Alignment.centerRight,
                                          child: isFutureOrToday && isBooked
                                              ? ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Color(0xFFC4626A),
                                              elevation: 5,
                                              shadowColor: Colors.black87,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                            ),
                                            onPressed: () async {
                                              Uri bookUrl = Uri.parse(urlResources.booktournament);
                                              var param = {"p_id": playerid, "t_id": tournament["t_id"]};
                                              var res = await http.post(bookUrl, body: param);
                                              if (res.statusCode == 200) {
                                                var json = jsonDecode(res.body.toString());
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(
                                                    content: Text(json["message"], style: TextStyle(color: Colors.white)),
                                                    backgroundColor: Colors.green,
                                                    behavior: SnackBarBehavior.floating,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                  ),
                                                );
                                                setState(() {
                                                  alltournamentdata = getAllTournamentData();
                                                });
                                              }
                                            },
                                            child: const Text('Book', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                          )
                                              : SizedBox(),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          } else {
                            return Center(child: Text("No Data Found", style: TextStyle(color: Colors.white)));
                          }
                        } else {
                          return Center(child: CircularProgressIndicator());
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
            // Coach Section
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Coaches", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                  SizedBox(height: 16),
                  Container(
                    height: 220,
                    child: FutureBuilder(
                      future: allCoachdata,
                      builder: (context, snapshot) {
                        if (snapshot.hasData) {
                          if (snapshot.data!.length > 0) {
                            return ListView.builder(
                              itemCount: snapshot.data!.length,
                              itemBuilder: (context, index) {
                                var coach = snapshot.data![index];
                                return Padding(
                                  padding: EdgeInsets.all(12.0),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(14),
                                        child: Image.network(
                                          urlResources.coachimg + coach["coach_img"].toString(),
                                          height: 80,
                                          width: 80,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              coach["co_name"],
                                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                                            ),
                                            SizedBox(height: 4),
                                            Text('"Empowering athletes, inspiring excellence"', style: TextStyle(fontSize: 14, color: Colors.white70)),
                                            TextButton(
                                              onPressed: () {
                                                Navigator.of(context).push(MaterialPageRoute(
                                                  builder: (context) => CoachDetailsPage(coachid: coach["co_id"].toString()),
                                                ));
                                              },
                                              child: Text('Read more', style: TextStyle(color: Color(0xFFC4626A))),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          } else {
                            return Center(child: Text("No data found", style: TextStyle(color: Colors.white)));
                          }
                        } else {
                          return Center(child: CircularProgressIndicator());
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
