import 'package:flutter/material.dart';

final ThemeData appTheme = ThemeData(
  backgroundColor: Colors.white,
  cardColor: const Color(0xffF8FAFA),
  scaffoldBackgroundColor: const Color(0xffE03550),
  dividerColor: const Color(0xff181818),
  primaryColor: const Color(0xff181818),
  errorColor: const Color(0xffE03550),
  hoverColor: const Color(0xff35E084),
  secondaryHeaderColor: const Color(0xff080E1233),
  selectedRowColor: const Color(0xff1370FD),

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
    labelMedium: const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w700,
    ),
    labelSmall: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: const Color(0xff080E12).withOpacity(0.5),
    ),
    bodyMedium: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
    ),
    bodySmall: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w400,
    ),
    titleSmall: const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: Color(0xff181818),
    ),
    titleMedium: const TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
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
