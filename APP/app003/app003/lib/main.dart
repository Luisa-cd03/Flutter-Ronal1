import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const ProfileApp());
}

// ─────────────────────────────────────────
// COLORES
// ─────────────────────────────────────────
class C {
  static const bg = Color(0xFF0F1117);
  static const surface = Color(0xFF1A1D27);
  static const card = Color(0xFF222536);
  static const border = Color(0xFF2E3248);
  static const gold = Color(0xFFD4A843);
  static const white = Color(0xFFF4F4F6);
  static const muted = Color(0xFF8B8FA8);
}

// ─────────────────────────────────────────
// MODELO
// ─────────────────────────────────────────
class UserProfile {
  final String name;
  final String title;
  final String bio;
  final String avatarUrl;
  final List<String> gallery;

  const UserProfile({
    required this.name,
    required this.title,
    required this.bio,
    required this.avatarUrl,
    required this.gallery,
  });
}

// ─────────────────────────────────────────
// APP
// ─────────────────────────────────────────
class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: C.bg,
      ),
      home: const CreateScreen(),
    );
  }
}

// ─────────────────────────────────────────
// PANTALLA CREAR
// ─────────────────────────────────────────
class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final _ctrlName = TextEditingController();
  final _ctrlTitle = TextEditingController();
  final _ctrlBio = TextEditingController();
  final _ctrlAvatar = TextEditingController();

  void _submit() {
    final profile = UserProfile(
      name: _ctrlName.text,
      title: _ctrlTitle.text,
      bio: _ctrlBio.text,
      avatarUrl: _ctrlAvatar.text,
      gallery: [
        'https://images.unsplash.com/photo-1522202176988-66273c2fd55f',
        'https://images.unsplash.com/photo-1556761175-4b46a572b786',
        'https://images.unsplash.com/photo-1521737604893-d14cc237f11d',
      ],
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ViewScreen(profile: profile),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 40),
            const Text("Crear Perfil", style: TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            TextField(controller: _ctrlName, decoration: const InputDecoration(labelText: "Nombre")),
            TextField(controller: _ctrlTitle, decoration: const InputDecoration(labelText: "Cargo")),
            TextField(controller: _ctrlBio, decoration: const InputDecoration(labelText: "Bio")),
            TextField(controller: _ctrlAvatar, decoration: const InputDecoration(labelText: "URL Avatar")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _submit, child: const Text("Ver perfil")),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// PANTALLA VER PERFIL
// ─────────────────────────────────────────
class ViewScreen extends StatelessWidget {
  final UserProfile profile;
  const ViewScreen({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          // HERO
          Container(
            padding: const EdgeInsets.all(20),
            color: C.surface,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundImage: NetworkImage(profile.avatarUrl),
                ),
                const SizedBox(height: 10),
                Text(profile.name, style: const TextStyle(fontSize: 20)),
                Text(profile.title, style: const TextStyle(color: C.gold)),
              ],
            ),
          ),

          // BIO
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(profile.bio),
          ),

          // 👇 CARRUSEL
          if (profile.gallery.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: _GalleryCarousel(images: profile.gallery),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// CARRUSEL
// ─────────────────────────────────────────
class _GalleryCarousel extends StatefulWidget {
  final List<String> images;
  const _GalleryCarousel({required this.images});

  @override
  State<_GalleryCarousel> createState() => _GalleryCarouselState();
}

class _GalleryCarouselState extends State<_GalleryCarousel> {
  final PageController _controller = PageController(viewportFraction: 0.85);
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Galería", style: TextStyle(color: C.gold)),
        const SizedBox(height: 10),

        SizedBox(
          height: 180,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.images.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (_, i) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: i == _index ? C.gold : C.border,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    widget.images[i],
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.images.length, (i) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _index == i ? 14 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: _index == i ? C.gold : C.border,
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }),
        ),
      ],
    );
  }
}