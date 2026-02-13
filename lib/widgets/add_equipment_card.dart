import 'package:flutter/material.dart';
import 'package:workoutplaner/constants/colors.dart';
import 'package:workoutplaner/constants/responsive.dart';

class AddEquipmentCard extends StatefulWidget {
  final String equipmentName;
  final String equipmentImageUrl;
  final String equipmentDescription;
  final int noOfMinutes;
  final double noOfCalories;
  final bool isAdded;
  final bool isFav;
  final void Function() toggleAddEquipment;
  final void Function() toggleFavEquipment;

  const AddEquipmentCard({
    super.key,
    required this.equipmentName,
    required this.equipmentImageUrl,
    required this.noOfMinutes,
    required this.noOfCalories,
    required this.toggleAddEquipment,
    required this.isAdded,
    required this.toggleFavEquipment,
    required this.isFav,
    required this.equipmentDescription,
  });

  @override
  State<AddEquipmentCard> createState() => _AddEquipmentCardState();
}

class _AddEquipmentCardState extends State<AddEquipmentCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(kDefaultPadding + 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.equipmentName,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Image.asset(
                  widget.equipmentImageUrl,
                  height: 80,
                  width: 80,
                  fit: BoxFit.cover,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 250,
                      child: Text(
                        widget.equipmentDescription,
                        style: TextStyle(fontSize: 16, color: kSubtitleColor),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      '${widget.noOfMinutes} mins of workout',
                      style: TextStyle(fontSize: 16, color: kMainDarkBlueColor),
                    ),
                    Text(
                      '${widget.noOfCalories} Calories will burn',
                      style: TextStyle(fontSize: 16, color: kMainDarkBlueColor),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: kSubtitleColor.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: IconButton(
                    onPressed: widget.toggleAddEquipment,
                    icon: Icon(
                      widget.isAdded ? Icons.remove : Icons.add,
                      color: kMainColor,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: kSubtitleColor.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: IconButton(
                    onPressed: widget.toggleFavEquipment,
                    icon: Icon(
                      widget.isFav ? Icons.favorite : Icons.favorite_border,
                      color: kMainReadColor,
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
