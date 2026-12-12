
import 'package:isar_community/isar.dart';

part 'bolum.g.dart';

@collection
class Section {
  Id id = Isar.autoIncrement;

  String name;

  int? userId;

  Section(this.name);

}