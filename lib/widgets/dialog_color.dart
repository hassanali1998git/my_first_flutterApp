import 'package:app2/constant/my_colors.dart';
import 'package:app2/model/provider/my_provider_note.dart';
import 'package:app2/widgets/my_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DialogColor extends StatefulWidget {
  final int indexCard;
  final int lastSelect; // الاندكس المخزن مسبقاً في قاعدة البيانات

  const DialogColor({
    super.key,
    required this.indexCard,
    required this.lastSelect,
  });

  @override
  State<DialogColor> createState() => _DialogColorState();
}

class _DialogColorState extends State<DialogColor> {
  late ScrollController _scrollController;
  // عرض العنصر (50) + الفاصل (10) = 60
  final double _itemWidth = 100.0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        // الحماية القصوى: نستخدم widget.lastSelect
        // تأكد أنك تمرر في lastSelect قيمة من 0 إلى (عدد الألوان - 1)
        int colorIndex = widget.lastSelect;

        // إذا كانت القيمة الممرة أكبر من عدد الألوان، فهذا يعني أنك تمرر ID الملاحظة بالخطأ
        // سنضع هذا الشرط للتأكد:
        if (colorIndex >= MTColor.colorBox.length) {
          colorIndex = 0; // حماية لكي لا يهرب السكرول بعيداً
        }

        double viewPortWidth = MediaQuery.of(context).size.width * 0.7;

        // المعادلة: (ترتيب اللون * 60) - (نصف عرض الرؤية) + (نصف عرض اللون)
        double targetOffset =
            (colorIndex * _itemWidth) - (viewPortWidth / 2) + (_itemWidth / 2);

        double safeOffset =
            targetOffset.clamp(0.0, _scrollController.position.maxScrollExtent);

        _scrollController.animateTo(
          safeOffset,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MyProviderNote>(
      builder: (context, model, child) {
        Size size = MediaQuery.of(context).size;

        return AlertDialog(
          backgroundColor: const Color.fromARGB(255, 175, 175, 175),
          title: MyText(text: 'Select Color'),
          content: SizedBox(
            height: 100,
            width: size.width * 0.7,
            child: ListView.separated(
              controller: _scrollController, // ربط الـ Controller
              scrollDirection: Axis.horizontal,
              separatorBuilder: (context, index) => const SizedBox(width: 10),
              itemCount: MTColor.colorBox.length,
              itemBuilder: (context, index) {
                // الفحص يعتمد على القيمة الحالية في البروفايدر
                bool isSelected = model.indexSelectColor == index;
                double circleSize = isSelected ? 80.0 : 50.0;

                return InkWell(
                  onTap: () {
                    // تحديث الاندكس في البروفايدر (يؤدي لعمل rebuild هنا فقط)
                    model.select(index);
                  },
                  child: Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      height: circleSize,
                      width: circleSize,
                      decoration: BoxDecoration(
                        color: MTColor.colorBox[index],
                        shape: BoxShape.circle,
                        // إضافة حدود بسيطة لتمييز الألوان الفاتحة
                        border: isSelected
                            ? Border.all(color: Colors.white, width: 3)
                            : Border.all(color: Colors.black12, width: 1),
                      ),
                      child: isSelected
                          ? const Icon(Icons.check, color: Colors.white)
                          : null,
                    ),
                  ),
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: MyText(text: 'Cancel'),
            ),
            TextButton(
              onPressed: () {
                // حفظ اللون الجديد في قاعدة البيانات
                model.updateColor(id: model.getid[widget.indexCard]);
                Navigator.of(context).pop();
              },
              child: MyText(
                text: 'Select',
                colorText: const Color.fromARGB(255, 15, 135, 79),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        );
      },
    );
  }
}
