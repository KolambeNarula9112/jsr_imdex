import 'package:flutter/material.dart';

final ThemeData appTheme = ThemeData(
  backgroundColor: Colors.white,
  cardColor: const Color(0xffF8FAFA),

  ///
  fontFamily: "Roboto",

  ///
//text theme
  textTheme: TextTheme(
    displayLarge: const TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.w600,
      color: Color(0xff181818),
    ),
    labelLarge: const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w500,
    ),
    titleSmall: const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: Color(0xff181818),
    ),
    labelSmall: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: const Color(0xff080E12).withOpacity(0.5),
    ),
  ),
);









// import 'package:flutter/material.dart';

// const Color Textbox = Color(0xffF8FAFA);
// const Color border =Color(0xff080E121A);


// const TextStyle heading1 = TextStyle(
//   fontSize: 30,
//   // height: 62,
//   fontWeight: FontWeight.w600,
//   color: Color(0xff181818),
//   fontFamily: 'Roboto',
// );

// //extraSmallText
// const TextStyle extraSmallTextBold = TextStyle(
//   fontSize: 12,
//   // height: 16,
//   letterSpacing: 0,
//   fontWeight: FontWeight.w700,
//   color: Color(0xFF17191C),
//   fontFamily: 'ManropeBold',
// );

// const TextStyle extraSmallTextSemiBold = TextStyle(
//   fontSize: 12,
//   // height: 16,
//   letterSpacing: 0,
//   fontWeight: FontWeight.w600,
//   color: Color(0xFF17191C),
//   fontFamily: 'ManropeSemiBold',
// );

// const TextStyle extraSmallTextMedium = TextStyle(
//   fontSize: 12,
//   // height: 16,
//   letterSpacing: 0,
//   fontWeight: FontWeight.w500,
//   color: Color(0xFF17191C),
//   fontFamily: 'ManropeMedium',
// );

// const TextStyle extraSmallTextRegular = TextStyle(
//   fontSize: 15,
//   // height: 16,
//   letterSpacing: 0,
//   fontWeight: FontWeight.w400,
//   color: Color(0xff181818),
//   fontFamily: 'Roboto',
// );
