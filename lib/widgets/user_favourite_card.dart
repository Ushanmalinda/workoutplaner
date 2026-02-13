import 'package:flutter/material.dart';
import 'package:workoutplaner/constants/colors.dart';
import 'package:workoutplaner/constants/responsive.dart';

class UserFavouriteCard extends StatelessWidget {
  final String favItemName;
  final String favItemImageUrl;
  final String favItemDuration;

  const UserFavouriteCard({
    super.key,
    required this.favItemName,
    required this.favItemImageUrl,
    required this.favItemDuration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.4,
      decoration: BoxDecoration(
        color: kSubtitleColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(kDefaultPadding),
        child: Column(
          children: [
            Text(
              favItemName,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Image.asset(
              favItemImageUrl,
              height: 60,
              width: 60,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 10),
            Text(favItemDuration),
            SizedBox(height: 10),
            Icon(Icons.favorite, color: Colors.red),
          ],
        ),
      ),
    );
  }
}
