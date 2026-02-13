import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:workoutplaner/constants/colors.dart';
import 'package:workoutplaner/constants/responsive.dart';
import 'package:workoutplaner/data/user_data.dart';
import 'package:workoutplaner/models/equipment_model.dart';
import 'package:workoutplaner/models/exercise_model.dart';
import 'package:workoutplaner/widgets/user_favourite_card.dart';

class Favourites extends StatefulWidget {
  const Favourites({super.key});

  @override
  State<Favourites> createState() => _FavouritesState();
}

class _FavouritesState extends State<Favourites> {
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
                    color: kSubtitleColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Hello ${userData.fullName}",
                      style: TextStyle(
                        color: kMainBlackColor,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.favorite, color: kSubPinkColor, size: 30),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  "Here are all your favorited Workouts",
                  style: TextStyle(
                    color: kMainColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 20),

                //grid view of favourite cards
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: kDefaultPadding,
                    mainAxisSpacing: kDefaultPadding,
                  ),
                  itemBuilder: (context, index) {
                    ExerciseModel favExercise =
                        userData.favExercisesList[index];
                    return UserFavouriteCard(
                      favItemName: favExercise.exerciseName,
                      favItemImageUrl: favExercise.exerciseImageUrl,
                      favItemDuration: "${favExercise.noOfMinutes} mins",
                    );
                  },
                  itemCount: userData.favExercisesList.length,
                ),
                SizedBox(height: 10),
                Text(
                  "Here are all your favorited Equipments",
                  style: TextStyle(
                    color: kMainColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 20),

                //grid view of favourite cards
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: kDefaultPadding,
                    mainAxisSpacing: kDefaultPadding,
                  ),
                  itemBuilder: (context, index) {
                    EquipmentModel favEquipment =
                        userData.favEquipmentList[index];
                    return UserFavouriteCard(
                      favItemName: favEquipment.equipmentName,
                      favItemImageUrl: favEquipment.equipmentImageUrl,
                      favItemDuration: "${favEquipment.noOfMinutes} mins",
                    );
                  },
                  itemCount: userData.favEquipmentList.length,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
