import 'package:flutter/material.dart';
import 'package:tugas2/makanan.dart';
import 'package:tugas2/page_anggota.dart';
import 'package:tugas2/video.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'APP MIXED',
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
      backgroundColor: Colors.blue,
      bottomNavigationBar:   BottomAppBar(
  shape: const CircularNotchedRectangle(),
  notchMargin: 5.0,
  clipBehavior: Clip.antiAlias,
  child: SizedBox(
    height: kBottomNavigationBarHeight,
    child: Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: <Widget>[
        IconButton(
          icon: const Icon(Icons.home),
          onPressed: () {
            setState(() {
            });
          },
        ),
        IconButton(
          icon: const Icon(Icons.people_alt_rounded),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder:(context) => anggota() 
              )
            );
            setState(() {
            });
          },
        ),
        IconButton(
          icon: const Icon(Icons.video_collection_rounded),
          onPressed: () {
               Navigator.push(
              context,
              MaterialPageRoute(
                builder:(context) => VideoPlayerApp()
              )
            );
            setState(() {
            });
          },
        ),
        IconButton(
          icon: const Icon(Icons.food_bank_outlined),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context)=> makanan())
            );
            setState(() {
            });
          },
        ),
        IconButton(
          icon: const Icon(Icons.account_circle_outlined),
          onPressed: () {
            setState(() {
            });
          },
        )
      ],
    ),
  ),
),
      appBar: AppBar(

        backgroundColor: Colors.white,
        centerTitle: true,
        title: Row(
          children: [
            Image.asset("assets/images/logo.png" ,width: 40, height: 40,),
            Text("Beranda")
          ],
        ),
      ),
      
  body: SingleChildScrollView(
  child: Center(
    child: Column(
      children: <Widget>[
        Padding(
          padding: EdgeInsets.all(30),
          child: Container(
            child: Column(
              children: [
                Image.asset(
                  "assets/images/ady.jpeg",
                  height: 400,
                  width: 400,
                ),
                SizedBox(height: 20), 
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Nama : Adyanda Adnin Nurazhar"),
                      Text("Kelas : IF C 23"),
                      Text("Universitas : Universitas Suryakanca"),
                      Text("Hobby : Watching Football"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(padding: EdgeInsets.all(15)),

      
      ],
    ),

    
  ),
),

    );
  }
}
