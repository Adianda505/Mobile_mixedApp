import 'package:flutter/material.dart';
import 'package:tugas2/main.dart';
import 'package:tugas2/makanan.dart';
import 'package:tugas2/video.dart';


void main() {
  runApp(const anggota());
}

class anggota extends StatelessWidget {
  const anggota({super.key});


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
            Navigator.push(
              context,
              MaterialPageRoute(
                builder:(context) => MyApp()
              )
            );
            setState(() {
            });
          },
        ),
        IconButton(
          icon: const Icon(Icons.people_alt_rounded),
          onPressed: () {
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
              MaterialPageRoute(
                builder:(context) => makanan()
              )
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
            Text("Kelompok 5 Members")
          ],
        ),
      ),
      
  body: 
   Padding(
   padding: const EdgeInsets.all(10),
        
         child : GridView.count(
            
            crossAxisCount: 2, // jumlah kolom
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: List.generate(5, (index) {
              final List<String> imagesFiles = [
                'ady.jpeg',
                'hikam.jpeg',
                'devina.jpeg',
                'nabila.jpeg',
                'widia.jpeg',
              ];

              final List<String> nameImages=[
                'Adyanda Adnin ',
                'Hikam Maulana',
                'Devina Fauziah',
                'Nabila Hunafa',
                'Widia Nurcahyana',
              ];

              final String fileName = imagesFiles[index];
              final String textImages = nameImages[index];

              return Container(
                width: 200,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  
                ),
                padding: const EdgeInsets.all(8),
                child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius:BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/images/$fileName',
                      fit: BoxFit.cover,
              )
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '$textImages',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
                )
              );
            }),
          ),
        ),
      );
  }
}
