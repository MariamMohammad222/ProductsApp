import 'package:flutter/material.dart';

class Offers extends StatefulWidget {
    final String title;
  final String subtitle;
  final String badge;
  

  const Offers({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.badge,
   
  }) : super(key: key);

  @override
  State<Offers> createState() => _OffersState();
}
bool  isHovered=false;

class _OffersState extends State<Offers> {
  @override
  Widget build(BuildContext context) {
    return 
       MouseRegion(
          onEnter: (_) => setState(() => isHovered = true),
          onExit: (_) => setState(() => isHovered = false),
          
           
              child: Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    transform: Matrix4.translationValues(0, isHovered ? -10 : 0, 0),
                   
                        
                     width:MediaQuery.of(context).size.width*0.7,
                     height:100,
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
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            
                  child: Row( 
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start, 
                        children: [ 
                        Text(widget.title ,style: TextStyle( 
                          fontSize: 22,
                          fontWeight:FontWeight.bold 
                        ),),
                        SizedBox(height: 10,),
                        Text(widget.subtitle ,style: TextStyle( 
                          fontSize: 19,
                          fontWeight:FontWeight.w400 
                        ),),
                  
                      ],),
                      Container(
                        
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical:12),
                    
                    decoration: BoxDecoration(
                                gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomRight,
                    colors: [
                       Color(0xFF9333EA), 
                       Color(0xFF4F46E5), // First color
                      
                    ],
                    
                  ),
                      
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      widget.badge,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                      ),
                    ],
                  ),
                            
                          ),
                  ),
                  SizedBox(height: 20,)
                ],
              ),
            
      
    );
  }
}