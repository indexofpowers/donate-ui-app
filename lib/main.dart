import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white30,
        elevation: 0,
        centerTitle: true,
        title: Text("Home",
        style: TextStyle(
          color: Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
         ),
        ),
        leading: Icon(Icons.menu,
        color: Colors.black,
        ),
        actions: [
          Padding(padding:  EdgeInsets.only(right: 15),
          child: Icon(
           Icons.filter,
           color: Colors.black,
          ),
          ),
        ],
      ),
      body: Padding(padding:  EdgeInsets.only(left:15.0, right: 15.0, top: 15.0),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(child: GridView.count(crossAxisCount: 2,
            shrinkWrap: true,
            childAspectRatio: 2.9/1,
            //this is to mach the aspect ration of the ui element
            crossAxisSpacing: 10, mainAxisSpacing: 14,
            children: [
              gridViewItem( Color.fromRGBO(0,
               136,
                255,
                 1,
                 ),
                 Icons.fire_extinguisher,
                 //using alternative icon
                 "popularity" ),
          gridViewItem(
            Color.fromRGBO(132, 92, 238, 1),
             Icons.calendar_today,
              "End date",
              ),
              gridViewItem(
                Color.fromRGBO(255, 72, 88,1),
               Icons.video_collection,
               "Newest",
              ),
              gridViewItem(
                Color.fromRGBO(255, 186, 0,1),
               Icons.money_off,
               "Most Funded",
               ),
              ],
             ),
            ),
            //adding sicedbox for some spacing
            SizedBox(height: 35,),
            //adding the next widget
            Container(
              alignment: Alignment.topLeft,
              child: Text("Recommended",
              style: TextStyle(
                color: Colors.black,
                fontSize: 28,
                fontWeight: FontWeight.w700
              ),
              ),
            ),
            //adding a sizedbox for spacing
            SizedBox(height: 28,),
            //adding the next widget
            Padding(padding:  EdgeInsets.only(bottom: 20.0,
              ),
              child: Container(
                decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
               ),
               child:Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        height: MediaQuery.of(  context).size.height / 2,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image(fit: BoxFit.cover,
                          image: NetworkImage(
                            "https://images.pexels.com/photos/34718944/pexels-photo-34718944.jpeg?_gl=1*12xv8i4*_ga*MTgzMzUyODgzNS4xNzYzMTU0MDI0*_ga_8JE65Q40S6*czE3NjMxNTQwMjMkbzEkZzEkdDE3NjMxNTQ0MDMkajQkbDAkaDA."
                           ),
                          ),
                        ),
                      ),

                      //adding other text widget over this 
                      Container(
                        child: Padding(padding:   EdgeInsets.only(
                          top: 24.0,
                          left: 18,
                        ),
                        child: Text("Kids Education",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                         ),
                        ),
                       ),
                      ),
                    ],
                  ),
                  //adding another sizedbox for spacing
                  SizedBox(height: 36,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Text(
                            "244",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                           ),
                          ),
                          SizedBox(height: 6,),
                          Text("DONORS",
                          style: TextStyle(
                            color: Colors.black54,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0.2,
                           ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            "\$ 6,000",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                           ),
                          ),
                          SizedBox(height: 6,),
                          Text("RAISED",
                          style: TextStyle(
                            color: Colors.black54,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0.2,
                           ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            "\$ 7,000 ",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                           ),
                          ),
                          SizedBox(height: 6,),
                          Text("GOAL",
                          style: TextStyle(
                            color: Colors.black54,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0.2,
                           ),
                          ),
                        ],
                      ),
                     //column
                    ],
                  ),
                  //adding another sizedbox
                  SizedBox(height: 12,),
                  //slider for displaying the amount raised
                  SliderTheme(
                    child: Slider.adaptive(
                      value: 90,
                    min: 0,
                    max: 100,
                     onChanged: null,
                    ),
                    data: SliderTheme.of( context).copyWith(
                      disabledActiveTrackColor: Color.fromRGBO(255,70,87,1),
                      trackHeight: 4,
                      thumbColor: Colors.transparent,
                      thumbShape: RoundSliderThumbShape(
                        enabledThumbRadius: 0,
                      ),
                    ),
                  ),
                ],
               ),
              ),
            ),
          ],  
        ),
      ),
      ),
    );
  }

  Widget gridViewItem(color, icon, text){
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(36),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Icon(icon,
         color: Colors.white,
          size: 30,
          ),
        SizedBox(width: 4,),
        Text(text,
         style: TextStyle(
          color: Colors.white,
          fontSize:18,
           fontWeight: FontWeight.w500,
           ),
          ),
        ],
      ),
    );
  }
}


