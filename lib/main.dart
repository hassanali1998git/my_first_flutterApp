import 'package:app2/model/provider/my_provider_note.dart';
import 'package:app2/screens/home.dart';
import 'package:app2/constant/my_theme.dart';
import 'package:app2/widgets/dialog_delete.dart';
import 'package:app2/widgets/my_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (create) => MyProviderNote(),
    child: NoteApp(),
));
}

class NoteApp extends StatelessWidget {
  const NoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MyProviderNote>(
      builder: (context, model, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: MyTheme.light,
        darkTheme: MyTheme.dark,
        themeMode: model.isDark ? ThemeMode.dark : ThemeMode.light,
        // استخدم Builder هنا لتوليد context جديد "تحت" MaterialApp
        home: Builder(
          builder: (newContext) => Scaffold(
            appBar: AppBar(
              // الآن newContext يرى الثيم الخاص بـ MaterialApp
              backgroundColor: Theme.of(newContext).appBarTheme.backgroundColor,
              leading: IconButton(
                onPressed: () => model.toggleTheme(),
                icon: Icon(model.isDark ? Icons.dark_mode : Icons.light_mode),
              ),
              title: MyText(text: 'Note App', colorText: Colors.white60),
              centerTitle: true,
              actions: [
                TextButton(
                  onPressed: () {
                    showDialog(
                      context: newContext, // استخدام السياق الجديد
                      builder: (builder) => DialogDelete(
                        deleteMassege: 'Do You Sure To Delete All Notes',
                        onYes: () {
                          model.deleteAllData();
                          Navigator.of(newContext).pop();
                        },
                      ),
                    );
                  },
                  child: MyText(text: 'Delete All', colorText: Colors.white54),
                ),
              ],
            ),
            body: model.isLoading
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MyText(
                          text: 'Loading ...',
                          size: 33,
                          colorText: model.isDark ? Colors.white : Colors.black,
                        ),
                        const CircularProgressIndicator(),
                      ],
                    ),
                  )
                : const Home(),
          ),
        ),
      ),
    );
  }
}
