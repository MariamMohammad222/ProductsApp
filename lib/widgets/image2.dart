import 'package:flutter/material.dart';
import 'package:flutter_application_2/models/cardModel.dart';


class CustomImage2 extends StatefulWidget {
  final String title;
  final String image;
  
  final double price;

  
  const CustomImage2({
    super.key,
    required this.title,
    required this.image,
    
    required this.price,
  });

  @override
  _CustomImage2State createState() => _CustomImage2State();
}
   
 

class _CustomImage2State extends State<CustomImage2> {
  bool isHovered = false;
   
  

  

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
double screenHeight = MediaQuery.of(context).size.height;
double cardWidth = screenWidth * 0.8;
double cardHeight = screenHeight * 0.5; 
    return 
    
       MouseRegion(
        onEnter: (_) => setState(() => isHovered = true),
        onExit: (_) => setState(() => isHovered = false),
        
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            transform: Matrix4.translationValues(0, isHovered ? -10 : 0, 0),
           

             width:cardWidth,
             height: cardHeight,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
               mainAxisSize: MainAxisSize.min,
              children: [
                // 🖼️ الصورة + أيقونة السلة
                Expanded(
                 
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                        ),
                        child: Image.network(
                          widget.image,
                          height: MediaQuery.of(context).size.height*0.60,             // ✅ حددنا الارتفاع
                          width: double.infinity,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: const BoxDecoration(
                            color: Colors.purple,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon:  Icon(Icons.shopping_cart, color: Colors.white, size: 18),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.white,
                                  behavior: SnackBarBehavior.fixed,
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                          'Item was added',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                         widget.title + 'was added to cart',
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    ],
                                  ),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                  
                     
                         
                    ],
                  ),
                ),
          
              
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  
                    
                    
                     
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:  [
                          Text(
                             widget.title,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                             "\$${widget.price.toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.purple,
                              fontWeight: FontWeight.bold,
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
