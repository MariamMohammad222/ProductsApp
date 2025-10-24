import 'package:flutter/material.dart';
import 'package:flutter_application_2/SignIn.dart';
import 'package:flutter_application_2/signUpPage.dart';

class MyHome extends StatefulWidget {
  const MyHome({super.key});
  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
    double _scale1 = 1.0;
  double _scale2 = 1.0;
 double _scale3 = 1.0;
  double _scale4 = 1.0;

  void _onEnter1(PointerEvent details) {
    setState(() {
      _scale1 = 1.1;
    });
  }

  void _onExit1(PointerEvent details) {
    setState(() {
      _scale1 = 1.0;
    });
  }

  void _onEnter2(PointerEvent details) {
    setState(() {
      _scale2 = 1.1;
    });
  }

  void _onExit2(PointerEvent details) {
    setState(() {
      _scale2 = 1.0;
    });
  }

  void _onEnter3(PointerEvent details) {
    setState(() {
      _scale3 = 1.1;
    });
  }

  void _onExit3(PointerEvent details) {
    setState(() {
      _scale3 = 1.0;
    });
  }

  void _onEnter4(PointerEvent details) {
    setState(() {
      _scale4 = 1.1;
    });
  }

  void _onExit4(PointerEvent details) {
    setState(() {
      _scale4 = 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body:Container(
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
           child: Padding(
             padding: const EdgeInsets.all(24),
             child: Expanded(
               child: Column(
                
                
                children: [
                  SizedBox(height: 90),
                  Center(
                    child: Text(
                      'Shop Craft',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 65,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
               
                  ),
                  Center(
                    child: Text(
                      'Your Premium Shopping Experience',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
               
                  ),
                  SizedBox(height: 37),
               Center(
                       child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           MouseRegion(
                             onEnter: _onEnter1,
                             onExit: _onExit1,
                             child: AnimatedContainer(
                               duration: const Duration(milliseconds: 300),
                               transform: Matrix4.identity()..scale(_scale1),
                               curve: Curves.easeInOut,
                               height: 200,
                               width: 250,
                               decoration: BoxDecoration(
                                         borderRadius: BorderRadius.circular(25),
                                         image: const DecorationImage(
                                           image: NetworkImage(
                                             'https://images.unsplash.com/photo-1649972904349-6e44c42644a7?w=300&h=200&fit=crop',
                                           ),
                                           fit: BoxFit.cover,
                                         ),
                                        
                             ),
                           )
                                        
                            ),
                            SizedBox(width: 40),
                             Center(
                       child: MouseRegion(
                         onEnter: _onEnter2,
                         onExit: _onExit2,
                         child: AnimatedContainer(
                           duration: const Duration(milliseconds: 300),
                           transform: Matrix4.identity()..scale(_scale2),
                           curve: Curves.easeInOut,
                           height: 200,
                           width: 250,
                           decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1488590528505-98d2b5aba04b?w=300&h=200&fit=crop',
                  ),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ]
                           ),
                         )
               
                          )
                 ),  
                         ]
                       )
                 ),  
                  SizedBox(height: 100),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [ 
                      MouseRegion(
                        onEnter: _onEnter3,
                        onExit: _onExit3,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          transform: Matrix4.identity()..scale(_scale3),
                          curve: Curves.easeInOut,
                          width: 150,
                          height: 50,
                          child: ElevatedButton(onPressed: (){
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Signuppage()),
                            );
                          }, child: Text('Sign Up',style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.purple,
                          ),)),
                        ),
                      ),
                      SizedBox(width: 30),
                       MouseRegion(
                        onEnter: _onEnter4,
                        onExit: _onExit4,
                         child: AnimatedContainer(
                          transform: Matrix4.identity()..scale(_scale4),
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          width: 150,
                          height: 50,
                          child: ElevatedButton(onPressed: (){
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => SignINpage()),
                            );

                          }, child: Text('Login',style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.purple,
                          ),)),
                                               ),
                       ),
                    ],
                  )
              
                ],
               
               ),
             ),
           ),
         ),
      )
    );

    
    

  }
}