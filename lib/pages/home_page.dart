import 'package:designs/util/emotion_face.dart';
import 'package:designs/util/exercise_tile.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[700],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.apps), label: 'Learn'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'About'),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                children: [
                  // Greeting Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Welcome Text
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hi, Flutter',
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '8/10/2025',
                            style: TextStyle(color: Colors.blue[200]),
                          ),
                        ],
                      ),
                      // Notification Icon
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.blue[400],
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        padding: EdgeInsets.all(10),
                        child: Icon(Icons.notifications, color: Colors.white),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.blue[600],
                    ),
                    padding: EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: Colors.white),
                        SizedBox(width: 6),
                        Text(
                          'Search',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'How do you feel',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Icon(Icons.more_horiz, color: Colors.white),
                    ],
                  ),
                  //     Four Different Emotions
                  SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      //   Bad
                      Column(
                        children: [
                          Emoticonface(emoticonFace: '🤒'),
                          SizedBox(height: 12),
                          Text('Bad', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                      //   Fine
                      Column(
                        children: [
                          Emoticonface(emoticonFace: '🙂'),
                          SizedBox(height: 12),
                          Text('Fine', style: TextStyle(color: Colors.white)),
                        ],
                      ),

                      // Well
                      Column(
                        children: [
                          Emoticonface(emoticonFace: '☺️'),
                          SizedBox(height: 12),
                          Text('Well', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                      //Excellent
                      Column(
                        children: [
                          Emoticonface(emoticonFace: '😇'),
                          SizedBox(height: 12),
                          Text(
                            'Excellent',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            Expanded(

              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                padding: EdgeInsets.all(25),

                child: Center(
                  child: Column(
                    children: [
                      // Exercise Heading
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Exercies',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(Icons.more_horiz),
                        ],
                      ),
                      SizedBox(height: 20),
                      // Speaking Skills
                    Expanded(
                      child: ListView(
                        children: [
                          ExerciseTile(
                            icon: Icons.favorite,
                            excerciseName: 'Speaking Skills',
                            numberOfExercises: 15,
                            color: Colors.red[200],
                          ),
                          ExerciseTile(
                            icon: Icons.person,
                            excerciseName: 'Writing Skills',
                            numberOfExercises: 14,
                            color: Colors.blue[100],
                          ),
                          ExerciseTile(
                            icon: Icons.star,
                            excerciseName: 'Reading Skills',
                            numberOfExercises: 14,
                            color: Colors.pinkAccent[100],
                          ),
                          ExerciseTile(
                            icon: Icons.book,
                            excerciseName: 'Listening Skills',
                            numberOfExercises: 14,
                            color: Colors.purple[100],
                          ),
                        ],
                      ),
                    ),

                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
