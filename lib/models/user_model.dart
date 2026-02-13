import 'package:workoutplaner/models/equipment_model.dart';
import 'package:workoutplaner/models/exercise_model.dart';

class UserModel {
  final String userId;
  final String fullName;
  final String gender;
  final String address;
  final int age;
  final String description;
  int totalExercisesCompleted = 0;
  int totalEquipmentHandOvered = 0;

  final List<ExerciseModel> exercisesList;
  final List<EquipmentModel> equipmentList;

  final List<ExerciseModel> favExercisesList;
  final List<EquipmentModel> favEquipmentList;

  UserModel({
    required this.userId,
    required this.fullName,
    required this.gender,
    required this.address,
    required this.age,
    required this.description,
    this.totalExercisesCompleted = 0,
    this.totalEquipmentHandOvered = 0,
    required this.exercisesList,
    required this.equipmentList,
    required this.favExercisesList,
    required this.favEquipmentList,
  });

  //methods

  //Exercise Methods
  //method to add exercise to user's exercise list
  void addExercise(ExerciseModel exercise) {
    exercisesList.add(exercise);
  }

  //method to remove exercise from user's exercise list
  void removeExercise(ExerciseModel exercise) {
    exercisesList.remove(exercise);
  }

  //method to add exercise to user's exercise Favlist
  void addFavExercise(ExerciseModel exercise) {
    favExercisesList.add(exercise);
  }

  //method to remove exercise from user's exercise Favlist
  void removeFavExercise(ExerciseModel exercise) {
    favExercisesList.remove(exercise);
  }

  //Equipment Methods
  //method to add equipment to user's equipment list
  void addEquipment(EquipmentModel equipment) {
    equipmentList.add(equipment);
  }

  //method to remove equipment from user's equipment list
  void removeEquipment(EquipmentModel equipment) {
    equipmentList.remove(equipment);
  }

  //method to add equipment to user's equipment Favlist
  void addFavEquipment(EquipmentModel equipment) {
    favEquipmentList.add(equipment);
  }

  //method to remove equipment from user's equipment Favlist
  void removeFavEquipment(EquipmentModel equipment) {
    favEquipmentList.remove(equipment);
  }

  //method to calculate the totla minutes spent on exercises
  int calculateTotalMinutesSpent() {
    int totalMinutesSpend = 0;
    for (var exercise in exercisesList) {
      totalMinutesSpend += exercise.noOfMinutes;
    }

    for (var equipment in equipmentList) {
      totalMinutesSpend += equipment.noOfMinutes;
    }

    return totalMinutesSpend;
  }

  //method to mark an exercise as completed
  void markExerciseAsCompleted(int exerciseId) {
    final exercise = exercisesList.firstWhere(
      (exercise) => exercise.id == exerciseId,
    );

    exercise.completed = true;
    removeExercise(exercise);
    totalExercisesCompleted++;
  }

  //method to mark equipment as handed over
  void markEquipmentAsHandedOver(int equipmentId) {
    final equipment = equipmentList.firstWhere(
      (equipment) => equipment.id == equipmentId,
    );

    equipment.handOvered = true;
    removeEquipment(equipment);
    totalEquipmentHandOvered++;
  }

  //method to calculate total calories burned
  double calculateTotalCaloriesBurned() {
    double totalCaloriesBurned = 0;

    for (var equipment in equipmentList) {
      totalCaloriesBurned += equipment.noOFCalories;
    }

    if (totalCaloriesBurned > 0 && totalCaloriesBurned <= 10) {
      totalCaloriesBurned = totalCaloriesBurned / 10;
    }

    if (totalCaloriesBurned > 10 && totalCaloriesBurned <= 100) {
      totalCaloriesBurned = totalCaloriesBurned / 100;
    }

    if (totalCaloriesBurned > 100 && totalCaloriesBurned <= 1000) {
      totalCaloriesBurned = totalCaloriesBurned / 1000;
    }

    print(totalCaloriesBurned);
    return totalCaloriesBurned;
  }
}
