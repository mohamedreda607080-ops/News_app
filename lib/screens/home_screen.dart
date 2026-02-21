import 'package:flutter/material.dart';
import 'package:news_app/screens/category_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.black,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.black,
        elevation:0,
        title: const Text("Home",style:TextStyle(color:Colors.white),),
        leading: InkWell(
          onTap: (){},
            child: const Icon(Icons.menu,color:Colors.white,)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: InkWell(
                onTap: (){},
              child: const Icon(Icons.search,color:Colors.white,)),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Good Morning",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              SizedBox(height: 5),
              Text(
                "Here is Some News For You",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              SizedBox(height: 20),
              CategoryCard(
                title: "General",
                image: "assets/images/general.png",
              ),
              CategoryCard(
                title: "Business",
                image: "assets/images/entertainment.png",
              ),
              CategoryCard(
                title: "Sports",
                image: "assets/images/sport.png",
              ),
              CategoryCard(
                title: "technology",
                image: "assets/images/technology.png",
              ),

            ],
          ),
        ),
      ),
    );
  }
}