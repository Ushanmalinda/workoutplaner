import 'package:workoutplaner/models/equipment_model.dart';
import 'package:workoutplaner/models/exercise_model.dart';
import 'package:workoutplaner/models/user_model.dart';

UserModel currentUser = UserModel(
  userId: "U001",
  fullName: "John Doe",
  address: "123 Fitness St, Muscle City",
  age: 28,
  description: "Fitness enthusiast and workout planner.",
  gender: "Male",
  exercisesList: [
    ExerciseModel(
      id: 1,
      exerciseName: "Jumping Jacks",
      exerciseImageUrl: "assets/images/exercises/cobra.png",
      noOfMinutes: 10,
      completed: false,
    ),
    ExerciseModel(
      id: 2,
      exerciseName: "Push Ups",
      exerciseImageUrl: "assets/images/exercises/cobra.png",
      noOfMinutes: 15,
      completed: false,
    ),
  ],
  equipmentList: [
    EquipmentModel(
      id: 1,
      equipmentName: "Dumbbells",
      equipmentDescription:
          "A pair of adjustable dumbbells for strength training.",
      equipmentImageUrl: "assets/images/equipments/dumbbells.png",
      noOfMinutes: 30,
      noOFCalories: 200.0,
      handOvered: false,
    ),
    EquipmentModel(
      id: 2,
      equipmentName: "Yoga Mat",
      equipmentDescription:
          "A comfortable yoga mat for stretching and floor exercises.",
      equipmentImageUrl: "assets/images/equipments/dumbbells.png",
      noOfMinutes: 20,
      noOFCalories: 100.0,
      handOvered: false,
    ),
  ],
  //user favourite lists
  favExercisesList: [
    ExerciseModel(
      id: 1,
      exerciseName: "Cobra",
      exerciseImageUrl: "assets/images/exercises/cobra.png",
      noOfMinutes: 10,
      completed: false,
    ),
  ],
  //user favourite equipment list
  favEquipmentList: [
    EquipmentModel(
      id: 1,
      equipmentName: "Dumbbells",
      equipmentDescription:
          "A pair of adjustable dumbbells for strength training.",
      equipmentImageUrl: "assets/images/equipments/dumbbell.png",
      noOfMinutes: 30,
      noOFCalories: 200.0,
      handOvered: false,
    ),
  ],
);
