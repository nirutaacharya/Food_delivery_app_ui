import 'package:flutter/material.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    Size _deviceSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        // leading: Icon(Icons.man),
        title: Container(
          height: 40,
          width: 150,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(100),
          ),
          child: Center(
            child: Text(
              "Burgers Story",
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.read_more_sharp)),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 12),
          Stack(
            children: [
              Center(
                child: Container(
                  height: 230,
                  width: 230,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage("assets/download.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 120,
                left: 120,
                child: Container(
                  height: 40,
                  width: 80,
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        spreadRadius: 0,
                        offset: Offset(2, 2),
                        blurRadius: 5,
                        // blurStyle: BlurStyle.,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.remove, size: 18),
                      Text(
                        "1",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      Icon(Icons.add, size: 18),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            "Tomato Pasta -\$12.35",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),

          SizedBox(height: 8),
          Text(
            "Italian pasta with tomatoes, provencal\nherbs and basil",
            style: TextStyle(fontSize: 13, height: 1.2),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 10),
          Text(
            "🔥 380.13 cal",
            style: TextStyle(fontSize: 13, height: 1.2),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(radius: 2, backgroundColor: Colors.grey[400]),
              SizedBox(width: 5),
              CircleAvatar(radius: 4, backgroundColor: Colors.orange[600]),
              SizedBox(width: 5),

              CircleAvatar(radius: 2.5, backgroundColor: Colors.grey[400]),
              SizedBox(width: 5),

              CircleAvatar(radius: 2.5, backgroundColor: Colors.grey[400]),
            ],
          ),
          SizedBox(height: 20),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  ListTile(
                    title: Text(
                      "4 Items in Cart",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    trailing: Text(
                      "\$46.98",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Divider(),
                  ListTile(
                    title: Text("📍745 Lincoln PI"),
                    trailing: Text(
                      "...5491",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Divider(),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      floatingActionButton: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: FloatingActionButton.extended(
          backgroundColor: Colors.orange[600],
          foregroundColor: Colors.white,
          extendedPadding: EdgeInsets.symmetric(horizontal: _deviceSize.width),
          onPressed: () {},
          label: Text("Order"),
        ),
      ),
    );
  }
}
