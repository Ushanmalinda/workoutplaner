import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:workoutplaner/constants/colors.dart';
import 'package:workoutplaner/constants/responsive.dart';
import 'package:workoutplaner/data/user_data.dart';
import 'package:workoutplaner/models/equipment_model.dart';
import 'package:workoutplaner/models/exercise_model.dart';
import 'package:workoutplaner/widgets/profile_card.dart';
import 'package:workoutplaner/widgets/progress_card.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  //Date anbd Time Formatting
  final DateFormat formatter = DateFormat('EEEE,MMMM');
  final DateFormat dayFormatter = DateFormat('dd');

  //user data
  final userData = currentUser;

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
                    color: Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Hello ${userData.fullName}",
                  style: TextStyle(
                    color: Colors.black,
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
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(kDefaultPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Total Minutes Spent: ${userData.calculateTotalMinutesSpent()}",
                          style: TextStyle(
                            color: kMainDarkBlueColor,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Total Exercises Completed: ${userData.totalExercisesCompleted}",
                          style: TextStyle(
                            color: kMainBlackColor,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Total Equipment HandOver: ${userData.totalEquipmentHandOvered}",
                          style: TextStyle(
                            color: kMainBlackColor,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Your Exercises",
                  style: TextStyle(
                    color: kMainDarkBlueColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                //list view of user's exercises
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: userData.exercisesList.length,
                  itemBuilder: (context, index) {
                    ExerciseModel exercise = userData.exercisesList[index];
                    return ProfileCard(
                      taskName: exercise.exerciseName,
                      taskImageUrl: exercise.exerciseImageUrl,
                      markAssDone: () {
                        setState(() {
                          userData.markExerciseAsCompleted(exercise.id);
                        });
                      },
                    );
                  },
                ),
                Text(
                  "Your Equipment",
                  style: TextStyle(
                    color: kMainDarkBlueColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                //list view of user's equipment
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: userData.equipmentList.length,
                  itemBuilder: (context, index) {
                    EquipmentModel equipment = userData.equipmentList[index];
                    return ProfileCard(
                      taskName: equipment.equipmentName,
                      taskImageUrl: equipment.equipmentImageUrl,
                      markAssDone: () {
                        setState(() {
                          userData.markEquipmentAsHandedOver(equipment.id);
                        });
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
