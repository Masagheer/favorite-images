import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'Gallery_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Container(
            constraints: BoxConstraints.expand(),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/poster2.png'), // Ensure the path is correct
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Gradient Overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.transparent,
                  const Color.fromARGB(255, 0, 0, 0).withOpacity(1), // Darker at the top
                  const Color.fromARGB(255, 0, 0, 0).withOpacity(1), // Darker at the top
                  // Colors.transparent, // Transparent at the bottom
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          // Content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 400),

              Center(
                child: Container(
                  // padding: EdgeInsets.all(20.0),
                  padding: EdgeInsets.only(right: 40.0, left: 40.0, top: 20.0, bottom: 20.0),
                  decoration: BoxDecoration(
                    // borderRadius: BorderRadius.circular(10), // Rounded corners
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center, // Center the children horizontally
                    children: [
                      // Header
                      Text(
                        "Save Your Favorite Moments",
                        style: GoogleFonts.playfairDisplay(
                          color: Colors.white,
                          fontSize: 35,
                          fontWeight: FontWeight.w500,
                          height: 1.2,
                        ),
                        textAlign: TextAlign.center, // Align text to center
                      ),

                      SizedBox(height: 20,),
                      // Paragraph
                      Text(
                        "Create your personal gallery. Upload photos from your library or capture new ones and keep all your memories in one place",
                        style: GoogleFonts.inter(
                          color: const Color.fromARGB(187, 255, 255, 255),
                          fontSize: 15,
                        ),
                        textAlign: TextAlign.center, // Align text to center
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) =>  MyGalleryPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 60.0),
                  backgroundColor: Colors.white,
                  elevation: 0,
                ),
                child: Text(
                  "START YOUR GALLERY",
                  style: GoogleFonts.inter(
                    letterSpacing: 3,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}