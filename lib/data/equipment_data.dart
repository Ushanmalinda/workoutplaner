import 'package:workoutplaner/models/equipment_model.dart';

class EquipmentData {
  final List<EquipmentModel> equipments = [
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
    EquipmentModel(
      id: 2,
      equipmentName: "Yoga Mat",
      equipmentDescription:
          "A comfortable yoga mat for stretching and floor exercises.",
      equipmentImageUrl: "assets/images/equipments/facial-roller.png",
      noOfMinutes: 20,
      noOFCalories: 100.0,
      handOvered: false,
    ),
    EquipmentModel(
      id: 3,
      equipmentName: "Resistance Bands",
      equipmentDescription:
          "A set of resistance bands for various strength exercises.",
      equipmentImageUrl: "assets/images/equipments/skipping-rope.png",
      noOfMinutes: 25,
      noOFCalories: 150.0,
      handOvered: false,
    ),
    EquipmentModel(
      id: 4,
      equipmentName: "Kettlebell",
      equipmentDescription:
          "A kettlebell for dynamic strength and cardio workouts.",
      equipmentImageUrl: "assets/images/equipments/treadmill.png",
      noOfMinutes: 35,
      noOFCalories: 250.0,
      handOvered: false,
    ),
  ];
}
