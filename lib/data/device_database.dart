import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

part 'device_database.g.dart';

@DataClassName('DeviceRow')
class Devices extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get image => text()();
  TextColumn get icon => text()();
}

@lazySingleton
@DriftDatabase(tables: [Devices])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'devices_drift'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();

      await batch((batch) {
        batch.insertAll(devices, [
          DevicesCompanion.insert(
            title: 'Смартфон',
            description:
                'Карманное устройство для звонков, интернета и приложений',
            image: 'assets/images/smartphone.jpg',
            icon: 'smartphone',
          ),
          DevicesCompanion.insert(
            title: 'Ноутбук',
            description: 'Портативный компьютер для работы и учёбы',
            image: 'assets/images/laptop.jpeg',
            icon: 'laptop',
          ),
          DevicesCompanion.insert(
            title: 'Планшет',
            description: 'Сенсорное устройство для чтения, видео и рисования',
            image: 'assets/images/tablet.jpeg',
            icon: 'tablet',
          ),
          DevicesCompanion.insert(
            title: 'Умные часы',
            description:
                'Носимое устройство с уведомлениями и датчиками здоровья',
            image: 'assets/images/smartwatch.jpg',
            icon: 'watch',
          ),
        ]);
      });
    },
  );
}
