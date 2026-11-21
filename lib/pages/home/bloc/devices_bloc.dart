import 'package:flutter/foundation.dart' show debugPrint, immutable;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/devices_repository.dart';
import '../../../models/device_item.dart';

part 'devices_event.dart';
part 'devices_state.dart';

@injectable
class DevicesBloc extends Bloc<DevicesEvent, DevicesState> {
  final DevicesRepository repository;

  DevicesBloc(this.repository) : super(const DevicesInitial()) {
    on<LoadDevicesEvent>(_onLoadDevices);
  }

  Future<void> _onLoadDevices(
    LoadDevicesEvent event,
    Emitter<DevicesState> emit,
  ) async {
    emit(const DevicesLoading());
    try {
      final devices = await repository.fetchDevices();
      emit(DevicesLoaded(devices));
    } catch (e) {
      debugPrint('Ошибка загрузки устройств: $e');
      emit(const DevicesError('Не удалось загрузить данные'));
    }
  }
}
