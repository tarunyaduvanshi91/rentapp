import 'package:flutter/material.dart';

const kPrimaryColor = Color(0xFF6F35A5);
const kPrimaryLightColor = Color(0xFFF1E6FF);

const kAppBarTitleTextStyle = TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black);
const kTitleTextStyle = TextStyle(fontSize: 20, fontWeight: FontWeight.bold);
const kSubtitleTextStyle = TextStyle(fontSize: 16, color: Colors.grey);
const kBodyTextStyle = TextStyle(fontSize: 16);
const kLightGreyColor = Colors.grey;

InputDecoration kInputDecoration(String labelText) {
  return InputDecoration(
    labelText: labelText,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
    ),
  );
}

final kElevatedButtonStyle = ElevatedButton.styleFrom(
  foregroundColor: Colors.white,
  backgroundColor: kPrimaryColor,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
);
