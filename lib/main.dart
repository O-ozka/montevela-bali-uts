
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'maps_screen.dart';
import 'profile_screen.dart';

void main() {
  runApp(const MontevelaApp());
}

// =====================================================
// MAIN APP
// =====================================================

class MontevelaApp extends StatelessWidget {
  const MontevelaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Montevela Bali',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF0ECE1),
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF288080),
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

// =====================================================
// HOME PAGE
// =====================================================

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const Color primaryColor = Color(0xFF288080);
  static const Color secondaryColor = Color(0xFF505250);
  static const Color backgroundColor = Color(0xFFF0ECE1);
  static const Color textColor = Color(0xFF202020);

  int selectedIndex = 0;

  // Carousel Images
  final List<String> carouselImages = [
    'assets/images/carousel/bali_1.jpg',
    'assets/images/carousel/bali_2.jpg',
    'assets/images/carousel/bali_3.jpg',
    'assets/images/carousel/bali_4.jpg',
  ];

  // Experience Data
  final List<Map<String, String>> experiences = [
    {
      'title': 'Glamping Experience',
      'description': 'A peaceful escape with mountain and lake views.',
      'image': 'assets/images/cards/glamping.jpg',
    },
    {
      'title': 'Villa Experience',
      'description': 'Experience comfort and privacy in Bali.',
      'image': 'assets/images/cards/villa.jpg',
    },
    {
      'title': 'Cruise Experience',
      'description': 'Discover the beauty of Nusa Penida.',
      'image': 'assets/images/cards/cruise.jpg',
    },
  ];

  // Property Data
  final List<Map<String, String>> recommendedProperties = [
    {
      'name': 'Montevela Glamping Kintamani',
      'location': 'Kintamani, Bali',
      'category': 'GLAMPING',
      'image': 'assets/images/cards/glamping.jpg',
    },
    {
      'name': 'Montevela Villa Kuta Bali',
      'location': 'Legian, Kuta, Bali',
      'category': 'VILLA',
      'image': 'assets/images/cards/villa.jpg',
    },
    {
      'name': 'Ray Fish by Montevela',
      'location': 'Sanur - Nusa Penida',
      'category': 'CRUISE',
      'image': 'assets/images/cards/cruise.jpg',
    },
  ];

  // Image with fallback
  Widget buildAssetImage(
    String path, {
    BoxFit fit = BoxFit.cover,
  }) {
    return Image.asset(
      path,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: const Color(0xFFE2DED2),
          child: const Center(
            child: Icon(
              Icons.image_outlined,
              color: primaryColor,
              size: 40,
            ),
          ),
        );
      },
    );
  }

  // Temporary navigation
  
  
  void handleNavigation(int index) {
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ExploreScreen(),
        ),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const MapsScreen(),
        ),
      );
    } else if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileScreen(
            onLogout: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => const LoginScreen(),
                ),
                (route) => false,
              );
            },
          ),
        ),
      );
    }
  }



  // Experience Detail Preview
  void openExperience(int index) {
    final experience = experiences[index];

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ExperiencePreviewPage(
          title: experience['title']!,
          description: experience['description']!,
          image: experience['image']!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // =================================================
      // BODY
      // =================================================

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 22,
              vertical: 18,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'MONTEVELA',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2.5,
                            color: primaryColor,
                          ),
                        ),
                        Text(
                          'B A L I',
                          style: TextStyle(
                            fontSize: 10,
                            letterSpacing: 2,
                            color: secondaryColor,
                          ),
                        ),
                      ],
                    ),

                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.65),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {
                          handleNavigation(3);
                        },
                        icon: const Icon(
                          Icons.person_outline_rounded,
                          color: primaryColor,
                          size: 25,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 34),

                // WELCOME SECTION
                const Text(
                  'DISCOVER YOUR ESCAPE',
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 2.5,
                    fontWeight: FontWeight.w600,
                    color: primaryColor,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Experience Bali,\nBeyond Ordinary.',
                  style: TextStyle(
                    fontSize: 30,
                    height: 1.25,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Experience the beauty of nature and comfort '
                  'with Montevela Bali.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: secondaryColor,
                  ),
                ),

                const SizedBox(height: 28),

                // CAROUSEL
                CarouselSlider.builder(
                  itemCount: carouselImages.length,
                  itemBuilder: (
                    context,
                    index,
                    pageViewIndex,
                  ) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: SizedBox(
                        width: double.infinity,
                        child: buildAssetImage(
                          carouselImages[index],
                        ),
                      ),
                    );
                  },
                  options: CarouselOptions(
                    height: 215,
                    viewportFraction: 0.94,
                    autoPlay: true,
                    autoPlayInterval:
                        const Duration(seconds: 4),
                    enlargeCenterPage: true,
                    enlargeFactor: 0.12,
                  ),
                ),

                const SizedBox(height: 36),

                // EXPLORE SECTION
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Explore Our Experience',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        handleNavigation(1);
                      },
                      child: const Text(
                        'See All',
                        style: TextStyle(
                          color: primaryColor,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                const Text(
                  'Find your perfect escape with us.',
                  style: TextStyle(
                    fontSize: 13,
                    color: secondaryColor,
                  ),
                ),

                const SizedBox(height: 18),

                // CARD SWIPER
                SizedBox(
                  height: 330,
                  child: CardSwiper(
                    cardsCount: experiences.length,
                    numberOfCardsDisplayed:
                        experiences.length,
                    backCardOffset: const Offset(0, 28),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    cardBuilder: (
                      context,
                      index,
                      percentThresholdX,
                      percentThresholdY,
                    ) {
                      final experience = experiences[index];

                      return GestureDetector(
                        onTap: () {
                          openExperience(index);
                        },
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(22),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              buildAssetImage(
                                experience['image']!,
                              ),

                              Container(
                                decoration:
                                    const BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black87,
                                    ],
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 22,
                                right: 22,
                                bottom: 25,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      experience['title']!,
                                      style: const TextStyle(
                                        fontSize: 23,
                                        fontWeight:
                                            FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),

                                    const SizedBox(height: 8),

                                    Text(
                                      experience[
                                          'description']!,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        height: 1.5,
                                        color: Colors.white,
                                      ),
                                    ),

                                    const SizedBox(height: 12),

                                    const Row(
                                      children: [
                                        Text(
                                          'Discover More',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight:
                                                FontWeight.w600,
                                            fontSize: 12,
                                          ),
                                        ),
                                        SizedBox(width: 8),
                                        Icon(
                                          Icons.arrow_forward,
                                          color: Colors.white,
                                          size: 15,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 36),

                // RECOMMENDED EXPERIENCE
                const Text(
                  'Our Destinations',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Discover our exclusive experiences in Bali.',
                  style: TextStyle(
                    fontSize: 13,
                    color: secondaryColor,
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  height: 245,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: recommendedProperties.length,
                    itemBuilder: (context, index) {
                      final property =
                          recommendedProperties[index];

                      return Container(
                        width: 220,
                        margin: const EdgeInsets.only(
                          right: 15,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(18),
                        ),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius:
                                  const BorderRadius.vertical(
                                top: Radius.circular(18),
                              ),
                              child: SizedBox(
                                height: 135,
                                width: double.infinity,
                                child: buildAssetImage(
                                  property['image']!,
                                ),
                              ),
                            ),

                            Padding(
                              padding:
                                  const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    property['category']!,
                                    style: const TextStyle(
                                      fontSize: 9,
                                      letterSpacing: 1.5,
                                      color: primaryColor,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  Text(
                                    property['name']!,
                                    maxLines: 1,
                                    overflow:
                                        TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight:
                                          FontWeight.w600,
                                      color: textColor,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.location_on_outlined,
                                        color: secondaryColor,
                                        size: 13,
                                      ),
                                      const SizedBox(width: 3),
                                      Expanded(
                                        child: Text(
                                          property['location']!,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: secondaryColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 30),

                // FOOTER
                const Center(
                  child: Column(
                    children: [
                      Text(
                        'MONTEVELA BALI',
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 3,
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Discover Your Escape',
                        style: TextStyle(
                          fontSize: 11,
                          color: secondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),

      // =================================================
      // BOTTOM NAVIGATION
      // =================================================

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: handleNavigation,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: primaryColor,
        unselectedItemColor: secondaryColor,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            activeIcon: Icon(Icons.explore_rounded),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            activeIcon: Icon(Icons.map_rounded),
            label: 'Maps',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// =====================================================
// TEMPORARY EXPERIENCE PREVIEW
// =====================================================

class ExperiencePreviewPage extends StatelessWidget {
  final String title;
  final String description;
  final String image;

  const ExperiencePreviewPage({
    super.key,
    required this.title,
    required this.description,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0ECE1),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF0ECE1),
        title: const Text(
          'Experience',
          style: TextStyle(
            color: Color(0xFF288080),
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFF288080),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                image,
                width: double.infinity,
                height: 240,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 240,
                    color: const Color(0xFFE2DED2),
                    child: const Center(
                      child: Icon(
                        Icons.image_outlined,
                        size: 45,
                        color: Color(0xFF288080),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF202020),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: const TextStyle(
                fontSize: 15,
                height: 1.6,
                color: Color(0xFF505250),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// =====================================================
// SPLASH SCREEN
// =====================================================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0ECE1),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.landscape_outlined,
              size: 65,
              color: Color(0xFF288080),
            ),

            const SizedBox(height: 20),

            const Text(
              'MONTEVELA',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                letterSpacing: 5,
                color: Color(0xFF288080),
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'B A L I',
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 5,
                color: Color(0xFF505250),
              ),
            ),

            const SizedBox(height: 18),

            const Text(
              'Discover Your Escape',
              style: TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Color(0xFF505250),
              ),
            ),

            const SizedBox(height: 45),

            const SizedBox(
              width: 25,
              height: 25,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Color(0xFF288080),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// LOGIN SCREEN
// =====================================================

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isPasswordVisible = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() {
    if (_formKey.currentState!.validate()) {

      // Login sementara untuk demonstrasi UTS.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomePage(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0ECE1),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 35,
          ),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const SizedBox(height: 30),

                // BRAND
                const Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.landscape_outlined,
                        size: 55,
                        color: Color(0xFF288080),
                      ),

                      SizedBox(height: 12),

                      Text(
                        'MONTEVELA',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 3,
                          color: Color(0xFF288080),
                        ),
                      ),

                      Text(
                        'B A L I',
                        style: TextStyle(
                          fontSize: 10,
                          letterSpacing: 4,
                          color: Color(0xFF505250),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 65),

                const Text(
                  'Welcome Back',
                  style: TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF202020),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Sign in to continue your journey with Montevela.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Color(0xFF505250),
                  ),
                ),

                const SizedBox(height: 35),

                // EMAIL
                const Text(
                  'Email Address',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF202020),
                  ),
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,

                  decoration: InputDecoration(
                    hintText: 'Enter your email',
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                      color: Color(0xFF288080),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email tidak boleh kosong';
                    }

                    if (!RegExp(
                      r'^[^@]+@[^@]+\.[^@]+$',
                    ).hasMatch(value.trim())) {
                      return 'Format email tidak valid';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 22),

                // PASSWORD
                const Text(
                  'Password',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF202020),
                  ),
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: passwordController,
                  obscureText: !isPasswordVisible,

                  decoration: InputDecoration(
                    hintText: 'Enter your password',

                    prefixIcon: const Icon(
                      Icons.lock_outline,
                      color: Color(0xFF288080),
                    ),

                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: const Color(0xFF505250),
                      ),

                      onPressed: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                    ),

                    filled: true,
                    fillColor: Colors.white,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password tidak boleh kosong';
                    }

                    if (value.length < 6) {
                      return 'Password minimal 6 karakter';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 32),

                // LOGIN BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(
                    onPressed: login,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF288080),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    child: const Text(
                      'LOGIN',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // REGISTER LINK
                Center(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account? ",
                        style: TextStyle(
                          color: Color(0xFF505250),
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const RegisterScreen(),
                            ),
                          );
                        },

                        child: const Text(
                          'Register',
                          style: TextStyle(
                            color: Color(0xFF288080),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                const Center(
                  child: Text(
                    'Discover Your Escape',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF505250),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =====================================================
// REGISTER SCREEN
// =====================================================

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isPasswordVisible = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void register() {
    if (_formKey.currentState!.validate()) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Registration berhasil! Silakan login.',
          ),
          backgroundColor: Color(0xFF288080),
        ),
      );

      Navigator.pop(context);
    }
  }

  InputDecoration inputDecoration(
    String hint,
    IconData icon,
  ) {
    return InputDecoration(
      hintText: hint,

      prefixIcon: Icon(
        icon,
        color: const Color(0xFF288080),
      ),

      filled: true,
      fillColor: Colors.white,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0ECE1),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF0ECE1),
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Color(0xFF288080),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 15,
          ),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  'Create Account',
                  style: TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF202020),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Join Montevela and discover your next escape.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Color(0xFF505250),
                  ),
                ),

                const SizedBox(height: 30),

                // NAME
                const Text(
                  'Full Name',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 9),

                TextFormField(
                  controller: nameController,
                  decoration: inputDecoration(
                    'Enter your full name',
                    Icons.person_outline,
                  ),

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama tidak boleh kosong';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // EMAIL
                const Text(
                  'Email Address',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 9),

                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,

                  decoration: inputDecoration(
                    'Enter your email',
                    Icons.email_outlined,
                  ),

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email tidak boleh kosong';
                    }

                    if (!RegExp(
                      r'^[^@]+@[^@]+\.[^@]+$',
                    ).hasMatch(value.trim())) {
                      return 'Format email tidak valid';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // PASSWORD
                const Text(
                  'Password',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 9),

                TextFormField(
                  controller: passwordController,
                  obscureText: !isPasswordVisible,

                  decoration: inputDecoration(
                    'Create a password',
                    Icons.lock_outline,
                  ).copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),

                      onPressed: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                    ),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password tidak boleh kosong';
                    }

                    if (value.length < 6) {
                      return 'Password minimal 6 karakter';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // CONFIRM PASSWORD
                const Text(
                  'Confirm Password',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 9),

                TextFormField(
                  controller: confirmPasswordController,
                  obscureText: true,

                  decoration: inputDecoration(
                    'Confirm your password',
                    Icons.lock_outline,
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Konfirmasi password wajib diisi';
                    }

                    if (value != passwordController.text) {
                      return 'Password tidak cocok';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 32),

                // REGISTER BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(
                    onPressed: register,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF288080),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    child: const Text(
                      'CREATE ACCOUNT',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Center(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      const Text(
                        'Already have an account? ',
                        style: TextStyle(
                          color: Color(0xFF505250),
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },

                        child: const Text(
                          'Login',
                          style: TextStyle(
                            color: Color(0xFF288080),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =====================================================
// EXPLORE SCREEN
// =====================================================

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const Color primaryColor = Color(0xFF288080);
  static const Color backgroundColor = Color(0xFFF0ECE1);
  static const Color textColor = Color(0xFF202020);
  static const Color secondaryColor = Color(0xFF505250);

  int selectedCategory = 0;

  final List<String> categories = [
    'All',
    'Glamping',
    'Villa',
    'Cruise',
  ];

  final List<Map<String, dynamic>> properties = [
    {
      'name': 'Montevela Glamping Kintamani',
      'category': 'Glamping',
      'location': 'Kintamani, Bangli, Bali',
      'description':
          'Glamping with mountain and lake view.',
      'price': 'Rp600.000 - Rp1.300.000',
      'image': 'assets/images/cards/glamping.jpg',
    },
    {
      'name': 'Montevela Villa Kuta Bali',
      'category': 'Villa',
      'location': 'Legian, Kuta, Bali',
      'description':
          'Modern villa for Company Gathering, Executive Retreat, Meeting, and Family Stay.',
      'price': 'Rp4.000.000 - Rp6.000.000',
      'image': 'assets/images/cards/villa.jpg',
    },
    {
      'name': 'Ray Fish by Montevela',
      'category': 'Cruise',
      'location': 'Sanur - Nusa Penida, Bali',
      'description':
          'Explore the beauty of Nusa Penida with our cruise experience.',
      'price': 'Mulai Rp300.000',
      'image': 'assets/images/cards/cruise.jpg',
    },
  ];

  List<Map<String, dynamic>> get filteredProperties {
    if (selectedCategory == 0) {
      return properties;
    }

    return properties
        .where((property) =>
            property['category'] == categories[selectedCategory])
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: primaryColor,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Explore Montevela',
          style: TextStyle(
            color: primaryColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 15,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Find Your Perfect Escape',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Discover exclusive stays and unforgettable experiences with Montevela Bali.',
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: secondaryColor,
              ),
            ),

            const SizedBox(height: 25),

            // CATEGORY FILTER
            const Text(
              'Categories',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 42,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final isSelected =
                      selectedCategory == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? primaryColor
                            : Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Text(
                        categories[index],
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : secondaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 28),

            // PROPERTY LIST
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Our Experiences',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
                Text(
                  '${filteredProperties.length} Experiences',
                  style: const TextStyle(
                    fontSize: 12,
                    color: secondaryColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            ...filteredProperties.map((property) {
              return Container(
                margin: const EdgeInsets.only(bottom: 22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    // PROPERTY IMAGE
                    ClipRRect(
                      borderRadius:
                          const BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                      child: Image.asset(
                        property['image'],
                        height: 190,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder:
                            (context, error, stackTrace) {
                          return Container(
                            height: 190,
                            color: const Color(0xFFE2DED2),
                            child: const Center(
                              child: Icon(
                                Icons.image_outlined,
                                size: 45,
                                color: primaryColor,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          // CATEGORY
                          Text(
                            property['category'].toString().toUpperCase(),
                            style: const TextStyle(
                              fontSize: 10,
                              letterSpacing: 2,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),

                          const SizedBox(height: 8),

                          // NAME
                          Text(
                            property['name'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),

                          const SizedBox(height: 8),

                          // LOCATION
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 16,
                                color: secondaryColor,
                              ),
                              const SizedBox(width: 5),
                              Expanded(
                                child: Text(
                                  property['location'],
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: secondaryColor,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          Text(
                            property['description'],
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              height: 1.5,
                              color: secondaryColor,
                            ),
                          ),

                          const SizedBox(height: 15),

                          // PRICE AND BUTTON
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'PRICE INFORMATION',
                                      style: TextStyle(
                                        fontSize: 9,
                                        letterSpacing: 1,
                                        color: secondaryColor,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      property['price'],
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 8),

                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          PropertyDetailScreen(
                                        property: property,
                                      ),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryColor,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Text(
                                  'View Details',
                                  style: TextStyle(fontSize: 11),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// PROPERTY DETAIL SCREEN - TEMPORARY
// =====================================================

class PropertyDetailScreen extends StatelessWidget {
  final Map<String, dynamic> property;

  const PropertyDetailScreen({
    super.key,
    required this.property,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0ECE1),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF0ECE1),
        elevation: 0,
        title: const Text(
          'Experience Details',
          style: TextStyle(
            color: Color(0xFF288080),
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFF288080),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Image.asset(
              property['image'],
              height: 260,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    property['category'].toString().toUpperCase(),
                    style: const TextStyle(
                      letterSpacing: 2,
                      color: Color(0xFF288080),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    property['name'],
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF202020),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: Color(0xFF288080),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          property['location'],
                          style: const TextStyle(
                            color: Color(0xFF505250),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'About This Experience',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    property['description'],
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.7,
                      color: Color(0xFF505250),
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Price Information',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    property['price'],
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF288080),
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    'More information about this experience will be available soon.',
                    style: TextStyle(
                      color: Color(0xFF505250),
                      fontStyle: FontStyle.italic,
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

