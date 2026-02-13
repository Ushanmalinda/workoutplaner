import 'package:flutter/material.dart';
import 'package:workoutplaner/constants/colors.dart';
import 'package:workoutplaner/constants/responsive.dart';
import 'package:workoutplaner/data/equipment_data.dart';
import 'package:workoutplaner/data/execrice_data.dart';
import 'package:workoutplaner/data/user_data.dart';
import 'package:workoutplaner/models/equipment_model.dart';
import 'package:workoutplaner/models/exercise_model.dart';
import 'package:workoutplaner/widgets/add_equipment_card.dart';
import 'package:workoutplaner/widgets/add_exercise_card.dart';

class AddNewPage extends StatefulWidget {
  const AddNewPage({super.key});

  @override
  State<AddNewPage> createState() => _AddNewPageState();
}

class _AddNewPageState extends State<AddNewPage> {
  //import th user
  final userData = currentUser;
  final allExercises = ExecriceData().exercises;
  final allEquipments = EquipmentData().equipments;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            userData.fullName,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: kMainBlackColor,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(kDefaultFontSize),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Lets Add Some Workouts and Equipment for today!",
                  style: TextStyle(
                    fontSize: kDefaultFontSize,
                    color: kMainColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "All Exercises",
                  style: TextStyle(
                    fontSize: 25,
                    color: kMainBlackColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                //list view horizontal
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.27,
                  child: ListView.builder(
                    itemCount: allExercises.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      ExerciseModel exercise = allExercises[index];
                      return AddExerciseCard(
                        exerciseName: exercise.exerciseName,
                        exerciseImage: exercise.exerciseImageUrl,
                        exerciseDuration: "${exercise.noOfMinutes} mins",
                        toggleAddExercise: () {
                          setState(() {
                            if (userData.exercisesList.contains(exercise)) {
                              userData.removeExercise(exercise);
                              print("Removed ${exercise.exerciseName}");
                            } else {
                              userData.addExercise(exercise);
                              print("Added ${exercise.exerciseName}");
                            }
                            print(userData.exercisesList.last.exerciseName);
                          });
                        },
                        isAdded: userData.exercisesList.contains(exercise),
                        toggleFavExercise: () {
                          setState(() {
                            if (userData.favExercisesList.contains(exercise)) {
                              userData.removeFavExercise(exercise);
                              print(
                                "Removed from Fav ${exercise.exerciseName}",
                              );
                            } else {
                              userData.addFavExercise(exercise);
                              print("Added to Fav ${exercise.exerciseName}");
                            }
                          });
                        },
                        isFav: userData.favExercisesList.contains(exercise),
                      );
                    },
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Equipment",
                  style: TextStyle(
                    fontSize: 25,
                    color: kMainBlackColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),

                //grid view for equipment
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    crossAxisSpacing: kDefaultPadding,
                    mainAxisSpacing: kDefaultPadding,
                    childAspectRatio: 5 / 3.2,
                  ),
                  itemCount: allEquipments.length,
                  itemBuilder: (context, index) {
                    EquipmentModel equipment = allEquipments[index];
                    return AddEquipmentCard(
                      equipmentName: equipment.equipmentName,
                      equipmentDescription: equipment.equipmentDescription,
                      equipmentImageUrl: equipment.equipmentImageUrl,
                      noOfMinutes: equipment.noOfMinutes,
                      noOfCalories: equipment.noOFCalories,
                      toggleAddEquipment: () {
                        setState(() {
                          if (userData.equipmentList.contains(equipment)) {
                            userData.removeEquipment(equipment);
                            print("Removed ${equipment.equipmentName}");
                          } else {
                            userData.addEquipment(equipment);
                            print("Added ${equipment.equipmentName}");
                          }
                        });
                      },
                      isAdded: userData.equipmentList.contains(equipment),
                      toggleFavEquipment: () {
                        setState(() {
                          if (userData.favEquipmentList.contains(equipment)) {
                            userData.removeFavEquipment(equipment);
                            print(
                              "Removed from Fav ${equipment.equipmentName}",
                            );
                          } else {
                            userData.addFavEquipment(equipment);
                            print("Added to Fav ${equipment.equipmentName}");
                          }
                        });
                      },
                      isFav: userData.favEquipmentList.contains(equipment),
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
