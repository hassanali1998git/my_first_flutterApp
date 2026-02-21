enum LengthList {
  length(20);

  final int value;
  const LengthList(this.value);
}

abstract class MyTestListString {
  static List<String> titleList = List<String>.generate(
    LengthList.length.value,
    (index) => 'title number ${index + 1}',
  );

  static List<String> contentList = List<String>.generate(
    LengthList.length.value,
    (index) => 'you see this on subtitle of list tile on card ${index + 1}',
  );
}

// تعريف اسم الجدول
enum DbTable {
  notes("Note");

  final String name;
  const DbTable(this.name);
}

// تعريف أسماء الأعمدة لتجنب الأخطاء الإملائية أثناء الإدخال أو البحث
enum NoteColumn {
  id("id"),
  title("title"),
  content("contant"),
  idColor("idColor"),
  dateTime("dateTime"),
  themeMode("themeMode");

  final String name;
  const NoteColumn(this.name);
}

enum DbKey {
  createTable("CREATE TABLE"),
  insertInto("INSERT INTO"),
  aValues("VALUES"),
  select("SELECT * FROM"),
  update("UPDATE"),
  set("SET"),
  where("WHERE"),
  delete("DELETE FROM");

  final String value;
  const DbKey(this.value);
}

enum DbType {
  intPrimary("INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT"),
  textNotNull("TEXT NOT NULL"),
  textNullable("TEXT"),
  intNotNull("INTEGER NOT NULL"),
  real("REAL"); // للأرقام العشرية

  final String value;
  const DbType(this.value);
}

String isDarkTheme = "isDarkTheme";
