import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';

void main() {
  runApp(const assignment4());
}

class assignment4 extends StatelessWidget {
  const assignment4({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: animalGallery(),
    );
  }
}

class animalGallery extends StatefulWidget {
  const animalGallery({super.key});

  @override
  State<animalGallery> createState() => _animalGalleryState();
}

class _animalGalleryState extends State<animalGallery> {
  late CarouselSliderController controller;
  int currentIndex = 0;

  final List<String> animals = [
    "Bengal Tiger",
    "African Lion",
    "Grey Wolf",
    "Snow Leopard",
    "Wild Elephant",
  ];

  final List<String> images = [
    //Tiger Image
    "https://images.unsplash.com/photo-1615474286632-e31ac3633d58?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTR8fEJlbmdhbCUyMFRpZ2VyfGVufDB8fDB8fHww",
    //Lion Image
    "https://plus.unsplash.com/premium_photo-1669725687221-6fe12c2da6b1?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8QWZyaWNhbiUyMExpb258ZW58MHx8MHx8fDA%3D",
    //Wolf Image
    "https://plus.unsplash.com/premium_photo-1661890071978-6c80f92c7fdf?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8R3JleSUyMFdvbGZ8ZW58MHx8MHx8fDA%3D",
    //Snow Leopard Image
    "https://images.unsplash.com/photo-1639231554431-ebce02bdeacc?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8U25vdyUyMExlb3BhcmR8ZW58MHx8MHx8fDA%3D",
    //Elephant Image
    "https://images.unsplash.com/photo-1575187105891-be9b5d30cecd?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Nnx8V2lsZCUyMEVsZXBoYW50fGVufDB8fDB8fHww",
  ];

  @override
  void initState() {
    super.initState();
    controller = CarouselSliderController();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> dots = [];

    for (int i = 0; i < images.length; i++) {
      dots.add(
        GestureDetector(
          onTap: () {
            controller.animateToPage(
              i,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          },
          child: Container(
            width: currentIndex == i ? 13 : 7,
            height: 7,
            margin: const EdgeInsets.symmetric(horizontal: 3.5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: currentIndex == i
                  ? Colors.white
                  : Colors.white.withOpacity(0.5),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        leading: const Icon(Icons.menu),
        title: const Text(
          "Wild animals",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 19,
          ),
        ),
        centerTitle: true,
        elevation: 3,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  CarouselSlider(
                    items: images.map((img) {
                      return Container(
                        width: double.infinity,
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.35),
                              blurRadius: 9,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: CachedNetworkImage(
                            imageUrl: img,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              color: Colors.grey.shade300,
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.broken_image, size: 50),
                          ),
                        ),
                      );
                    }).toList(),
                    carouselController: controller,
                    options: CarouselOptions(
                      height: 380,
                      enlargeCenterPage: true,
                      autoPlay: true,
                      aspectRatio: 16 / 9,
                      viewportFraction: 0.88,
                      enableInfiniteScroll: true,
                      autoPlayAnimationDuration: const Duration(
                        milliseconds: 750,
                      ),
                      onPageChanged: (index, reason) {
                        setState(() {
                          currentIndex = index;
                        });
                      },
                    ),
                  ),

                  Positioned(
                    left: 6,
                    child: CircleAvatar(
                      backgroundColor: Colors.white.withOpacity(0.85),
                      radius: 24,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_ios, size: 19),
                        onPressed: () {
                          controller.previousPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
                    ),
                  ),

                  Positioned(
                    right: 6,
                    child: CircleAvatar(
                      backgroundColor: Colors.white.withOpacity(0.85),
                      radius: 24,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_forward_ios, size: 19),
                        onPressed: () {
                          controller.nextPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 14,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.45),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: dots,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Text(
                animals[currentIndex],
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
