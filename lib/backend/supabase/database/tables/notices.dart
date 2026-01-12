import '../database.dart';

class NoticesTable extends SupabaseTable<NoticesRow> {
  @override
  String get tableName => 'notices';

  @override
  NoticesRow createRow(Map<String, dynamic> data) => NoticesRow(data);
}

class NoticesRow extends SupabaseDataRow {
  NoticesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => NoticesTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get download => getField<String>('download')!;
  set download(String value) => setField<String>('download', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);
}
