import 'package:app2/model/provider/my_provider_note.dart';
import 'package:app2/widgets/my_text_faild.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddNote extends StatefulWidget {
  const AddNote({super.key});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  // 1. تعريف المتغيرات هنا لكي تعيش مع دورة حياة الـ State
  late TextEditingController title;
  late TextEditingController content;
  final GlobalKey<FormState> formState = GlobalKey();
  final ValueNotifier<bool> isButtonEnabled = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    // 2. البدء (Initialize)
    title = TextEditingController();
    content = TextEditingController();

    // ربط المستمعين (Listeners)
    title.addListener(_checkFields);
    content.addListener(_checkFields);
  }

  // دالة فحص الحقول (منفصلة لتنظيم الكود)
  void _checkFields() {
    isButtonEnabled.value =
        title.text.trim().isNotEmpty && content.text.trim().isNotEmpty;
  }

  @override
  void dispose() {
    // 3. التنظيف (Clean up) - مهم جداً لمنع تسريب الذاكرة
    title.dispose();
    content.dispose();
    isButtonEnabled.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formState,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Icons.arrow_back_ios_sharp,
                      size: 30,
                    ),
                  ),
                  Expanded(
                    child: MyTextFaild(
                      isTitle: true,
                      context: context,
                      controller: title,
                    ),
                  ),
                  ValueListenableBuilder<bool>(
                    valueListenable: isButtonEnabled,
                    builder: (context, isEnabled, child) {
                      return Consumer<MyProviderNote>(
                        builder: (context, model, child) => IconButton(
                          onPressed: isEnabled && !model.isLoading
                              ? () {
                                  model.saveData(title.text, content.text, 0);
                                  Navigator.of(context).pop();
                                }
                              : null,
                          icon: Icon(
                            Icons.save,
                            color: isEnabled ? Colors.green : Colors.black45,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              // استخدمنا Expanded هنا لضمان أن حقل المحتوى يأخذ المساحة المتبقية
              Expanded(
                child: MyTextFaild(
                  context: context,
                  isTitle: false,
                  controller: content,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
