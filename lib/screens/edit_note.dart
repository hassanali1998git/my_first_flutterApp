import 'package:app2/model/provider/my_provider_note.dart';
import 'package:app2/widgets/my_text_faild.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EditNote extends StatefulWidget {
  final String oldTitle;
  final String oldContant;
  final int index; // هذا هو الـ ID الخاص بالملاحظة في الداتابيس
  final int idColor;

  const EditNote({
    super.key,
    required this.oldTitle,
    required this.oldContant,
    required this.index,
    required this.idColor,
  });

  @override
  State<EditNote> createState() => _EditNoteState();
}

class _EditNoteState extends State<EditNote> {
  // تعريف الـ Controllers هنا يضمن عدم إعادة إنشائهم عند الـ Rebuild
  late TextEditingController titleController;
  late TextEditingController contentController;
  final GlobalKey<FormState> formState = GlobalKey();
  final ValueNotifier<bool> isButtonEnabled = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.oldTitle);
    contentController = TextEditingController(text: widget.oldContant);
    titleController.addListener(_checkFields);
    contentController.addListener(_checkFields);
  }

  void _checkFields() {
    isButtonEnabled.value = titleController.text.trim().isNotEmpty &&
        contentController.text.trim().isNotEmpty;
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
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
                      controller: titleController,
                    ),
                  ),
                  ValueListenableBuilder<bool>(
                    valueListenable: isButtonEnabled,
                    builder: (context, isEnabled, child) {
                      return Consumer<MyProviderNote>(
                        builder: (context, model, child) => IconButton(
                          onPressed: isEnabled && !model.isLoading
                              ? () {
                                  model.updateData(
                                      title: titleController.text,
                                      contant: contentController.text,
                                      id: widget.index,
                                      idColor: widget.idColor);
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
                  controller: contentController,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
