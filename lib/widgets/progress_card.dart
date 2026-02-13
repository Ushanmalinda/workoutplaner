import 'package:flutter/material.dart';
import 'package:workoutplaner/constants/colors.dart';

class ProgressCard extends StatefulWidget {
  final double progressValue;
  final int totalValues;

  const ProgressCard({
    super.key,
    required this.progressValue,
    required this.totalValues,
  });

  @override
  State<ProgressCard> createState() => _ProgressCardState();
}

class _ProgressCardState extends State<ProgressCard> {
  @override
  Widget build(BuildContext context) {
    int done = (widget.progressValue * widget.totalValues).toInt();
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          colors: [kMainColor, kMainDarkBlueColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Proteins, Fats &\nCarbohydrates",
              style: TextStyle(
                color: kMainWhite,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            LinearProgressIndicator(
              value: widget.progressValue,
              backgroundColor: kMainWhite.withOpacity(0.3),
              valueColor: AlwaysStoppedAnimation<Color>(kMainWhite),
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTag("Done", "$done"),
                _buildTag("Total", "${widget.totalValues}"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String title, String value) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            color: kMainWhite,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 5),
        Text(
          value,
          style: TextStyle(
            color: kMainWhite,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
