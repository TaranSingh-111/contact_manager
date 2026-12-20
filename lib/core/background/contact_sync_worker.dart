import 'package:contact_manager/data/data_source/contact_local_data_source.dart';
import 'package:contact_manager/data/data_source/contact_remote_data_source.dart';
import 'package:contact_manager/data/database/contact_database.dart';
import 'package:contact_manager/data/repo/contact_repo_impl.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:workmanager/workmanager.dart';

const String syncContactsTask = 'sync_contacts_task';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();

    if (task == syncContactsTask) {
      final database = ContactDatabase();
      try {
        final dio = Dio(
          BaseOptions(
            baseUrl: 'https://dummyjson.com',
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        );

        final remoteDataSource = ContactRemoteDataSource(dio: dio);
        final localDataSource = ContactLocalDataSource(database);
        final contactRepo = ContactRepoImpl(remoteDataSource, localDataSource);

        final limit = (inputData?['limit'] as int?) ?? 30;
        final skip = (inputData?['skip'] as int?) ?? 0;

        await contactRepo.syncContacts(limit: limit, skip: skip);
        return true;
      } catch (e, st) {
        debugPrint('[WORKMANAGER] Task $task failed: $e\n$st');
        return false;
      } finally {
        await database.close();
      }
    }
    return true;
  });
}

Future<void> initWorkmanager() async {
  await Workmanager().initialize(callbackDispatcher);

  await Workmanager().registerPeriodicTask(
    'periodic_contact_sync',
    syncContactsTask,
    frequency: const Duration(minutes: 15),
    constraints: Constraints(
      networkType: NetworkType.connected,
    ),
    existingWorkPolicy: ExistingPeriodicWorkPolicy.keep
  );
}

Future<void> scheduleOneOffContactSync({int limit = 30, int skip = 0}) async {
  await Workmanager().registerOneOffTask(
    'one_off_contact_sync',
    syncContactsTask,
    inputData: {'limit': limit, 'skip': skip},
    constraints: Constraints(networkType: NetworkType.connected),
    existingWorkPolicy: ExistingWorkPolicy.replace,
  );
}
