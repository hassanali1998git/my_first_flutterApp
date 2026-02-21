import 'package:app2/constant/my_sizes.dart';
import 'package:app2/model/provider/my_provider_note.dart';
import 'package:app2/screens/edit_note.dart';
import 'package:app2/widgets/my_card_note.dart';
import 'package:app2/widgets/my_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ListNoteDisplay extends StatelessWidget {
  const ListNoteDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MyProviderNote>(
      builder: (builder, model, child) {
        if (model.isLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        if (model.isEmpty) {
          return Center(
            child: MyText(
              text: 'Empty!',
              size: 30,
              colorText: Colors.white30,
            ),
          );
        }
        return ListView.separated(
            separatorBuilder: (context, index) => SizedBox(
                  height: MySizes.kPaddingMax,
                ),
            itemCount: model.getLengthData,
            itemBuilder: (context, index) {
              String displayDate = model.dateTime[index].split('.')[0];
              return InkWell(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => EditNote(
                          oldTitle: model.getTitle[index],
                          oldContant: model.getContant[index],
                          index: model.getid[index],
                          idColor: model.idColors[index],
                        ))),
                child: MyCardNote(
                  id: index,
                  title: model.getTitle[index],
                  content: model.getContant[index],
                  colorIndex: model.idColors[index],
                  time: displayDate,
                ),
              );
            });
      },
    );
  }
}
