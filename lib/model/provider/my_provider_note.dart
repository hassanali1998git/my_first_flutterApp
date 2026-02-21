import 'package:app2/constant/string_test.dart';
import 'package:app2/model/db/db_note.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyProviderNote extends ChangeNotifier {
  final MyDataBase _dbNote = MyDataBase();
  bool _isDark = false;
  List<String> _title = [];
  List<String> _contant = [];
  List<int> _id = [];
  List<int> _idColors = [];
  List<String> _dateTime = [];
  int _lengthData = 0;
  int _indexSelectColor = 0;
  bool _isEmpty = true;
  bool _isLoading = true;
  bool _isSelected = false;
  int _lastIndexColor = 0;

  // getters
  List<String> get getTitle => _title;
  List<String> get getContant => _contant;
  int get getLengthData => _lengthData;
  List<int> get getid => _id;
  int get indexSelectColor => _indexSelectColor;
  List<int> get idColors => _idColors;
  int get lastIndexColor => _lastIndexColor;
  List<String> get dateTime => _dateTime;
  bool get isEmpty => _isEmpty;
  bool get isLoading => _isLoading;
  bool get isDark => _isDark;

//  constructer
  MyProviderNote() {
    refreshData();
    loadTheme();
  }

  Future<void> saveData(String title, String contant, int idColor) async {
    String dateTimeNow = DateTime.now().toString().substring(0, 16);
    await _dbNote.insertData('''
      ${DbKey.insertInto.value} '${DbTable.notes.name}'
         ('${NoteColumn.title.name}', 
         '${NoteColumn.content.name}',
         ${NoteColumn.themeMode.name},
         '${NoteColumn.idColor.name}',
         '${NoteColumn.dateTime.name}' )
         VALUES ('$title',
          '$contant',
          '${isDark ? 1 : 0}',
         '$idColor' ,
          '$dateTimeNow'
 )''');
    _isEmpty = false;
    refreshData();
  }

  Future<List<Map<String, dynamic>>> _readOnlyData() async {
    return await _dbNote.readData(
        // ترتيب تنازلي حسب التاريخ (الأحدث أولاً)
        "${DbKey.select.value} '${DbTable.notes.name}' ORDER BY ${NoteColumn.dateTime.name} DESC");
  }

  Future<void> refreshData() async {
    // لا تستدعي notifyListeners هنا إلا إذا كنت تريد إظهار Loading spinner فقط
    _isLoading = true;

    List<Map<String, dynamic>> res = await _readOnlyData();

    // التحديث "الذري": نجهز كل البيانات في متغيرات محلية أولاً
    final List<String> newTitles =
        res.map((e) => e[NoteColumn.title.name].toString()).toList();
    final List<String> newContents =
        res.map((e) => e[NoteColumn.content.name].toString()).toList();
    final List<int> newIds =
        res.map((e) => e[NoteColumn.id.name] as int).toList();
    final List<int> newIdColors =
        res.map((e) => e[NoteColumn.idColor.name] as int).toList();
    final List<String> newDateTime =
        res.map((e) => e[NoteColumn.dateTime.name] as String).toList();

    // ثم نسندها جميعاً مرة واحدة قبل التنبيه
    _title = newTitles;
    _contant = newContents;
    _id = newIds;
    _idColors = newIdColors;
    _dateTime = newDateTime;
    _lengthData = res.length;
    _isEmpty = res.isEmpty;
    _isLoading = false;

    notifyListeners(); // تنبيه واحد فقط عندما تكون كل القوائم "متزامنة" وبنفس الطول
  }

  void updateData(
      {required String title,
      required String contant,
      required idColor,
      required int id}) async {
    if (!isEmpty) {
      String dateTimeNow = DateTime.now().toString().substring(0, 16);
      await _dbNote.updateData('''
          ${DbKey.update.value} '${DbTable.notes.name}'
           ${DbKey.set.value} '${NoteColumn.title.name}' = '$title',
          '${NoteColumn.content.name}' = '$contant' ,
          '${NoteColumn.idColor.name}' = '$idColor',
          '${NoteColumn.dateTime.name}' = '$dateTimeNow'
           ${DbKey.where.value} ${NoteColumn.id.name} = $id''');
      refreshData();
    }
  }

  Future<void> deleteAtData(int id) async {
    await _dbNote.deleteData(
        "DELETE FROM '${DbTable.notes.name}' WHERE ${NoteColumn.id.name} = $id");
    await refreshData(); // تحديث الواجهة فوراً بعد الحذف
  }

  void deleteAllData() async {
    if (!isEmpty) {
      _isLoading = true;
      notifyListeners();
      await _dbNote.deleteData("${DbKey.delete.value} '${DbTable.notes.name}'");
      _isEmpty = true;
      _title = [];
      _contant = [];
      _id = [];
      _idColors = [];
      _lengthData = 0;
      _isLoading = false;
      notifyListeners();
    }
  }

  // داخل MyProviderNote
  void select(int index, {bool updateIsSelected = true}) {
    _indexSelectColor = index;
    // نستخدم updateIsSelected للتفريق بين مجرد "عرض" اللون وبين "نية التغيير"
    _isSelected = updateIsSelected;
    notifyListeners();
  }

  Future<void> updateColor({required int id}) async {
    if (_isSelected) {
      _lastIndexColor = _indexSelectColor;
      await _dbNote.updateData('''
      ${DbKey.update.value} '${DbTable.notes.name}'
      ${DbKey.set.value} '${NoteColumn.idColor.name}' = '$_indexSelectColor'
      ${DbKey.where.value} ${NoteColumn.id.name} = $id
    ''');
      await refreshData(); // ضروري جداً لتحديث القائمة الرئيسية
    }
  }

  /// load old theme when start app again
  Future<void> loadTheme() async {
    final res = await SharedPreferences.getInstance();
    _isDark = res.getBool(isDarkTheme) ?? false;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(Duration(seconds: 1));
    _isDark = !isDark;
    final res = await SharedPreferences.getInstance();
    await res.setBool(isDarkTheme, _isDark);
    _isLoading = false;
    notifyListeners();
  }
}
