import 'package:app/screens/home_screen/widgets/banner_indicator.dart';
import 'package:app/screens/home_screen/widgets/banner_widget.dart';
import 'package:app/screens/home_screen/widgets/card_widget.dart';
import 'package:app/screens/home_screen/widgets/category_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentPage = 0;

  // 2. Aapki banners ki list
  List<String> banner = [
    'assets/images/banner1.jpg',
    'assets/images/banner2.jpg',
    'assets/images/banner3.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leadingWidth: 60,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Image.asset('assets/images/logo.png'),
        ),
        title: const Text(
          'Ecommerce',
          style: TextStyle(fontWeight: FontWeight.w400),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Badge(
              label: Text('12', style: TextStyle(fontSize: 13)),
              backgroundColor: Colors.orangeAccent,
              child: Icon(CupertinoIcons.bell, size: 30),
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          Column(
            children: [
              // Search bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Card(
                  margin: const EdgeInsets.symmetric(vertical: 20),
                  color: Colors.white,
                  child: const ListTile(
                    title: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w300,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                    leading: Icon(
                      CupertinoIcons.search,
                      size: 30,
                      color: Colors.grey,
                    ),
                    trailing: Icon(
                      CupertinoIcons.sort_down,
                      size: 30,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),

              // 3. PageView.builder (List se banners uthane ke liye)
              SizedBox(
                height: 150,
                child: PageView.builder(
                  itemCount: banner.length, // List ki lambai
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage =
                          index; // Jaise hi slide ho, number update kar do
                    });
                  },
                  itemBuilder: (context, index) {
                    return BannerWidget(img: banner[index]);
                  },
                ),
              ),

              const SizedBox(height: 15), // Thori space di
              // 4. Aapka Indicator Widget
              AnimatedContainer(
                duration: Duration(milliseconds: 500),
                child: BannerIndicator(
                  itemCount: banner.length,
                  currIndex: _currentPage,
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: ListTile(
                  title: Text(
                    'Categories',
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  trailing: Text(
                    'Show all',
                    style: TextStyle(color: Colors.indigo, fontSize: 12),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    spacing: 11,
                    children: [
                      CategoryWidget(
                        catImage: 'icon1',
                        catTitle: 'Beauty',
                        color: Colors.pink.shade500,
                      ),
                      CategoryWidget(
                        catImage: 'icon2',
                        catTitle: 'Beauty',
                        color: Colors.orange.shade500,
                      ),
                      CategoryWidget(
                        catImage: 'icon3',
                        catTitle: 'Beauty',
                        color: Colors.grey.shade500,
                      ),
                      CategoryWidget(
                        catImage: 'icon4',
                        catTitle: 'Beauty',
                        color: Colors.purple.shade500,
                      ),
                      CategoryWidget(
                        catImage: 'icon5',
                        catTitle: 'Beauty',
                        color: Colors.indigo.shade500,
                      ),
                      CategoryWidget(
                        catImage: 'icon6',
                        catTitle: 'Beauty',
                        color: Colors.red.shade300,
                      ),
                      CategoryWidget(
                        catImage: 'icon3',
                        catTitle: 'Beauty',
                        color: Colors.green.shade300,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),
              ListTile(
                title: Text(
                  'Products',
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                trailing: Text(
                  'Show all',
                  style: TextStyle(color: Colors.indigo, fontSize: 12),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(15),
                child: GridView.count(
                  childAspectRatio: 0.80,
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  mainAxisSpacing: 5,
                  crossAxisSpacing: 5,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    CardWidget(
                      cardImag: 'img1',
                      cardTitle: 'Women\'s Floral Print Summer Dress',
                      cardColor: Colors.green.shade100,
                      cardPrice: 8000,
                    ),CardWidget(
                      cardImag: 'img2',
                      cardTitle: 'Women\'s Floral Print Summer Dress',
                      cardColor: Colors.pink.shade200,
                      cardPrice: 5000,
                    ),CardWidget(
                      cardImag: 'img3',
                      cardTitle: 'Women\'s Floral Print Summer Dress',
                      cardColor: Colors.green.shade200,
                      cardPrice: 4000,
                    ),CardWidget(
                      cardImag: 'img4',
                      cardTitle: 'Women\'s Floral Print Summer Dress',
                      cardColor: Colors.orange.shade500,
                      cardPrice: 10000,
                    ),CardWidget(
                      cardImag: 'img5',
                      cardTitle: 'Women\'s Floral Print Summer Dress',
                      cardColor: Colors.indigo.shade100,
                      cardPrice: 4000,
                    ),CardWidget(
                      cardImag: 'img6',
                      cardTitle: 'Women\'s Floral Print Summer Dress',
                      cardColor: Colors.grey.shade300,
                      cardPrice: 4000,
                    ),CardWidget(
                      cardImag: 'img7',
                      cardTitle: 'Women\'s Floral Print Summer Dress',
                      cardColor: Colors.red.shade400,
                      cardPrice: 4000,
                    ),CardWidget(
                      cardImag: 'img8',
                      cardTitle: 'Women\'s Floral Print Summer Dress',
                      cardColor: Colors.amberAccent,
                      cardPrice: 4000,
                    ),CardWidget(
                      cardImag: 'img9',
                      cardTitle: 'Women\'s Floral Print Summer Dress',
                      cardColor: Colors.pink.shade50,
                      cardPrice: 4000,
                    ),CardWidget(
                      cardImag: 'img10',
                      cardTitle: 'Women\'s Floral Print Summer Dress',
                      cardColor: Colors.blueGrey,
                      cardPrice: 4000,
                    ),CardWidget(
                      cardImag: 'img11',
                      cardTitle: 'Women\'s Floral Print Summer Dress',
                      cardColor: Colors.amberAccent,
                      cardPrice: 4000,
                    ),CardWidget(
                      cardImag: 'img12',
                      cardTitle: 'Women\'s Floral Print Summer Dress',
                      cardColor: Colors.lightBlue,
                      cardPrice: 4000,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
