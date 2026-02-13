import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:workoutplaner/Pages/equipment_details_page.dart';
import 'package:workoutplaner/Pages/exercise_details_page.dart';
import 'package:workoutplaner/constants/colors.dart';
import 'package:workoutplaner/constants/responsive.dart';
import 'package:workoutplaner/data/equipment_data.dart';
import 'package:workoutplaner/data/execrice_data.dart';
import 'package:workoutplaner/data/user_data.dart';
import 'package:workoutplaner/widgets/execirse_card.dart';
import 'package:workoutplaner/widgets/progress_card.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  //Date anbd Time Formatting
  final DateFormat formatter = DateFormat('EEEE,MMMM');
  final DateFormat dayFormatter = DateFormat('dd');

  //user data
  final userData = currentUser;

  //exercise and equipment data
  final exerciseList = ExecriceData().exercises;
  final equipmentList = EquipmentData().equipments;

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    String formattedDate = formatter.format(now);
    String formattedDay = dayFormatter.format(now);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(kDefaultPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$formattedDate $formattedDay",
                  style: TextStyle(
                    color: kSubtitleColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Hello ${userData.fullName}",
                  style: TextStyle(
                    color: kMainBlackColor,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                ProgressCard(
                  progressValue: userData.calculateTotalCaloriesBurned(),
                  totalValues: 100,
                ),
                SizedBox(height: 20),
                Text(
                  "Today's Activities",
                  style: TextStyle(
                    color: kMainBlackColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ExerciseDetailsPage(
                              exerciseTitle: "Warmups",
                              exerciseDescription:
                                  "Welcome to our travel app, your ultimate guide to discovering captivating destinations around the globe! Whether you're seeking the tranquility visit offers something for every traveler.",
                              exerciseList: exerciseList,
                            ),
                          ),
                        );
                      },
                      child: ExerciseCard(
                        title: "Warmup",
                        imageUrl:
                            "assets/images/exercises/treadmill-machine_women.png",
                        description: "see more...",
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EquipmentDetailsPage(
                              equipmentTitle: "Equipment",
                              equipmentDescription:
                                  "Explore our diverse range of workout equipment designed to enhance your fitness journey. From free weights to resistance bands, find the perfect tools to achieve your goals.",
                              equipmentList: equipmentList,
                            ),
                          ),
                        );
                      },
                      child: ExerciseCard(
                        title: "Equipment",
                        imageUrl: "assets/images/equipments/dumbbells2.png",
                        description: "see more...",
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ExerciseDetailsPage(
                              exerciseTitle: "Exercise",
                              exerciseDescription:
                                  "Welcome to our travel app, your ultimate guide to discovering captivating destinations around the globe! Whether you're seeking the tranquility visit offers something for every traveler.",
                              exerciseList: exerciseList,
                            ),
                          ),
                        );
                      },
                      child: ExerciseCard(
                        title: "Exercise",
                        imageUrl: "assets/images/exercises/dragging.png",
                        description: "see more...",
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ExerciseDetailsPage(
                              exerciseTitle: "Stretching",
                              exerciseDescription:
                                  "Welcome to our travel app, your ultimate guide to discovering captivating destinations around the globe! Whether you're seeking the tranquility visit offers something for every traveler.",
                              exerciseList: exerciseList,
                            ),
                          ),
                        );
                      },
                      child: ExerciseCard(
                        title: "Stretching",
                        imageUrl: "assets/images/exercises/yoga.png",
                        description: "see more...",
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
