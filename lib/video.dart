import 'package:flutter/material.dart';
import 'package:tugas2/main.dart';
import 'package:tugas2/makanan.dart';
import 'package:tugas2/page_anggota.dart';
import 'package:video_player/video_player.dart';

// --- DATA LIST VIDEO ---
final List<String> assetVideoPaths = [
  // Pastikan path video assets Anda valid dan terdaftar di pubspec.yaml
  'assets/videos/derby_Manchester.mp4', 
  'assets/videos/derby_milano.mp4',
  'assets/videos/derklasiker.mp4',
  'assets/videos/Elclasico.mp4',
  'assets/videos/haramball_derby.mp4',
];

final List<String> networkVideoUrls = [
  // Pastikan URL video jaringan yang valid
  'https://cdn.pixabay.com/video/2025/02/17/258799_large.mp4',
  'https://cdn.pixabay.com/video/2024/05/31/214669_large.mp4',
  'https://cdn.pixabay.com/video/2025/10/04/307864_large.mp4',
  'https://cdn.pixabay.com/video/2025/08/12/296958_large.mp4',
  'https://cdn.pixabay.com/video/2025/06/03/283431_large.mp4',
];

void main() {
  runApp(const VideoPlayerApp());
}

// Mengubah nama class agar lebih standar (MyApp/App)
class VideoPlayerApp extends StatelessWidget {
  const VideoPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'APP MIXED',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Set TwoColumnVideoScreen sebagai home
      home: const TwoColumnVideoScreen(), 
    );
  }
}

// ====================================================================
//                 1. WIDGET ITEM VIDEO (STATEFUL) - FINAL
// ====================================================================

class VideoItemWidget extends StatefulWidget {
  final String dataSource;
  final bool isAsset;

  const VideoItemWidget({
    required this.dataSource,
    this.isAsset = false,
    super.key,
  });

  @override
  State<VideoItemWidget> createState() => _VideoItemWidgetState();
}

class _VideoItemWidgetState extends State<VideoItemWidget> 
    with AutomaticKeepAliveClientMixin<VideoItemWidget> {

  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  bool get wantKeepAlive => true; // Memastikan state controller dipertahankan

  @override
  void initState() {
    super.initState();

    if (widget.isAsset) {
      _controller = VideoPlayerController.asset(widget.dataSource);
    } else {
      _controller = VideoPlayerController.networkUrl(Uri.parse(widget.dataSource));
    }

    _initializeVideoPlayerFuture = _controller.initialize();
    _controller.setLooping(true);
    // Tidak ada setState di sini
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    
    return FutureBuilder(
      future: _initializeVideoPlayerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (_controller.value.isInitialized) {
            return GestureDetector(
              onTap: () {
                // LOGIKA PLAY/PAUSE UTAMA
                setState(() {
                  _controller.value.isPlaying
                      ? _controller.pause()
                      : _controller.play();
                });
              },
              child: AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: Stack(
                  alignment: Alignment.center,
                  children: <Widget>[
                    VideoPlayer(_controller),
                    
                    // Tampilkan ikon Play jika video sedang di-pause
                    if (!_controller.value.isPlaying)
                      const Icon(
                        Icons.play_circle_fill,
                        size: 50.0,
                        color: Colors.white70,
                      ),
                  ],
                ),
              ),
            );
          } else {
            return Center(child: Text("Gagal memuat video: ${widget.isAsset ? 'Assets' : 'URL'}", style: const TextStyle(fontSize: 12)));
          }
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}

// ====================================================================
//                 2. WIDGET LAYOUT UTAMA (STATEFUL) - BARU
// ====================================================================

// Mengubah menjadi StatefulWidget agar bisa menggunakan Navigator dan setState
class TwoColumnVideoScreen extends StatefulWidget {
  const TwoColumnVideoScreen({super.key});

  @override
  State<TwoColumnVideoScreen> createState() => _TwoColumnVideoScreenState();
}

class _TwoColumnVideoScreenState extends State<TwoColumnVideoScreen> {
  // Hanya contoh dummy widget untuk navigasi
  Widget _buildDummyScreen(String title) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text(title, style: const TextStyle(fontSize: 24))),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue, // Warna latar belakang sesuai permintaan
      
      // --- APP BAR ---
      appBar: AppBar(title: const Text('Videos')),
      
      // --- BODY UTAMA (DUA KOLOM VIDEO) ---
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Kolom Kiri: Video dari Assets
          Expanded(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('5 Video dari Assets (Lokal)', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)), // Text color adjusted
                ),
                Expanded(
                  child: ListView.builder(
                    key: const PageStorageKey('assetList'), 
                    itemCount: assetVideoPaths.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          height: 200, 
                          child: VideoItemWidget(
                            dataSource: assetVideoPaths[index],
                            isAsset: true,
                            key: ValueKey(assetVideoPaths[index]), 
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          const VerticalDivider(width: 1, color: Colors.white70), 

          // Kolom Kanan: Video dari URL
          Expanded(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('5 Video dari URL (Jaringan)', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)), // Text color adjusted
                ),
                Expanded(
                  child: ListView.builder(
                    key: const PageStorageKey('networkList'), 
                    itemCount: networkVideoUrls.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          height: 200, 
                          child: VideoItemWidget(
                            dataSource: networkVideoUrls[index],
                            isAsset: false,
                            key: ValueKey(networkVideoUrls[index]), 
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      
      // --- BOTTOM NAVIGATION BAR ---
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 5.0,
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          height: kBottomNavigationBarHeight,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              // Tombol Home
              IconButton(
                icon: const Icon(Icons.home),
                onPressed: () {
                  // Navigasi ke home, diasumsikan MyApp() adalah halaman utama
                  Navigator.push(context, MaterialPageRoute(builder: (context) => MyApp()));
                },
              ),
              // Tombol Anggota
              IconButton(
                icon: const Icon(Icons.people_alt_rounded),
                onPressed: () {
                  // Navigasi ke halaman anggota
                  Navigator.push(context, MaterialPageRoute(builder: (context) => anggota()));
                },
              ),
              // Tombol Video (Kembali ke halaman ini)
              IconButton(
                icon: const Icon(Icons.video_collection_rounded),
                onPressed: () {
                  // Navigasi ke halaman video player
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const TwoColumnVideoScreen()));
                },
              ),
              // Tombol Makanan
              IconButton(
                icon: const Icon(Icons.food_bank_outlined),
                onPressed: () {
                  // Aksi lainnya
                   Navigator.push(context, MaterialPageRoute(builder: (context) => const makanan()));
                  setState(() {});
                },
              ),
              // Tombol Akun
              IconButton(
                icon: const Icon(Icons.account_circle_outlined),
                onPressed: () {
                  // Aksi lainnya
                  setState(() {});
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}