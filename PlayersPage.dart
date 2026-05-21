import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sports_management/Player_detailsPage.dart';
import 'package:sports_management/Resources/urlResources.dart';
import 'package:http/http.dart' as http;

class PlayersPage extends StatefulWidget {
  const PlayersPage({super.key});

  @override
  State<PlayersPage> createState() => _PlayersPageState();
}

class _PlayersPageState extends State<PlayersPage> {
  
  Future<List<dynamic>?>? alldata;
  Future<List<dynamic>?>? getallDetails()async
  {
    Uri url = Uri.parse(urlResources.playerlist);
    var res = await http.get(url);
    if(res.statusCode==200)
      {
        var json = jsonDecode(res.body.toString());
        return json["data"];
      }
    else
      {
        print("api not found");
        return null;
      }

  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      alldata = getallDetails();
    });

  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Color(0xFF1C1B2F),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Page title & back button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("All Players", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold,color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black54,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  )),
                  TextButton.icon(
                    onPressed: () {
                      Navigator.pop(context); // Or push to home if needed
                    },
                    icon: const Icon(Icons.arrow_back,color: Colors.white,),
                    label: const Text('Previous',style: TextStyle(color: Colors.white,),),
                  ),
                ],
              ),
              SizedBox(height: 16),

              // Players List
            FutureBuilder(future: alldata, builder: (context,snapsort){
              if(snapsort.hasData)
                {
                    if(snapsort.data!.length>0)
                      {
                        return   GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: snapsort.data!.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.75,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                          itemBuilder: (context, index) {

                            return GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Player_detailsPage(
                                  playerid: snapsort.data![index]["p_id"].toString(),
                                ),),);
                                // Navigate to single player page
                                // Navigator.push(...);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFF292840),
                                  borderRadius: BorderRadius.circular(18),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.5),
                                      blurRadius: 12,
                                      offset: Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius:  BorderRadius.vertical(top: Radius.circular(18)),
                                      child: Image.network(
                                        urlResources.playerimg+snapsort.data![index]["player_img"].toString(),
                                        height: 80,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Padding(
                                      padding:  EdgeInsets.all(12.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                          snapsort.data![index]["p_name"].toString(),
                                            style:  TextStyle(fontSize: 16, fontWeight: FontWeight.w600,color: Colors.white),
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            "Birthdate:" +   snapsort.data![index]["p_birthdate"].toString(),
                                            style:  TextStyle(fontSize: 12, color: Colors.white70),
                                          ),
                                          SizedBox(height: 8),
                                          Text(
                                          snapsort.data![index]["p_email"].toString(), style: TextStyle(fontSize: 12,color: Colors.white60),
                                            maxLines: 4,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            "Contact:" +   snapsort.data![index]["p_contact"].toString(),
                                            style:  TextStyle(fontSize: 12, color: Colors.white70),
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            "Gender:" +   snapsort.data![index]["p_gender"].toString(),
                                            style:  TextStyle(fontSize: 12, color: Colors.white70),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }
                    else
                      {
                        return Center(child: Text("data not found"),);
                      }
                }
              else
                {
                  return Center(child: CircularProgressIndicator(),);
                }

            }),

              SizedBox(height: 24),

            ],
          ),
        ),
      ),
    );
  }
}



