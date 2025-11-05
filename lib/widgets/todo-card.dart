// ignore_for_file: file_names

import 'package:flutter/material.dart';

class Todocard extends StatelessWidget { // كلاس يمثل بطاقة مهمة واحدة (غير قابلة للتغيير)
  final String vartitle; // عنوان المهمة
  final bool doneORnot; // (true / false) حالة المهمة 
  final Function changeStatus; // دالة لتغيير حالة المهمة
  final int index; // رقم المهمة في الليست
  final Function delete; // دالة لحذف المهمة
  const Todocard({ // Todocardالكونستركتور (دالة البناء) للـ 
    super.key,
    required this.vartitle, // لازم تدخل عنوان المهمة
    required this.doneORnot, // لازم تدخل الحالة
    required this.changeStatus, // لازم تدخل دالة تغيير الحالة
    required this.index, // لازم تدخل رقم العنصر
    required this.delete, // لازم تدخل دالة الحذف
  });

  @override
  Widget build(BuildContext context) { // Todocardدالة بناء الواجهة للـ 
    return FractionallySizedBox( // حاوية تتحكم في نسبة العرض
      widthFactor: 0.9, // 90% من عرض الشاشة
      child: Container( // الحاوية الرئيسية للبطاقة
        margin: EdgeInsets.only(top: 20), // مسافة فوق البطاقة
        padding: EdgeInsets.all(15), // مساحة داخلية حول المحتوى
        decoration: BoxDecoration( // تصميم البطاقة
          color: Color.fromRGBO(209, 224, 224, 0.2), // لون الخلفية مع شفافية
          borderRadius: BorderRadius.circular(11), // زوايا دائرية
        ),
        child: Row( // ترتيب المحتوى أفقي
          mainAxisAlignment: MainAxisAlignment.spaceBetween, // توزيع المسافة بين العناصر
          children: [
            Text( // عرض عنوان المهمة
              vartitle, // العنوان اللي استلمناه من الكونستركتور
              style: TextStyle( // تصميم النص
                color: doneORnot ? Colors.grey[900] : Colors.white, // لون النص حسب الحالة
                fontSize: 22, // حجم الخط
                decoration: doneORnot // صح (المهمة خلصت) حط خط على النص ، لو غلط (المهمة مخلصتش) خليه زي ما هو doneORnot لو 
                    ? TextDecoration.lineThrough // لو المهمة خلصت، يظهر خط على النص
                    : TextDecoration.none, // لو لسه، النص عادي
              ),
            ),
            Row( // مجموعة أيقونات الحالة والحذف
              children: [
                GestureDetector( // لمس أيقونة الحالة
                  onTap: () {
                    changeStatus(index); // تغيير حالة المهمة عند الضغط
                  },
                  child: Icon( // أيقونة الحالة
                    // condition ? If-True : If-False
                    doneORnot ? Icons.check : Icons.close, // علامة صح أو غلط حسب الحالة
                    size: 27, // حجم الأيقونة
                    color: doneORnot ? Colors.green : Colors.red, // لون الأيقونة حسب الحالة
                  ),
                ),
                SizedBox(width: 20), // مسافة بين الأيقونات
                IconButton( // أيقونة الحذف
                  onPressed: () {
                    delete(index); // حذف المهمة عند الضغط
                  },
                  icon: Icon(
                    Icons.delete, // شكل الأيقونة
                    opticalSize: 27, // حجم الأيقونة
                    color: Colors.red[300], // لون الأيقونة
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
