
import 'dart:ui';

import 'package:flutter/material.dart';

class AppStyle {
  const AppStyle._();

//Color
 static const Color backgroundColor = Color(0xFFF5F6FA);

//Textstyle
 static const TextStyle difficultStyle = TextStyle( color: Colors.red, fontSize: 10,fontWeight: FontWeight.bold,);
 static const TextStyle questionStyle = TextStyle(  fontWeight: FontWeight.bold, fontSize: 16,);
 static const TextStyle optionStyle = TextStyle(fontSize: 14,color: Colors.black87,height: 1.4,);
 static const TextStyle textsize14 = TextStyle( fontSize: 14,fontWeight: FontWeight.w600,color: Colors.black87,);

//ButtonStyle
static final ButtonStyle nextButton =
              ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ));

static final ButtonStyle saveButton =
              ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ));

}