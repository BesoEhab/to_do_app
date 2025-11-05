// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart'; // الأساسية flutter إستدعاء مكتبة
import 'package:to_do_app/widgets/counter.dart'; // استدعاء ويدجيت العداد
import 'package:to_do_app/widgets/todo-card.dart'; // استدعاء ويدجيت بطاقة المهمة

void main() {
  runApp(const MyApp()); // MyAppتشغيل التطبيق ببدء الـ 
}

class MyApp extends StatelessWidget { // الكلاس الرئيسي للتطبيق (غير قابل للتغيير)
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp( // ويدجيت رئيسي للتحكم بالتطبيق كله
      debugShowCheckedModeBanner: false, // debug إزالة الشعار الصغير بتاع 
      theme: ThemeData.light(useMaterial3: true), // (Light Theme) إعداد الثيم للإضاءة 
      home: TodoApp(), // الصفحة الرئيسية للتطبيق
    );
  }
}

class TodoApp extends StatefulWidget { // صفحة التطبيق اللي حالتها قابلة للتغيير
  const TodoApp({super.key});

  @override
  State<TodoApp> createState() => _TodoAppState(); // إنشاء الحالة الخاصة بالصفحة
}

// this class for task(todo-card)
// String title; text بتكون  title بتحدد ان
// bool status; statusبتحدد ال
class Task {
  String title;
  bool status;
  // دالة البناء
  // لازم لما تكتب متغير تضيفه
  //مثال : Task({required this.اسم المتغير});
  Task({required this.title, required this.status});
}

class _TodoAppState extends State<TodoApp> {
  List allTasks = []; // قائمة كل المهام

  delete(int clickedTask) { // دالة بتحذف مهمة معينة حسب رقمها في الليست
    setState(() { // بتحدث واجهة التطبيق بعد الحذف
      allTasks.remove(allTasks[clickedTask]); // بتحذف المهمة اللي ضغطت عليها من القائمة
    });
  }

  deleteAll() { // دالة بتحذف كل المهام مرة واحدة
    setState(() { // بتحدث الشاشة بعد التغيير
      allTasks.removeRange(0, allTasks.length); // بتفرّغ الليست كلها من أول مهمة لآخر واحدة
    });
  }

  changeStatus(int taskIndex) { // (true / false) دالة بتغيّر حالة المهمة 
    setState(() { // بتحدث الواجهة بعد التغيير
      allTasks[taskIndex].status = !allTasks[taskIndex].status; // (والعكس false تبقى true لو) بتعكس الحالة 
    });
  }

  addnewtask() {// دالة بتضيف مهمة جديدة للقائمة
    setState(() {// بتحدث الشاشة بعد الإضافة
      allTasks.add(Task(title: myController.text, status: false)); // false بتضيف مهمة جديدة بالعنوان اللي المستخدم كتبه وحالتها لسه 
    });
  }

  int calculateCompletedTasks() { // دالة بتحسب عدد المهام اللي خلصت
    int completedTasks = 0; // متغير بيعدّ المهام المنتهية
    allTasks.forEach((item) { // بتمرّ على كل مهمة في القائمة
      if (item.status) {  // (يعني خلصت) true لو حالة المهمة
        completedTasks++; // زوّد العداد بواحدة
      }
    });
    return completedTasks; // بيرجع عدد المهام اللي خلصت
  }

  final myController = TextEditingController(); // كنترولر بيتحكم في النص اللي المستخدم بيكتبه في خانة الإدخال

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton( //زرار عائم
        onPressed: () { // اللي يحصل لما تضغط على الزرار
          showDialog( // (Dialog) بيعرض صندوق حوار 
            context: context,
            builder: (BuildContext context) { // Dialogبيبني محتوى الـ 
              return Dialog(
                child: Container( // حاوية لتنسيق المحتوى
                  padding: EdgeInsets.all(22),// مساحة داخلية حول المحتوى
                  height: 250, // Dialogارتفاع الـ 
                  child: Column( // ترتيب المحتوى عمودي
                    children: [
                      TextField( // خانة لإدخال النص
                        controller: myController, // الكنترولر اللي بيتحكم في النص
                        decoration: InputDecoration( // تصميم خانة النص
                          labelText: "Add New Task", // نص الإرشاد داخل الخانة
                          labelStyle: TextStyle(fontWeight: FontWeight.bold), // خط غامق للنص
                        ),
                        maxLength: 20, // أقصى عدد حروف
                      ),
                      SizedBox(height: 40), // مسافة بين خانة النص والزرار
                      TextButton( // زرار لإضافة المهمة
                        onPressed: () { // اللي يحصل لما تضغط الزرار
                          addnewtask(); // بتضيف المهمة للقائمة
                          Navigator.pop(context); // Dialogبتقفل الـ 
                        },
                        child: Text(
                          "Add", // نص الزرار
                          style: TextStyle( // تصميم النص
                            fontSize: 30, // حجم الخط
                            fontFamily: "myfont", // نوع الخط
                            fontWeight: FontWeight.bold, // خط غامق
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
        shape: CircleBorder(),
        backgroundColor: Colors.blueAccent,
        child: Icon(Icons.add),
      ),
      
      backgroundColor: Color.fromRGBO(58, 66, 86, 0.7), // مع شفافية 0.7 RGBAلون الخلفية بالـ 
      
      appBar: AppBar(// شريط العنوان فوق التطبيق
        backgroundColor: Color.fromRGBO(58, 66, 86, 1), // لون الخلفية للشريط
        title: Text( // عنوان التطبيق
          "TO DO APP",
          style: TextStyle( // تصميم النص
            fontFamily: "myfont", // نوع الخط
            fontSize: 33, // حجم الخط
            color: Colors.white, // لون الخط
            fontWeight: FontWeight.bold, // خط غامق
          ),
        ),
        centerTitle: true, // يجعل العنوان في الوسط
        actions: [ // AppBarأيقونات على يمين الـ 
          IconButton( // زرار أيقونة
            onPressed: () { // اللي يحصل عند الضغط
              deleteAll(); // يحذف كل المهام
            },
            icon: Icon(Icons.delete_forever, color: Colors.red[400], size: 40), // أيقونة الحذف مع اللون والحجم
          ),
        ],
      ),
      body: SizedBox( // الحاوية الرئيسية لمحتوى الصفحة
        width: double.infinity, // تمتد على عرض الشاشة كله
        child: Column( // ترتيب المحتوى عمودي
          crossAxisAlignment: CrossAxisAlignment.center, // محاذاة العناصر في المنتصف أفقيًا
          children: [
            Counter( // ويدجيت بيعرض عدد المهام وعدد المهام المنتهية
              alltodos: allTasks.length, // عدد كل المهام
              allCompleted: calculateCompletedTasks(), // عدد المهام المنتهية
            ),

            Container(  // حاوية للقائمة
              margin: EdgeInsets.only(top: 20), // مسافة فوقها 20
              height: 500, // ارتفاع الحاوية
              child: ListView.builder( // قائمة قابلة للتمرير
                itemCount: allTasks.length, // عدد العناصر في القائمة
                itemBuilder: (BuildContext context, int index) { // طريقة بناء كل عنصر
                  return Todocard( // ويدجيت يمثل بطاقة مهمة واحدة
                    vartitle: allTasks[index].title, // عنوان المهمة
                    doneORnot: allTasks[index].status, // حالة المهمة
                    changeStatus: changeStatus, // دالة لتغيير الحالة 
                    index: index, // رقم العنصر
                    delete: delete, // دالة الحذف
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
