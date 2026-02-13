import 'package:flutter/material.dart';
import 'package:workoutplaner/constants/colors.dart';
import 'package:workoutplaner/constants/responsive.dart';

class AddExerciseCard extends StatefulWidget {
  final String exerciseName;
  final String exerciseImage;
  final String exerciseDuration;
  final bool isAdded;
  final bool isFav;
  final void Function() toggleAddExercise;
  final void Function() toggleFavExercise;
  const AddExerciseCard({
    super.key,
    required this.exerciseName,
    required this.exerciseImage,
    required this.exerciseDuration,
    required this.toggleAddExercise,
    required this.isAdded,
    required this.toggleFavExercise,
    required this.isFav,
  });

  @override
  State<AddExerciseCard> createState() => _AddExerciseCardState();
}

class _AddExerciseCardState extends State<AddExerciseCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      margin: EdgeInsets.only(right: kDefaultPadding + 5),
      decoration: BoxDecoration(
        color: kSubtitleColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(kDefaultPadding),
        child: Column(
          children: [
            Text(
              widget.exerciseName,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Image.asset(
              widget.exerciseImage,
              height: 80,
              width: 80,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 10),
            Text(
              widget.exerciseDuration,
              style: TextStyle(fontSize: 16, color: kSubtitleColor),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: kSubtitleColor.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: IconButton(
                    onPressed: widget.toggleAddExercise,
                    icon: Icon(
                      widget.isAdded ? Icons.remove : Icons.add,
                      color: kMainDarkBlueColor,
                    ),
                  ),
                ),
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: kSubtitleColor.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: IconButton(
                    onPressed: widget.toggleFavExercise,
                    icon: Icon(
                      widget.isFav ? Icons.favorite : Icons.favorite_border,
                      color: kSubPinkColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
