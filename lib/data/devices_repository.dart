import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../models/device_item.dart';
import 'device_database.dart' as db;

const Map<String, IconData> _icons = {
  'smartphone': Icons.smartphone,
  'laptop': Icons.laptop,
  'tablet': Icons.tablet_mac,
  'watch': Icons.watch,
};

@lazySingleton
class DevicesRepository {
  final db.AppDatabase _db;

  DevicesRepository(this._db);

  Future<List<DeviceItem>> fetchDevices() async {
    final List<db.DeviceRow> rows = await _db.select(_db.devices).get();

    return rows
        .map(
          (row) => DeviceItem(
            id: row.id,
            title: row.title,
            description: row.description,
            image: row.image,
            icon: _icons[row.icon] ?? Icons.devices_other,
          ),
        )
        .toList();
  }
}
