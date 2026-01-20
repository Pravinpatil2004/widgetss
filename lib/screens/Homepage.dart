import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:widgetss/screens/button.dart';
import 'package:widgetss/screens/cutombox.dart';
import 'package:widgetss/screens/my_drawer.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int currentIndex = 0;
  final List<String> bannerImages = [
    "https://images.unsplash.com/photo-1504674900247-0877df9cc836",
    "https://images.unsplash.com/photo-1540189549336-e6e99c3679fe",
    "https://images.unsplash.com/photo-1565299624946-b28f40a0ae38",
    "https://images.unsplash.com/photo-1551218808-94e220e084d2",
    "https://images.unsplash.com/photo-1600891964599-f61ba0e24092",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Zomato",
          style: TextStyle(color: Colors.white, fontSize: 30),
        ),
        backgroundColor: Colors.red,
        
      ),
     drawer: myDrawer(context),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Fav",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),

      body: ListView(
        children: [
          CarouselSlider(
            options: CarouselOptions(height: 250.0, autoPlay: true),
            items: bannerImages.map((i) {
              return Builder(
                builder: (BuildContext context) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        image: DecorationImage(
                          image: NetworkImage(i),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          ),
         SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child:Column(
            children: [
              SizedBox(height: 10,),
              CustomBox(context),
              SizedBox(height: 10,),
              CustomBox(context),

              SizedBox(height: 10,),
              CustomBox(context),
              SizedBox(height: 10,),
              CustomBox(context),
              SizedBox(height: 10,),
              CustomBox(context),
              SizedBox(height: 10,),
              CustomBox(context),

              SizedBox(height: 10,),
              CustomBox(context),
              SizedBox(height: 10,),
              CustomBox(context),
              
              
            ],
          )    ,

         )
              

        ],
        
        
      ),
      
    );
    
  }
}
