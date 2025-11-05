// ignore_for_file: prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';

class Counter extends StatelessWidget { // كلاس ويدجيت بسيط يعرض عدد المهام المنتهية مقابل الكل

  final alltodos; // عدد كل المهام
  final allCompleted; // عدد المهام المنتهية

  const Counter({super.key, required this.allCompleted, required this.alltodos }); // الكونستركتور، لازم تدخل عدد المهام المنتهية والكل

  @override
  Widget build(BuildContext context) { // دالة بناء الواجهة
    return Padding( // حاوية لإضافة مسافة حول النص
      padding: const EdgeInsets.only(top: 20), // مسافة فوق النص 20
      child: Text( // عرض النص
        "$allCompleted/$alltodos", // صيغة عرض عدد المهام المنتهية مقابل الكل
        style: TextStyle(// تصميم النص
          fontSize: 50, // حجم الخط كبير
          color: allCompleted == alltodos ?  Colors.green   : Colors.white, // إذا كل المهام خلصت يبقى أخضر، لو لأ أبيض
          fontWeight: FontWeight.bold, // خط غامق
        ),
      ),
    );
  }
}
