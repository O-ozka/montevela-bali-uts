
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

void main() {
  runApp(const MontevelaApp());
}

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
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Warna branding Montevela
  static const Color primaryColor = Color(0xFF288080);
  static const Color secondaryColor = Color(0xFF505250);
  static const Color backgroundColor = Color(0xFFF0ECE1);
  static const Color textColor = Color(0xFF202020);

  // Data Carousel
  final List<String> carouselImages = const [
    'assets/images/carousel/bali_1.jpg',
    'assets/images/carousel/bali_2.jpg',
    'assets/images/carousel/bali_3.jpg',
    'assets/images/carousel/bali_4.jpg',
  ];

  // Data Card Swiper
  final List<Map<String, String>> experiences = const [
    {
      'title': 'Glamping Experience',
      'description': 'Enjoy a peaceful stay surrounded by nature.',
      'image': 'assets/images/cards/glamping.jpg',
    },
    {
      'title': 'Villa Experience',
      'description': 'Experience comfort and privacy in Bali.',
      'image': 'assets/images/cards/villa.jpg',
    },
    {
      'title': 'Cruise Experience',
      'description': 'Discover unforgettable ocean adventures.',
      'image': 'assets/images/cards/cruise.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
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
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                            color: primaryColor,
                          ),
                        ),
                        Text(
                          'BALI',
                          style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 4,
                            color: secondaryColor,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.account_circle_outlined,
                      color: primaryColor,
                      size: 32,
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // WELCOME SECTION
                const Text(
                  'Discover Your Escape',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Experience the beauty of nature and comfort '
                  'with Montevela Bali.',
                  style: TextStyle(
                    fontSize: 14,
                    color: secondaryColor,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 24),

                // CAROUSEL SLIDER
                CarouselSlider.builder(
                  itemCount: carouselImages.length,
                  itemBuilder: (context, index, pageViewIndex) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        carouselImages[index],
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                  options: CarouselOptions(
                    height: 210,
                    viewportFraction: 0.92,
                    autoPlay: true,
                    autoPlayInterval: const Duration(seconds: 4),
                    enlargeCenterPage: true,
                    enlargeFactor: 0.12,
                  ),
                ),

                const SizedBox(height: 32),

                // EXPLORE SECTION
                const Text(
                  'Explore Our Experience',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Find your perfect escape with us.',
                  style: TextStyle(
                    fontSize: 14,
                    color: secondaryColor,
                  ),
                ),

                const SizedBox(height: 20),

                // FLUTTER CARD SWIPER
                SizedBox(
                  height: 350,
                  child: CardSwiper(
                    cardsCount: experiences.length,
                    numberOfCardsDisplayed: experiences.length,
                    backCardOffset: const Offset(0, 35),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 10,
                    ),
                    cardBuilder: (
                      context,
                      index,
                      percentThresholdX,
                      percentThresholdY,
                    ) {
                      final experience = experiences[index];

                      return ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset(
                              experience['image']!,
                              fit: BoxFit.cover,
                            ),

                            Container(
                              decoration: const BoxDecoration(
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
                              left: 20,
                              right: 20,
                              bottom: 25,
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    experience['title']!,
                                    style: const TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  Text(
                                    experience['description']!,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.white,
                                      height: 1.4,
                                    ),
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

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
