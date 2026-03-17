import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const AnimalApp());
}

// ─── THEME ────────────────────────────────────────────────────────────────────

class AppColors {
  static const ink = Color(0xFF1A2E1A);        // verde muy oscuro (antes negro)
  static const cream = Color(0xFFF4F8F0);       // blanco verdoso suave
  static const accent = Color(0xFF2D7A3A);      // verde principal
  static const gold = Color(0xFF5BAD6F);        // verde medio (antes dorado)
  static const warmGray = Color(0xFF7A9A7A);    // gris-verde
  static const surface = Color(0xFFF8FCF5);     // fondo blanco verdoso
  static const cardBg = Color(0xFFFFFFFF);      // tarjetas blancas
  static const border = Color(0xFFD4E8D0);      // borde verde claro
  static const textDark = Color(0xFF1A2E1A);    // texto oscuro
  static const textMuted = Color(0xFF5A7A5A);   // texto secundario
}

// ─── MODELS ───────────────────────────────────────────────────────────────────

class Animal {
  final String nombre;
  final String descripcion;
  final String detalles;
  final String imagenUrl;
  final String categoria;
  final String habitat;
  final String peso;
  final String velocidad;
  final Color cardColor;

  const Animal({
    required this.nombre,
    required this.descripcion,
    required this.detalles,
    required this.imagenUrl,
    required this.categoria,
    required this.habitat,
    required this.peso,
    required this.velocidad,
    required this.cardColor,
  });
}

final List<Animal> animales = const [
  Animal(
    nombre: 'León',
    descripcion: 'El rey de la selva y gran cazador social.',
    detalles:
        'El León (Panthera leo) es el único félido que vive en grupos sociales llamados manadas. '
        'Su rugido puede escucharse hasta 8 km de distancia. Los machos son famosos por su imponente melena, '
        'que oscurece con la edad. Son cazadores altamente coordinados y estratégicos.',
    imagenUrl:
        'https://images.unsplash.com/photo-1546182990-dffeafbe841d?w=800&h=600&fit=crop',
    categoria: 'Mamífero',
    habitat: 'Sabana africana',
    peso: '190 kg',
    velocidad: '80 km/h',
    cardColor: Color(0xFF2D7A3A),
  ),
  Animal(
    nombre: 'Elefante',
    descripcion: 'El mamífero terrestre más grande del planeta.',
    detalles:
        'El Elefante Africano (Loxodonta africana) es el animal terrestre más grande del mundo. '
        'Posee una memoria extraordinaria y demuestra comportamientos de duelo por sus muertos. '
        'Sus colmillos son incisivos que crecen a lo largo de toda su vida. Viven en complejas estructuras sociales.',
    imagenUrl:
        'https://images.unsplash.com/photo-1557050543-4d5f4e07ef46?w=800&h=600&fit=crop',
    categoria: 'Mamífero',
    habitat: 'Sabana y bosque',
    peso: '6.000 kg',
    velocidad: '40 km/h',
    cardColor: Color(0xFF3D8B5C),
  ),
  Animal(
    nombre: 'Pingüino',
    descripcion: 'Ave marina que domina el frío extremo.',
    detalles:
        'Los Pingüinos Emperador (Aptenodytes forsteri) son las aves que soportan las condiciones más extremas. '
        'En invierno antártico forman grupos compactos para conservar calor, rotando constantemente hacia el centro. '
        'Son buceadores excepcionales, alcanzando 500 metros de profundidad.',
    imagenUrl:
        'https://images.unsplash.com/photo-1598439210625-5067c578f3f6?w=800&h=600&fit=crop',
    categoria: 'Ave',
    habitat: 'Antártida',
    peso: '45 kg',
    velocidad: '25 km/h',
    cardColor: Color(0xFF1A5C3A),
  ),
  Animal(
    nombre: 'Tigre',
    descripcion: 'El félido más grande: solitario y poderoso.',
    detalles:
        'El Tigre de Bengala (Panthera tigris tigris) es el felino más grande del mundo. '
        'Sus rayas son únicas como huellas digitales — ningún tigre tiene el mismo patrón. '
        'A diferencia de otros felinos, disfruta del agua y nada con maestría. Caza en solitario y de noche.',
    imagenUrl:
        'https://images.unsplash.com/photo-1508817628294-5a453fa0b8fb?w=800&h=600&fit=crop',
    categoria: 'Mamífero',
    habitat: 'Selvas de Asia',
    peso: '260 kg',
    velocidad: '65 km/h',
    cardColor: Color(0xFF4A9E6A),
  ),
  Animal(
    nombre: 'Leopardo',
    descripcion: 'Maestro del camuflaje y la agilidad felina.',
    detalles:
        'El Leopardo (Panthera pardus) es el más adaptable de los grandes félidos. '
        'Capaz de vivir desde desiertos hasta selvas tropicales. Sube a sus presas a los árboles para protegerlas. '
        'Sus rosetas en el pelaje son su firma distintiva. Es el felino que más territorio ocupa.',
    imagenUrl:
        'https://images.unsplash.com/photo-1456926631375-92c8ce872def?w=800&h=600&fit=crop',
    categoria: 'Mamífero',
    habitat: 'África y Asia',
    peso: '70 kg',
    velocidad: '58 km/h',
    cardColor: Color(0xFF5BAD6F),
  ),
  Animal(
    nombre: 'Ballena Azul',
    descripcion: 'El ser vivo más grande que ha existido.',
    detalles:
        'La Ballena Azul (Balaenoptera musculus) es el animal más grande que ha habitado la Tierra. '
        'Su corazón pesa tanto como un automóvil. Su canto, con frecuencias infrasónicas, '
        'puede escucharse a miles de kilómetros de distancia. Cada temporada migra entre zonas polares y tropicales.',
    imagenUrl:
        'https://images.unsplash.com/photo-1568430462989-44163eb1752f?w=800&h=600&fit=crop',
    categoria: 'Mamífero marino',
    habitat: 'Océanos del mundo',
    peso: '150.000 kg',
    velocidad: '46 km/h',
    cardColor: Color(0xFF237A5C),
  ),
];

// ─── APP ──────────────────────────────────────────────────────────────────────

class AnimalApp extends StatelessWidget {
  const AnimalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FAUNA',
      theme: ThemeData(
        fontFamily: 'Georgia',
        scaffoldBackgroundColor: AppColors.surface,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.accent,
          background: AppColors.surface,
        ),
      ),
      home: const AnimalListScreen(),
    );
  }
}

// ─── LIST SCREEN ──────────────────────────────────────────────────────────────

class AnimalListScreen extends StatefulWidget {
  const AnimalListScreen({super.key});

  @override
  State<AnimalListScreen> createState() => _AnimalListScreenState();
}

class _AnimalListScreenState extends State<AnimalListScreen>
    with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  late List<AnimationController> _cardControllers;
  late List<Animation<double>> _cardAnimations;
  late List<Animation<Offset>> _slideAnimations;

  List<Animal> get _filtered => animales
      .where((a) =>
          a.nombre.toLowerCase().contains(_query.toLowerCase()) ||
          a.categoria.toLowerCase().contains(_query.toLowerCase()) ||
          a.habitat.toLowerCase().contains(_query.toLowerCase()))
      .toList();

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _startAnimations();
  }

  void _initAnimations() {
    _cardControllers = List.generate(
      animales.length,
      (i) => AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 500 + i * 80),
      ),
    );
    _cardAnimations = _cardControllers
        .map((c) => CurvedAnimation(parent: c, curve: Curves.easeOutCubic))
        .toList();
    _slideAnimations = _cardControllers
        .map((c) => Tween<Offset>(
              begin: const Offset(0, 0.25),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: c, curve: Curves.easeOutCubic)))
        .toList();
  }

  void _startAnimations() async {
    for (var i = 0; i < _cardControllers.length; i++) {
      await Future.delayed(Duration(milliseconds: 80 * i));
      if (mounted) _cardControllers[i].forward();
    }
  }

  @override
  void dispose() {
    for (var c in _cardControllers) {
      c.dispose();
    }
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: CustomScrollView(
        slivers: [
          _buildHeader(),
          _buildSearchBar(),
          _buildIssueLabel(filtered.length),
          _buildGrid(filtered),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return SliverToBoxAdapter(
      child: Container(
        color: AppColors.accent,
        padding: const EdgeInsets.fromLTRB(24, 56, 24, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'FAUNA',
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 8,
                    height: 1,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white.withOpacity(0.7), width: 1.5),
                  ),
                  child: Text(
                    'VOL. 1',
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 3,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Container(height: 1.5, color: Colors.white.withOpacity(0.5)),
            const SizedBox(height: 10),
            Text(
              'EL MUNDO ANIMAL — EDICIÓN ESPECIAL',
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 3,
                color: Colors.white.withOpacity(0.75),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return SliverToBoxAdapter(
      child: Container(
        color: AppColors.surface,
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.border, width: 1.5),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            children: [
              const SizedBox(width: 14),
              Icon(Icons.search, color: AppColors.warmGray, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _searchController,
                  onChanged: (v) => setState(() => _query = v),
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 14,
                    letterSpacing: 1,
                  ),
                  decoration: InputDecoration(
                    hintText: 'BUSCAR ESPECIE, HÁBITAT...',
                    hintStyle: TextStyle(
                      color: AppColors.warmGray,
                      fontSize: 12,
                      letterSpacing: 2,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              if (_query.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    _searchController.clear();
                    setState(() => _query = '');
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Icon(Icons.close, color: AppColors.warmGray, size: 16),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIssueLabel(int count) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 8),
        child: Row(
          children: [
            Container(width: 3, height: 14, color: AppColors.accent),
            const SizedBox(width: 8),
            Text(
              '$count ESPECIES'.toUpperCase(),
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 3,
                color: AppColors.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid(List<Animal> filtered) {
    if (filtered.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search_off, color: AppColors.warmGray, size: 40),
              const SizedBox(height: 12),
              Text(
                'SIN RESULTADOS',
                style: TextStyle(
                  letterSpacing: 3,
                  color: AppColors.textMuted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Magazine layout: first card is wide (featured), rest are 2-column
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            if (index == 0 && filtered.length > 0) {
              // Featured card - full width
              final animal = filtered[0];
              final globalIdx = animales.indexOf(animal);
              final safeIdx = globalIdx.clamp(0, _cardControllers.length - 1);
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FadeTransition(
                  opacity: _cardAnimations[safeIdx],
                  child: SlideTransition(
                    position: _slideAnimations[safeIdx],
                    child: _FeaturedCard(
                      animal: animal,
                      onTap: () => _openDetail(animal),
                    ),
                  ),
                ),
              );
            }
            // Two-column row
            final rowIndex = index - 1;
            final leftIdx = rowIndex * 2 + 1;
            final rightIdx = leftIdx + 1;
            if (leftIdx >= filtered.length) return const SizedBox.shrink();
            final leftAnimal = filtered[leftIdx];
            final rightAnimal =
                rightIdx < filtered.length ? filtered[rightIdx] : null;
            final leftGlobal = animales.indexOf(leftAnimal).clamp(0, _cardControllers.length - 1);
            final rightGlobal = rightAnimal != null
                ? animales.indexOf(rightAnimal).clamp(0, _cardControllers.length - 1)
                : 0;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: FadeTransition(
                      opacity: _cardAnimations[leftGlobal],
                      child: SlideTransition(
                        position: _slideAnimations[leftGlobal],
                        child: _CompactCard(
                          animal: leftAnimal,
                          onTap: () => _openDetail(leftAnimal),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: rightAnimal != null
                        ? FadeTransition(
                            opacity: _cardAnimations[rightGlobal],
                            child: SlideTransition(
                              position: _slideAnimations[rightGlobal],
                              child: _CompactCard(
                                animal: rightAnimal,
                                onTap: () => _openDetail(rightAnimal),
                              ),
                            ),
                          )
                        : const SizedBox(),
                  ),
                ],
              ),
            );
          },
          childCount: filtered.isEmpty
              ? 0
              : 1 + ((filtered.length - 1) / 2).ceil(),
        ),
      ),
    );
  }

  void _openDetail(Animal animal) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => FadeTransition(
          opacity: animation,
          child: AnimalDetailScreen(animal: animal),
        ),
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }
}

// ─── FEATURED CARD ────────────────────────────────────────────────────────────

class _FeaturedCard extends StatelessWidget {
  final Animal animal;
  final VoidCallback onTap;

  const _FeaturedCard({required this.animal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.border, width: 1),
          borderRadius: BorderRadius.circular(4),
        ),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            // Image with aspect ratio
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                animal.imagenUrl,
                fit: BoxFit.cover,
                color: Colors.black.withOpacity(0.18),
                colorBlendMode: BlendMode.darken,
              ),
            ),
            // Top badge
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                color: animal.cardColor,
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                child: Text(
                  'PORTADA',
                  style: const TextStyle(
                    fontSize: 9,
                    letterSpacing: 2.5,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            // Bottom text overlay
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(14, 32, 14, 14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.78),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      animal.nombre.toUpperCase(),
                      style: const TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      animal.descripcion,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.white.withOpacity(0.85),
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          'LEER MÁS',
                          style: const TextStyle(
                            fontSize: 10,
                            letterSpacing: 2.5,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.arrow_forward,
                            size: 12, color: Colors.white),
                      ],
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

// ─── COMPACT CARD ─────────────────────────────────────────────────────────────

class _CompactCard extends StatelessWidget {
  final Animal animal;
  final VoidCallback onTap;

  const _CompactCard({required this.animal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.border, width: 1),
          borderRadius: BorderRadius.circular(4),
        ),
        clipBehavior: Clip.hardEdge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image con AspectRatio
            AspectRatio(
              aspectRatio: 4 / 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    animal.imagenUrl,
                    fit: BoxFit.cover,
                  ),
                  // color accent dot
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: animal.cardColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Text content
            Container(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    animal.categoria.toUpperCase(),
                    style: TextStyle(
                      fontSize: 8,
                      letterSpacing: 2,
                      color: animal.cardColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    animal.nombre,
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(height: 0.5, color: AppColors.border),
                  const SizedBox(height: 5),
                  Text(
                    animal.habitat.toUpperCase(),
                    style: TextStyle(
                      fontSize: 8,
                      letterSpacing: 1.5,
                      color: AppColors.warmGray,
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

// ─── DETAIL SCREEN ────────────────────────────────────────────────────────────

class AnimalDetailScreen extends StatefulWidget {
  final Animal animal;
  const AnimalDetailScreen({super.key, required this.animal});

  @override
  State<AnimalDetailScreen> createState() => _AnimalDetailScreenState();
}

class _AnimalDetailScreenState extends State<AnimalDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.animal;
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: CustomScrollView(
        slivers: [
          // Hero image
          SliverToBoxAdapter(
            child: AspectRatio(
              aspectRatio: 4 / 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    a.imagenUrl,
                    fit: BoxFit.cover,
                    color: Colors.black.withOpacity(0.3),
                    colorBlendMode: BlendMode.darken,
                  ),
                  // Back button
                  Positioned(
                    top: 52,
                    left: 20,
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          border: Border.all(
                              color: Colors.white.withOpacity(0.2), width: 0.5),
                        ),
                        child: const Icon(Icons.arrow_back,
                            color: Colors.white, size: 20),
                      ),
                    ),
                  ),
                  // Issue tag
                  Positioned(
                    top: 54,
                    right: 20,
                    child: Container(
                      color: a.cardColor,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      child: Text(
                        a.categoria.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 10,
                          letterSpacing: 2.5,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  // Bottom overlay
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: FadeTransition(
                      opacity: _fadeAnim,
                      child: SlideTransition(
                        position: _slideAnim,
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.9),
                              ],
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'FAUNA',
                                style: TextStyle(
                                  fontSize: 10,
                                  letterSpacing: 4,
                                  color: a.cardColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                a.nombre.toUpperCase(),
                                style: const TextStyle(
                                  fontFamily: 'Georgia',
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  height: 0.95,
                                  letterSpacing: 1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: SlideTransition(
                position: _slideAnim,
                child: Container(
                  color: AppColors.surface,
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Stats row
                      _StatsRow(animal: a),
                      const SizedBox(height: 28),
                      // Divider with label
                      Row(
                        children: [
                          Container(width: 24, height: 1, color: a.cardColor),
                          const SizedBox(width: 10),
                          Text(
                            'REPORTAJE',
                            style: TextStyle(
                              fontSize: 10,
                              letterSpacing: 3,
                              color: a.cardColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Drop cap style first sentence
                      _DropCapText(text: a.detalles, color: a.cardColor),
                      const SizedBox(height: 28),
                      // Habitat callout
                      _HabitatCallout(animal: a),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── STATS ROW ────────────────────────────────────────────────────────────────

class _StatsRow extends StatelessWidget {
  final Animal animal;
  const _StatsRow({required this.animal});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatCell(
            label: 'PESO', value: animal.peso, color: animal.cardColor),
        _Divider(),
        _StatCell(
            label: 'VELOCIDAD',
            value: animal.velocidad,
            color: animal.cardColor),
        _Divider(),
        _StatCell(
            label: 'HÁBITAT',
            value: animal.habitat,
            color: animal.cardColor),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Container(width: 0.5, height: 40, color: AppColors.border,
          margin: const EdgeInsets.symmetric(horizontal: 16));
}

class _StatCell extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _StatCell(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                  fontSize: 9,
                  letterSpacing: 2.5,
                  color: color,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(value,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                  height: 1.2)),
        ],
      ),
    );
  }
}

// ─── DROP CAP TEXT ────────────────────────────────────────────────────────────

class _DropCapText extends StatelessWidget {
  final String text;
  final Color color;
  const _DropCapText({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    final firstChar = text.isNotEmpty ? text[0] : '';
    final rest = text.length > 1 ? text.substring(1) : '';
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          firstChar,
          style: TextStyle(
            fontFamily: 'Georgia',
            fontSize: 72,
            fontWeight: FontWeight.bold,
            color: color,
            height: 0.85,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            rest,
            style: TextStyle(
              fontSize: 15,
              color: AppColors.textDark.withOpacity(0.78),
              height: 1.75,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ],
    );
  }
}

// ─── HABITAT CALLOUT ──────────────────────────────────────────────────────────

class _HabitatCallout extends StatelessWidget {
  final Animal animal;
  const _HabitatCallout({required this.animal});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(color: animal.cardColor, width: 3),
        ),
        color: AppColors.border.withOpacity(0.35),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'HÁBITAT NATURAL',
            style: TextStyle(
              fontSize: 9,
              letterSpacing: 3,
              color: animal.cardColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            animal.habitat,
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${animal.nombre} habita en ${animal.habitat.toLowerCase()}, '
            'uno de los ecosistemas más importantes del planeta.',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textMuted,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
