import 'package:app2/constant/my_colors.dart';
import 'package:app2/model/provider/my_provider_note.dart';
import 'package:app2/widgets/dialog_color.dart';
import 'package:app2/widgets/dialog_delete.dart';
import 'package:app2/widgets/my_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyCardNote extends StatelessWidget {
  final int id;
  final String title;
  final String content;
  final int colorIndex;
  final String time;

  const MyCardNote({
    super.key,
    required this.id,
    required this.title,
    required this.content,
    required this.colorIndex,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<MyProviderNote>(builder: (builder, model, child) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Container(
          // الحاوية الخارجية للظل فقط
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(10),
            ),
            boxShadow: [
              BoxShadow(
                color: model.isDark ? Colors.white60 : Colors.black26,
                offset: const Offset(5, 5), // إزاحة بسيطة لأسفل واليمين
                blurRadius: 15,
                spreadRadius: 1,
              )
            ],
          ),
          child: ClipRRect(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(10),
              ),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border(
                      top: BorderSide(color: Colors.redAccent, width: 10),
                      right: BorderSide(color: Colors.blueGrey, width: 10)),
                  color: MTColor
                      .colorBox[model.idColors[id]], // لون الملاحظة الخلفي
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // الصف العلوي: العنوان وأزرار التحكم
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyText(
                          text: title,
                          fontWeight: FontWeight.bold,
                          size: 22,
                          colorText: Colors.black,
                        ),
                        Row(
                          children: [
                            // زر الألوان
                            IconButton(
                              onPressed: () {
                                model.select(model.idColors[id],
                                    updateIsSelected: false);
                                showDialog(
                                  barrierDismissible: false,
                                  context: context,
                                  builder: (builder) {
                                    return DialogColor(
                                        indexCard: id,
                                        lastSelect: model.getid[id]);
                                  },
                                );
                              },
                              icon: const Icon(Icons.palette_outlined,
                                  color: Colors.black26),
                            ),
                            // زر الحذف
                            IconButton(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (builder) => DialogDelete(
                                      deleteMassege:
                                          'Do You Sure To Delete This Note',
                                      onYes: () {
                                        model.deleteAtData(id);
                                        Navigator.of(context).pop();
                                      }),
                                );
                              },
                              icon: const Icon(Icons.delete_sweep_outlined,
                                  color: Colors.black54),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const Divider(
                      color: Colors.indigo,
                      thickness: 5,
                    ), // خط فاصل بسيط

                    // المحتوى
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: MyText(
                        text: content,
                        size: 16,
                        colorText: Colors.black54,
                        maxLine: 2,
                        isEtc: true,
                      ),
                    ),

                    // التاريخ في الأسفل
                    Align(
                      alignment: Alignment.bottomRight,
                      child: MyText(
                        text: model.dateTime[id],
                        size: 12,
                        colorText: Colors.black87,
                      ),
                    ),
                  ],
                ),
              )),
        ),
      );
    });
  }
}

/*
Card(
        color: MTColor.colorBox[colorIndex],
        child: ListTile(
          title: MyText(
            text: title,
            fontWeight: FontWeight.bold,
            size: 22,
          ),
          subtitle: Row(
            children: [
              MyText(
                text: content,
                size: 18,
              ),
              SizedBox(
                width: 20,
              ),
              Text(time)
            ],
          ),
          leading: IconButton(
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (builder) => DialogDelete(onYes: () {
                          model.deleteAtData(id);
                          Navigator.of(context).pop();
                        }));
              },
              icon: Icon(
                Icons.delete,
                color: const Color.fromARGB(255, 143, 33, 25)
                    .withValues(alpha: 0.5),
                size: 30,
              )),
          trailing: IconButton(
              onPressed: () {
                model.select(model.idColors[id], updateIsSelected: false);
                showDialog(
                    barrierDismissible: false,
                    context: context,
                    builder: (builder) {
                      return DialogColor(
                          indexCard: id, lastSelect: model.getid[id]);
                    });
              },
              icon: Icon(
                Icons.color_lens,
                size: 30,
                color: Colors.pink,
              )),
        ),
      ),
 */
