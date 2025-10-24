import 'package:flutter/material.dart';
import 'package:flutter_application_2/widgets/image.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter_application_2/widgets/image2.dart';
import 'package:flutter_application_2/widgets/offers.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

List<CustomImage> images = [
  CustomImage(
    image: 'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=400&h=300&fit=crop',
    text: 'Premium Laptop Collection',
  ),
  CustomImage(
    image: 'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?w=400&h=300&fit=crop',
    text: 'Professional Workspace',
  ),
  CustomImage(
    image: 'https://images.unsplash.com/photo-1500673922987-e212871fec22?w=400&h=300&fit=crop',
    text: 'Ambient Lighting',
  ),
];


class _ProductsPageState extends State<ProductsPage> {
  List<CustomImage2> Products=[
  CustomImage2(title: "MacBook Pro 16\"", image: "https://images.unsplash.com/photo-1488590528505-98d2b5aba04b?w=300&h=200&fit=crop", price: 2399),
   CustomImage2(title: "Wireless Headphones", image: "https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?w=300&h=200&fit=crop", price: 299),
    CustomImage2(title: "Smart Watch", image: "https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=300&h=200&fit=crop", price: 399),
  CustomImage2(title: "Designer Backpack", image: "https://images.unsplash.com/photo-1500673922987-e212871fec22?w=300&h=200&fit=crop", price: 129),
   CustomImage2(title: "Premium Keyboard", image: "https://images.unsplash.com/photo-1649972904349-6e44c42644a7?w=300&h=200&fit=crop", price: 199),
    CustomImage2(title: "Wireless Mouse", image: "https://images.unsplash.com/photo-1582562124811-c09040d0a901?w=300&h=200&fit=crop", price: 79),




];
List<Offers> offer =[
  Offers(title: '50% Off Electronics', subtitle: 'Limited time offer on all tech gadgets', badge: '50% OFF', ),
   Offers(title: 'Free Shipping Weekend', subtitle: 'No delivery charges on orders above 50', badge: 'FREE SHIP', ),
    Offers(title: 'Buy 2 Get 1 Free', subtitle: 'On selected accessories and peripherals', badge: 'B2G1', ),
     Offers(title: 'Student Discount', subtitle: 'Extra 20% off with valid student ID', badge: '20% OFF', ),
      Offers(title: 'Bundle Deals', subtitle: 'Save more when you buy complete setups', badge: 'BUNDLE', ),
];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Header with gradient
            Container(
              height: 85,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF4F46E5), // First color
                    Color(0xFF9333EA), // Second color
                  ],
                ),
              ),
              child: Center(
                child: Text(
                  'Our Products',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 45,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            
            // Featured Products Title
            Text(
              'Featured Products',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),

            // Modern Swiper - One card at a time
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 80),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 400,
                    child: Swiper(
                      itemCount: images.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: CustomImage(
                              image: images[index].image,
                              text: images[index].text,
                            ),
                          ),
                        );
                      },
                      
                      // Pagination dots
                      pagination: SwiperPagination(
                        alignment: Alignment.bottomCenter,
                        margin: EdgeInsets.only(top: 415),
                        builder: DotSwiperPaginationBuilder(
                          activeColor: Color(0xFF8B5CF6),
                          color: Colors.grey.withOpacity(0.5),
                          size: 8.0,
                          activeSize: 10.0,
                          space: 5,
                        ),
                      ),
                      
                      // Navigation arrows
                      control: SwiperControl(
                        color: Colors.white,
                        disableColor: Colors.white54,
                        iconPrevious: Icons.chevron_left,
                        iconNext: Icons.chevron_right,
                        size: 35,
                        padding: EdgeInsets.symmetric(horizontal: 10),
                      ),
                      
                      // Display only one card at a time
                      loop: true,
                      autoplay: false,
                      duration: 300,
                      curve: Curves.easeInOut,
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 40),
            Text(
              'Shop Our Collection',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                color: Colors.black,
                fontWeight: FontWeight.bold
              ),
            ),
         LayoutBuilder(
  builder: (context, constraints) {
    int crossAxisCount = 2; // الافتراضي

    if (constraints.maxWidth > 1400) {
      crossAxisCount = 2; // شاشات كبيرة جدًا
    } else if (constraints.maxWidth > 900) {
      crossAxisCount = 2; // لابتوب متوسط
    } else if (constraints.maxWidth > 600) {
      crossAxisCount = 2; // تابلت
    } else {
      crossAxisCount = 1; // موبايل صغير
    }

    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: 30,
          crossAxisSpacing: 20,
          childAspectRatio: 1.2, // ضبط تناسب العرض والارتفاع للكارت
        ),
        itemCount: Products.length,
      
         itemBuilder: (context, index) {
         final product = Products[index]; // 🟢 نجيب العنصر الحالي
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: product ,
        
      );
    },
      ),
    );
  },
),
SizedBox(height: 30,),
 Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Hot Offers ',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '🔥',
              style: TextStyle(fontSize: 28),
            ),
          ],
        ),
        
      SizedBox(height: 30,),
  
    
      
          Container(
            width: MediaQuery.of(context).size.width * 0.7,
            child: ListView.builder(
            padding: EdgeInsetsGeometry.symmetric(vertical: 8
            ),
            itemCount: offer.length,
                shrinkWrap: true,
                     physics: NeverScrollableScrollPhysics(),
                 itemBuilder: 
              
              
              (context,intex){return  offer[intex] ;}),
          ),
       
     
      
    
  SizedBox(height: 30,),
          ],
        ),
      ),
    );
  }
}