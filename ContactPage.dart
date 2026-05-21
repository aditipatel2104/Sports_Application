import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1B2F),
      appBar: AppBar(
        title: const Text('Contact',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontFamily: 'Poppins'),),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Contact Form
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.05),
                    Colors.white.withOpacity(0.02),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const TextField(
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(labelText: 'Name',labelStyle: TextStyle(color: Colors.white)),
                    ),
                    const SizedBox(height: 10),
                    const TextField(
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(labelText: 'Email',labelStyle: TextStyle(color: Colors.white)),
                    ),
                    const SizedBox(height: 10),
                    const TextField(
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(labelText: 'Subject',labelStyle: TextStyle(color: Colors.white)),
                    ),
                    const SizedBox(height: 10),
                    const TextField(
                      style: TextStyle(color: Colors.white),
                      maxLines: 5,
                      decoration: InputDecoration(labelText: 'Write something...',labelStyle: TextStyle(color: Colors.white)),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFC4626A),
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),),
                          elevation: 10,
                          shadowColor: Color(0xFFC4626A).withOpacity(0.6),
                        ),
                        child: const Text('Send Message',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Contact Info
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.05),
                    Colors.white.withOpacity(0.02),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: const [
                    ListTile(
                      leading: Icon(Icons.location_on,color: Colors.white,),
                      title: Text('Address',style: TextStyle(color: Colors.white),),
                      subtitle: Text('273 South Riverview Rd.\nNew York, NY 10011',style: TextStyle(color: Colors.white70),),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.email,color: Colors.white,),
                      title: Text('Email',style: TextStyle(color: Colors.white),),
                      subtitle: Text('info@unslate.co',style: TextStyle(color: Colors.white70),),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.phone,color: Colors.white,),
                      title: Text('Phone',style: TextStyle(color: Colors.white),),
                      subtitle: Text('+12 345 6789 012',style: TextStyle(color: Colors.white70),),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
