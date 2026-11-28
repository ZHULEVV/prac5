import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prac5/data/devices_repository.dart';
import 'package:prac5/di/di.dart';
import 'package:prac5/main.dart';
import 'package:prac5/models/device_item.dart';
import 'package:prac5/pages/detail_page.dart';
import 'package:prac5/pages/home/bloc/devices_bloc.dart';
import 'package:prac5/pages/home/home_page.dart';
import 'package:prac5/routes.dart';
import 'package:prac5/theme/theme_cubit.dart';
import 'package:prac5/theme/theme_toggle_action.dart';

const devices = [
  DeviceItem(
    id: 1,
    title: 'Смартфон',
    description: 'Карманное устройство для звонков, интернета и приложений',
    image: 'assets/images/smartphone.jpg',
    icon: Icons.smartphone,
  ),
  DeviceItem(
    id: 2,
    title: 'Ноутбук',
    description: 'Портативный компьютер для работы и учёбы',
    image: 'assets/images/laptop.jpeg',
    icon: Icons.laptop,
  ),
];

class FakeDevicesRepository implements DevicesRepository {
  @override
  Future<List<DeviceItem>> fetchDevices() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return devices;
  }
}

class TestDevicesBloc extends DevicesBloc {
  TestDevicesBloc() : super(FakeDevicesRepository());

  void show(DevicesState state) => emit(state);
}

void main() {
  setUp(() {
    setupDI();
    getIt.unregister<DevicesRepository>();
    getIt.registerLazySingleton<DevicesRepository>(FakeDevicesRepository.new);
  });

  tearDown(() => getIt.reset());

  test('Событие загрузки выдаёт loading и список устройств', () async {
    final bloc = DevicesBloc(FakeDevicesRepository());
    addTearDown(bloc.close);
    expect(bloc.state, isA<DevicesInitial>());
    final result = expectLater(
      bloc.stream,
      emitsInOrder([
        isA<DevicesLoading>(),
        isA<DevicesLoaded>().having(
          (state) => state.devices,
          'devices',
          devices,
        ),
      ]),
    );
    bloc.add(const LoadDevicesEvent());
    await result;
  });

  testWidgets('Начальное состояние, загрузка, ошибка и пустой список', (
    tester,
  ) async {
    final bloc = TestDevicesBloc();
    addTearDown(bloc.close);
    await tester.pumpWidget(
      MaterialApp(
        home: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => ThemeCubit()),
            BlocProvider<DevicesBloc>.value(value: bloc),
          ],
          child: const HomePage(),
        ),
      ),
    );
    expect(find.text('Данные еще не загружены'), findsOneWidget);
    bloc.show(const DevicesLoading());
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    bloc.show(const DevicesError('Не удалось загрузить данные'));
    await tester.pump();
    expect(find.text('Не удалось загрузить данные'), findsOneWidget);
    bloc.show(const DevicesLoaded([]));
    await tester.pump();
    expect(find.text('Список пуст'), findsOneWidget);
  });

  test('ThemeCubit переключает светлую и тёмную тему', () {
    final cubit = ThemeCubit();
    addTearDown(cubit.close);
    expect(cubit.state, ThemeMode.light);
    cubit.toggleTheme();
    expect(cubit.state, ThemeMode.dark);
    cubit.toggleTheme();
    expect(cubit.state, ThemeMode.light);
  });

  testWidgets('Кнопка в AppBar меняет тему приложения', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.pushReplacementNamed(Routes.home);
    await tester.pumpAndSettle();
    MaterialApp app() => tester.widget(find.byType(MaterialApp));
    expect(app().themeMode, ThemeMode.light);
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);
    await tester.tap(find.byType(ThemeToggleAction));
    await tester.pumpAndSettle();
    expect(app().themeMode, ThemeMode.dark);
    expect(find.byIcon(Icons.light_mode), findsOneWidget);
    final context = tester.element(find.byType(HomePage));
    expect(Theme.of(context).brightness, Brightness.dark);
  });

  for (final width in [390.0, 900.0]) {
    testWidgets('Загрузка и переход к устройству при ширине $width', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(900, 900);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(const MyApp());
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      navigator.pushReplacementNamed(Routes.home);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.pumpAndSettle();
      tester.view.physicalSize = Size(width, 900);
      await tester.pumpAndSettle();
      expect(find.byType(ListTile), findsNWidgets(devices.length));
      expect(
        find.byType(GridView),
        width > 600 ? findsOneWidget : findsNothing,
      );
      final card = find.widgetWithText(ListTile, devices.first.title);
      await tester.ensureVisible(card);
      await tester.tap(card);
      await tester.pumpAndSettle();
      expect(find.byType(DetailPage), findsOneWidget);
      expect(find.text(devices.first.description), findsOneWidget);
      navigator.pop();
      await tester.pumpAndSettle();
      expect(find.byType(HomePage), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
